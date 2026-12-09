<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "marzigo",
  "taskId": "THECMO-212",
  "title": "Redesign Remaining Pages of Marzigo",
  "status": "in_progress",
  "repositoryKey": "github.com/marzigo/marzigo",
  "branch": "feat/thecmo-212-remaining-redesign",
  "worktree": "/home/hems/projects/marzigo/.claude/worktrees/thecmo-212-remaining-redesign",
  "claimId": "c618cff5-2038-4565-af36-09f05f502b46",
  "startedAt": "2026-12-09T17:24:19.2681878+05:00",
  "updatedAt": "2026-12-09T17:58:08.2308392+05:00",
  "completedAt": null,
  "fixCount": 0,
  "relatedTaskIds": [],
  "overlapDecision": "Separate Claude redesign of the 23 audit screens, replacing the rejected Codex attempt in MARZIGO-REMAINING-UI-REFRESH (codex/remaining-ui-refresh). No shared files: artifact only so far, no branch yet. THECMO-211 is dedupe of merged code, THECMO-205 is billing research.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# THECMO-212: Redesign Remaining Pages of Marzigo

## Summary
<!-- engineering-memory:summary:start -->
Planned: the 23 screens the first redesign skipped (sign-in, invite, add business, approve an AI, confirm a step, skill detail and 17 connection pages) get the Get started look; a reviewed artifact exists, no app code yet.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
THECMO-195 redesigned the main app pages but skipped the account, review and connection screens from the audit. A Codex attempt (MARZIGO-REMAINING-UI-REFRESH) was rejected as generic. These screens still look older than the rest of the app.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- Artifact first: one published review page with every screen and state, built from the approved Get started shell, Hugeicons, real logos and Zeke poses; product code only when Himesh asks.,Copy comes from origin/main page text; prices come from packages/catalog/rate-card.csv (image $0.0491, Trends $0.011, keyword ideas $0.024, social account about $2 a month).,Success moments (you are in, joined a team, business added) use one wide landscape mint card with Zeke; the person clicks, the card grows to fill the screen in 0.5 s and fades in 0.35 s; no auto advance.,Invite and add business use one calm centered card: business mark band, big name, three short fact rows, and a trust footer naming the sender or what the new business starts with.,Approve an AI: the art panel shows the live chain AI to Marzigo to business instead of a fake app card; permissions split into On its own and Only after your yes (posts, ads, budget raises, calls over $0.50).,Confirm a step says Free in Marzigo and that Meta bills ad spend; the wallet never pays ad spend.,Search data page says Your own account instead of DataForSEO because the repo has no DataForSEO logo.,Left out on purpose: public pages (/u, /f, /s), error pages, tool details sheet, monthly limit dialog and the Astro site.
- Form buttons show a loading state: spinner plus a short doing label (Sending code, Checking code, Saving, Joining, Declining, Adding, Approving, Disconnecting, Confirming), width held, brand color kept, aria-busy; spinner only when the label does not fit. Buttons that only move between pages (Open, Connect your AI) use the grow hand-off instead.
- Businesses without a logo get a WebGL shader mark: a slow three-color flow whose colors come from a hash of the business name (OKLCH, letter stays white). One shared offscreen WebGL context draws every mark into 2D canvases, about 30 fps, paused when the tab is hidden, a still frame for reduced motion, and a matching CSS gradient when WebGL is missing. The add-business side panel takes the same hue.
- Mark shader rebuilt with the shader-art-coding skill (installed globally in WSL): library warpedFbm over PCG-hashed gradient noise in place of a sin hash, linear-light mixing with sRGB decode and encode, TPDF dither, WebGL2. Source mark.glsl, bundled to mark.bundle.glsl; build.py swaps the art constants for name-hash uniforms. The checker caught a reversed smoothstep (undefined in GLSL), now fixed.
- Skill detail screen dropped from the redesign: Marzigo does not show its skills to users (Himesh, 2026-12-09).
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
No fixes recorded yet.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- Artifact: https://claude.ai/artifact/2iWfTiAstYuqWtPTAgVA6h (version 3, shared by link).,Source (git ignored): .tmp/screen-refresh/src.html and .tmp/screen-refresh/build.py, which inline icons, logos and mascot into index.html.,Screens: /app/sign-in, /app/invite/:id, /app/businesses/new, /oauth/authorize, /app/approvals/:id, /app/skills/:name, 17 routes under /app/connections/, plus Getting started as the landing target.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Script syntax check passed (node --check).,Headless sweep of every screen and state at 1280 px light and 375 px dark: no page errors, no horizontal overflow, no empty icons.,Clicked through the grow hand-off for sign up, joining Tidewell and adding Juniper; screenshots reviewed by eye. Motion not checked by eye in a real browser.
- Shader bundle passed glsl_tools check (lint only; glslangValidator not installed) and compiled in headless Chromium WebGL2 via SwiftShader; marks render, differ by name and drift slowly.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-12-09T17:24:19.2681878+05:00 — Task claimed.
- 2026-12-09T17:25:01.8782872+05:00 — Published artifact v1 with all 23 screens; v2 reworked invite, add business, approve an AI and the success hand-off after Himesh feedback; v3 made success cards wide landscape.,Handoff: waiting on Himesh review of the artifact; next is polish of connection pages or confirm and skill, then implementation in apps/web only when asked.
- 2026-12-09T17:28:47.1308521+05:00 — v4: invite (all states) and add business are wide cards on desktop, with a colored side panel holding the business mark and Zeke; phones keep the stacked card. Sign in side panel now shows AI app tiles and a mail tile instead of fake app cards.
- 2026-12-09T17:33:26.8846975+05:00 — v5: loading states on form buttons.
- 2026-12-09T17:39:29.4958114+05:00 — v6: shader marks for initial-letter businesses.
- 2026-12-09T17:42:44.6066659+05:00 — v7: shader marks rebuilt with shader-art-coding and calmed (broader scale, 3 octaves, softer warp).
- 2026-12-09T17:58:08.2308392+05:00 — v9: skill detail screen removed; confirm screen lost the raw details panel and gained a Starts row and a ref line.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
