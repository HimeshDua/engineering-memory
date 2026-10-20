"""Descriptor-relative filesystem operations and stable content reads."""
from __future__ import annotations

from contextlib import contextmanager
import fcntl
import hashlib
import os
from pathlib import Path
import stat
import time
import uuid


class ArchiveError(Exception):
    pass


def absolute(value: str | Path) -> Path:
    if "\x00" in str(value):
        raise ArchiveError("invalid-path")
    path = Path(value).expanduser()
    if ".." in path.parts:
        raise ArchiveError("path-traversal")
    return Path(os.path.abspath(path))


@contextmanager
def directory(path: Path, create: bool = False):
    path = absolute(path)
    fd = os.open("/", os.O_RDONLY | os.O_DIRECTORY)
    try:
        for part in path.parts[1:]:
            if create:
                try:
                    os.mkdir(part, mode=0o700, dir_fd=fd)
                except FileExistsError:
                    pass
            next_fd = os.open(part, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW, dir_fd=fd)
            os.close(fd)
            fd = next_fd
        yield fd
    finally:
        os.close(fd)


def regular_fd(path: Path, flags: int = os.O_RDONLY, mode: int = 0o600) -> int:
    with directory(path.parent) as parent:
        fd = os.open(path.name, flags | os.O_NOFOLLOW | os.O_NONBLOCK, mode, dir_fd=parent)
    if not stat.S_ISREG(os.fstat(fd).st_mode):
        os.close(fd)
        raise ArchiveError("nonregular-file")
    return fd


def file_bytes(path: Path) -> bytes:
    fd = regular_fd(path)
    with os.fdopen(fd, "rb") as handle:
        return handle.read()


def assert_outside_git(path: Path) -> None:
    path = absolute(path)
    for ancestor in (path, *path.parents):
        try:
            with directory(ancestor) as fd:
                try:
                    os.stat(".git", dir_fd=fd, follow_symlinks=False)
                except FileNotFoundError:
                    pass
                else:
                    raise ArchiveError("archive-root-inside-git")
                if all(_exists(fd, name) for name in ("HEAD", "objects", "refs")):
                    raise ArchiveError("archive-root-inside-bare-git")
        except FileNotFoundError:
            continue


def _exists(fd: int, name: str) -> bool:
    try:
        os.stat(name, dir_fd=fd, follow_symlinks=False)
        return True
    except FileNotFoundError:
        return False


def atomic_write(path: Path, data: bytes, *, replace: bool = True) -> None:
    with directory(path.parent) as parent:
        if _exists(parent, path.name):
            old = os.stat(path.name, dir_fd=parent, follow_symlinks=False)
            if not stat.S_ISREG(old.st_mode) or old.st_nlink != 1:
                raise ArchiveError("unsafe-output-file")
        temporary = ".archive-stage-" + uuid.uuid4().hex
        fd = os.open(temporary, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW,
                     0o600, dir_fd=parent)
        try:
            with os.fdopen(fd, "wb") as handle:
                handle.write(data)
                handle.flush()
                os.fsync(handle.fileno())
            if replace:
                os.replace(temporary, path.name, src_dir_fd=parent, dst_dir_fd=parent)
            else:
                os.link(temporary, path.name, src_dir_fd=parent, dst_dir_fd=parent,
                        follow_symlinks=False)
                os.unlink(temporary, dir_fd=parent)
            os.fsync(parent)
        finally:
            if _exists(parent, temporary):
                os.unlink(temporary, dir_fd=parent)


def signature(value: os.stat_result) -> tuple[int, ...]:
    return (value.st_dev, value.st_ino, value.st_size, value.st_mtime_ns, value.st_ctime_ns)


@contextmanager
def stable_source(path: Path):
    fd = regular_fd(path)
    try:
        try:
            fcntl.flock(fd, fcntl.LOCK_SH | fcntl.LOCK_NB)
        except BlockingIOError as error:
            raise ArchiveError("source-locked") from error
        before = os.fstat(fd)
        yield fd, before
        if signature(os.fstat(fd)) != signature(before):
            raise ArchiveError("source-changed")
        with directory(path.parent) as parent:
            after = os.stat(path.name, dir_fd=parent, follow_symlinks=False)
        if signature(after) != signature(before) or not stat.S_ISREG(after.st_mode):
            raise ArchiveError("source-changed")
    finally:
        os.close(fd)


def hash_fd(fd: int) -> str:
    os.lseek(fd, 0, os.SEEK_SET)
    digest = hashlib.sha256()
    while block := os.read(fd, 1024 * 1024):
        digest.update(block)
    return digest.hexdigest()


def inspect_file(path: Path) -> tuple[str, os.stat_result]:
    with stable_source(path) as (fd, info):
        digest = hash_fd(fd)
    return digest, info


def copy_payload(source: Path, target: Path, *, expected: str) -> tuple[str, os.stat_result]:
    with directory(target.parent) as parent:
        temporary = ".archive-stage-" + uuid.uuid4().hex
        dest = os.open(temporary, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW,
                       0o600, dir_fd=parent)
        try:
            with os.fdopen(dest, "wb") as output:
                with stable_source(source) as (fd, info):
                    digest = hashlib.sha256()
                    while block := os.read(fd, 1024 * 1024):
                        output.write(block)
                        digest.update(block)
                    output.flush()
                    os.fsync(output.fileno())
                    if hash_fd(fd) != digest.hexdigest():
                        raise ArchiveError("source-changed")
            copied = digest.hexdigest()
            if copied != expected:
                raise ArchiveError("source-changed")
            stage_path = target.parent / temporary
            actual, staged_info = inspect_file(stage_path)
            if actual != copied or staged_info.st_size != info.st_size:
                raise ArchiveError("copy-verification-failed")
            os.link(temporary, target.name, src_dir_fd=parent, dst_dir_fd=parent,
                    follow_symlinks=False)
            os.fsync(parent)
            return copied, info
        finally:
            os.unlink(temporary, dir_fd=parent)


@contextmanager
def archive_lock(root: Path, timeout: float = 10.0):
    with directory(root, create=True):
        pass
    fd = regular_fd(root / ".archive.lock", os.O_RDWR | os.O_CREAT)
    try:
        if os.fstat(fd).st_nlink != 1:
            raise ArchiveError("unsafe-lock-file")
        deadline = time.monotonic() + timeout
        while True:
            try:
                fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
                break
            except BlockingIOError:
                if time.monotonic() >= deadline:
                    raise ArchiveError("archive-lock-timeout")
                time.sleep(0.05)
        yield
    finally:
        os.close(fd)
