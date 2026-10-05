# Summit repository identity correction

User clarification recorded on 2026-09-10.

- The existing Summit EHR project was renamed on GitHub to summit-poc. It is the client's existing production project.
- This checkout remains C:\Users\User\Programming\zikrainfotech\summit-poc. Its origin was verified locally as https://github.com/Summit-EHR/summit-poc.git.
- A separate new repository is now named summit-ehr. That project is where the team is migrating to Medplum. Its local checkout and GitHub owner were not verified in this update.
- Existing production-project task and PR history belongs to summit-poc. Do not assign it to the new Medplum migration repository merely because older records call it summit-ehr.
- Engineering Memory retains the internal project ID summit-ehr and its vault path to preserve existing records. Its display name and repository key now identify summit-poc. These internal names do not identify the new migration repository.
- Register the Medplum repository separately when its checkout is available; never bind it to the existing production project's history.