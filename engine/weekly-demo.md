# Weekly demo: screenshots and the demo page

Read this before you file a before or after screenshot, and when the user asks for the weekly demo. `agent-workflow.md` keeps the rule on when to ask for screenshots.

## Filing screenshots

The user shows before/after screenshots in a weekly demo, so that small UI work is visible. Paths below are Windows paths; in WSL, `C:\Users\User` is `/mnt/c/Users/User`.

- The user presses Win+Shift+S and says "done". Take the newest image from `C:\Users\User\Pictures\Screenshots`, and look at it to confirm it shows the change.
- Move it to `C:\Users\User\Pictures\demo-shots\week-of-<Monday's date>\<task-id>-before.png` (or `-after.png`). If the name is taken, add `-2`, `-3`.
- `append` the Windows path to the record's `progress`, for example `After screenshot: C:\Users\User\Pictures\demo-shots\week-of-<date>\<task-id>-after.png`.
- Never put screenshots in the store or in any repository. They can show personal or customer data.

## Weekly demo page

When the user asks for the weekly demo:

- Copy `~/.engineering-memory/profile/weekly-demo-template.html` to `demo.html` in that week's screenshot folder. Replace only its `demo-data` block.
- Take the work from that week's merged and open PRs in every repository the user worked in, and from the task records.
- Give each repository its own entry in `projects`, with its own numbers.
- For a product that real customers use, show their feedback in detail. Give one row per item they raised (where, raised, what we did), list the specific changes as `changes` tags, and add a note when a fix needs one more step before the customer sees it. Show one table per feedback round, and keep earlier rounds that are not fully shipped.
- When a repository deploys from branches, check which branch each merged PR has reached (for example `stage` is Staging and `main` is Production). Show that as its status, and show the counts in `pipeline`.
- Set each repository's usual status as `defaultStatus`. A status chip then shows only where a row differs, and the pipeline states the usual status once.
- For other work, pick 2–3 highlights to show live. Group the rest by theme: functionality, experience, consistency, and reliability and safety.
- Show unmerged work from active task records under `inProgress`, with its screenshots.
- Look at every screenshot in the week's folder and use each one where it fits. A "before" saved for one task can also be the "before" of another task that changed the same page.
- Set `updated` to the time you build the page.
- End with next week's plan and the decisions needed. Open questions from PR descriptions are good decisions to list.
- Use image file names only, because the page sits beside them. For an image saved in an earlier week, use a relative path such as `../week-of-<date>/<file>`.
- Keep the page local. Publish it only if the user asks.
- When you hand over the page, remind the user to start demo mode before the meeting: in a WSL terminal, `cd ~/projects/summit-ehr && summit-demo on` (the stack must be running; it takes about 2 minutes), and `summit-demo off` after the meeting. Demo mode serves a production build on :3000, so pages load in under a second in place of 8–14 s.
