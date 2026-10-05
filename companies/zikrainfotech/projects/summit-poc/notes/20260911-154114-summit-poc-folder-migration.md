# Summit POC folder migration completion

User clarification recorded on 2026-09-11.

- The existing client production repository is `Summit-EHR/summit-poc`.
- Its current WSL checkout is `/home/hems/projects/summit-poc`.
- Its current Windows checkout is `C:\Users\User\Programming\zikrainfotech\summit-poc`.
- Older active, completed, and closed records now use the `summit-poc` checkout root and repository URLs. Task IDs, branch names, commit hashes, outcomes, timestamps, and the stable internal project ID `summit-ehr` were preserved.
- The separate Medplum migration repository named `summit-ehr` remains a different project and must not inherit this production project's history.
- The pre-migration records are backed up under `state/rename-backups/20260911-154114`.

## SDEV-223 stacked branches synced with dev

The following Summit POC branches were merged with `dev` at `714b0d6f402606f95961afd2021d1cc129271529` and pushed normally on 2026-09-11:

- `feat/sdev-226-intake-insurance` at `bbfea7c696bbfe2294935320dd4ecf7f60c02624`
- `feat/sdev-227-intake-consent` at `0f7a22c15698896d6f101a689c6ea43440ce30df`
- `feat/sdev-228-intake-packet-generation` at `f80245e638a10e17095df4dd7bbf6b2dec930f9f`
- `feat/sdev-223-intake-orchestration` at `167c25a7069cf65a224337748e352abcaf7b8a49`
- `feat/sdev-223-patient-experience` at `3011726faede699b8ea1a5c1862276c4d906a611`
- `feat/sdev-228-intake-retrieval` at `faa48d5817a7d1d582d6dd06c11c4c56478b6584`
- `feat/sdev-229-intake-epd` at `f4bbae307c61713a915a1e72c6a5ba812b672d18`
- `feat/sdev-223-template-library-followup` at `dbf8296fc2a34d543f6d754bd83a831c45a6e4b3`
- `fix/reputation-delivery-contract-followup` at `1c9715c948dd71b1d719e02cc661157e194dcb79`
- `chore/sdev-223-audit-support-followup` at `04853663c0b172cbcf48a35fdcdbb17f1d51b262`

All merge commits used Himesh's configured Git identity. No force pushes were used.
