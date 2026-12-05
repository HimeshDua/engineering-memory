# Work-file archive

Save final work files locally, find them by ticket, and check which source copies are duplicates. The archive never deletes files or uploads their contents.

## Rules

Read these before any `artifact-*` command, before you recreate a task's files, and before you suggest removing a file. The core profile and `agent-workflow.md` point here.

- Keep final work files in `/home/hems/work-artifacts`, outside every Git repository. Never put actual archived files in engineering memory or any Git repository. Never edit the catalog or generated indexes by hand.
- The local catalog is authoritative and complete. Root and category `INDEX.md` files are generated automatically. `~/.engineering-memory/artifacts` holds only approved metadata exports; the Git export deliberately omits unapproved entries.
- Use the `artifact-*` commands on the engineering-memory CLI. Run from outside the memory repository. For general files, omit `-RepositoryPath`; for project files, pass the actual project path. An exact `-TaskId` links an existing record. No task is created by filing a file, and do not create a task just to file a document.
- Archive files the user shares and useful final outputs you create. Exclude temporary files, dependencies, build output, and caches. Keep project-local previews available until the user approves their removal. Use `-ArtifactCategory plan` or `rules` for those purposes; other categories follow the file type.
- Use the named ticket or a clear current-task connection. Supply its repository and exact task ID. When the connection is unclear, leave the file unassigned and use `artifact-link` later. Do not guess a project or inspect another company's records to find a match.
- Before recreating a task's files, use `artifact-list -RepositoryPath <product-path> -TaskId <task-id>` to find its existing artifacts. Keep project lookups scoped to that repository.
- Import copies the file. It preserves the original and verifies the stored bytes. Exact duplicates share one stored copy within a project scope. Different contents remain distinct even when names match. Preserve distinct versions and all source and ticket associations.
- New files default to `unknown` sensitivity. Duplicate imports preserve the reviewed label; use `artifact-classify` to change it. Use `safe` only for reviewed non-sensitive material, including generated plans with known safe contents. Unreviewed screenshots and ZIPs remain unknown. Do not mark customer screenshots, patient information, credentials, or uninspected ZIPs safe without review. Unknown and sensitive files stay private and cannot be approved for export or suggested for cleanup. A local copy does not authorize publication.
- GitHub receives only approved metadata and generated indexes. `artifact-preview` shows the exact public fields and an approval hash. Show the user that exact preview and get their approval before running `artifact-approve`. Never derive approval from a broad request to organize files. Approval applies to those exact fields, not future edits; a metadata change invalidates it.
- `artifact-export` writes approved metadata locally. It never uploads files or pushes Git. Ask before pushing archive exports; the task-record autopush exception does not authorize new artifact publication.
- Before suggesting removal of an original, run a fresh `artifact-verify`. Its eligible originals are suggestions, valid only while the files remain unchanged. Name only the exact unchanged originals that passed. Never call all of Downloads safe, and never delete automatically. Missing or corrupt stored files, uncertain sensitivity, incomplete HTML, and changed originals cannot authorize cleanup.
- `artifact-review-downloads` lists candidates without reading contents, importing, or deleting them. Review candidates before bulk imports. Do not paste potentially sensitive filenames into Git, task records, or chat logs.
- HTML resources are never fetched or executed. HTML with dependencies, executable scripts, event handlers, unsupported encoding, or more than 8 MiB of content is marked incomplete. ZIPs remain opaque.
- Keep existing demo screenshots in their demo folders. Archiving never moves or deletes them and never publishes their contents.
- This archive has no off-device backup. It protects against removing a verified duplicate from Downloads, not losing WSL or the drive. Moving files on the same drive does not free total disk space. Report savings only for verified duplicate copies.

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
