# Work-file archive

Save final work files locally, find them by ticket, and check which source copies are duplicates. The archive never deletes files or uploads their contents.

Files live in `/home/hems/work-artifacts`. Its `catalog.json` is the full private record. Each category has one generated `INDEX.md`; the root index covers the archive. Categories are `zip`, `html`, `png`, `jpeg`, `pdf`, `svg`, `plan`, `rules`, and `other`.

GitHub receives only approved metadata exported to `~/.engineering-memory/artifacts`. Local paths shown there do not provide web downloads. Unknown and sensitive entries stay out of the export entirely.

## Commands

Run PowerShell 7 inside WSL, from outside the memory repository. The examples use general files. Add `-RepositoryPath /path/to/product` and `-TaskId TICKET-ID` only when a file belongs to a known ticket in that registered project.

```bash
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-init
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-import -SourcePath /path/to/file
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-list
```

Import defaults to unknown sensitivity and no ticket. It copies and verifies bytes without removing the source. Use `-ArtifactCategory plan` or `rules` for purpose-based filing. All other categories follow the extension. Use `-Sensitivity safe` only after reviewing the content. A final plan generated from known non-sensitive material can be classified safe at import.

These commands use the artifact ID returned by import or list:

```bash
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-link -ArtifactId ARTIFACT-ID -RepositoryPath /path/to/product -TaskId TICKET-ID
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-classify -ArtifactId ARTIFACT-ID -Sensitivity safe
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-verify -ArtifactId ARTIFACT-ID
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-rebuild
```

Identical bytes share one copy within the same project scope. Repeated imports retain source associations and the reviewed sensitivity. Use `artifact-classify` to change an existing entry's sensitivity. A changed file gets a distinct entry. Linking a general file to a project is explicit; an existing project association cannot silently switch companies or projects. Link resolves the current project when `-RepositoryPath` is omitted.

The commands emit JSON followed by the normal `ENGINEERING_MEMORY_RESULT` line. For JSON-only scripting, use the helper directly:

```bash
python3 ~/.engineering-memory/engine/artifact-archive.py --root ~/work-artifacts --memory-root ~/.engineering-memory list
```

## Publish approved metadata

Preview one entry. Review every displayed public field, including its filename, ticket IDs, and local path. After the user explicitly approves that exact preview, use its approval hash.

```bash
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-preview -ArtifactId ARTIFACT-ID
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-approve -ArtifactId ARTIFACT-ID -ApprovalHash APPROVED-HASH
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-export
```

Approval requires safe sensitivity. A change to the public fields invalidates earlier approval. Export reports the IDs whose approval it invalidated; review and approve a fresh preview to include them again. Export writes local metadata only. Review the Git diff and ask before pushing it. Neither import nor export contacts GitHub.

To withdraw an entry, classify it unknown or sensitive and export again. If its metadata was already committed, it remains in Git history. Do not rewrite that history without permission. If a secret was published, revoke the secret and coordinate removal before changing history.

## Review Downloads and verify originals

```bash
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-review-downloads -SourcePath /mnt/c/Users/User/Downloads
pwsh -NoProfile -File ~/.engineering-memory/engine/engineering-memory.ps1 -Command artifact-verify
```

Downloads review is a bounded, shallow list of suggestions. It skips incomplete or recent downloads and unsafe file types. It does not inspect file contents, recurse into folders, import files, or delete anything. A candidate still needs review.

Verification rechecks the archived bytes and each original. Only complete, safe entries with unchanged originals can appear as cleanup suggestions. A hardlink is not a second physical copy and does not count as recoverable space. Repeat verification immediately before any separately approved deletion. Never clear Downloads based on a stale report.

HTML with local or remote dependencies is flagged incomplete. The same applies to executable scripts, event handlers, non-UTF-8 encoding, and documents larger than 8 MiB. The tool does not fetch websites or execute content. Preserve its resource folder and original until the bundle is handled deliberately. ZIP contents are not inspected or extracted.

## Failure and recovery

A process lock protects catalog updates. New bytes are staged before publication. Interrupted or failed copies cannot create a verified catalog entry. A failed index rebuild can be repaired with `artifact-rebuild`; generated Markdown is never the source of truth. After a failed metadata export, run `artifact-export` again. The commit guard rejects incomplete exports and indexes that differ from the staged catalog.

If verification reports a missing or corrupt stored file, keep every original. Restore from a known good original before considering cleanup. Do not edit the catalog to claim success.

This archive is local storage, not an off-device backup. After deleting source duplicates, WSL may contain the only copy. GitHub metadata cannot restore the files. Moving files between folders on the same drive does not free total disk space. Reported duplicate bytes are file sizes, not measured space reclaimed from the underlying drive.
