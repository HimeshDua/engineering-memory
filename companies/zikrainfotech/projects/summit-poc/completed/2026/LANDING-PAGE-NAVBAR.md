<!-- engineering-memory:metadata:start
{
  "schemaVersion": 1,
  "companyId": "zikrainfotech",
  "projectId": "summit-poc",
  "taskId": "LANDING-PAGE-NAVBAR",
  "title": "Keep landing navbar visible with shadcn navigation",
  "status": "completed",
  "repositoryKey": "github.com/summit-ehr/summit-poc",
  "branch": "feat/landing-page-improvements",
  "worktree": "\\\\wsl.localhost\\Ubuntu\\home\\hems\\projects\\summit-poc\\.worktrees\\landing-page-improvements",
  "claimId": "83b93406-d771-49f3-89d3-4496b9b2b9fb",
  "startedAt": "2026-09-10T19:14:01.1860251+05:00",
  "updatedAt": "2026-10-07T22:26:14.3675991+05:00",
  "completedAt": "2026-10-07T22:26:14.3675991+05:00",
  "fixCount": 47,
  "relatedTaskIds": [],
  "overlapDecision": "User explicitly requested registration of the existing branch and worktree created in this conversation. Exact Git overlaps are this unclaimed checkout, not an existing task. SDEV-223 is unrelated intake work; previous landing redesign is historical. Live provider evidence was unavailable.",
  "changeRequest": null
}
engineering-memory:metadata:end -->

# LANDING-PAGE-NAVBAR: Keep landing navbar visible with shadcn navigation

## Summary
<!-- engineering-memory:summary:start -->
Keep the landing navbar visible at the top with a permanent background, remove scroll animation, use shadcn navigation, and retain logo plus Summit on the left with navigation and early access on the right. Apply the requested UI, layout, accessibility, typography, and poteto-mode skills.
<!-- engineering-memory:summary:end -->

## Problem
<!-- engineering-memory:problem:start -->
Not recorded yet.
<!-- engineering-memory:problem:end -->

## Root cause
<!-- engineering-memory:root-cause:start -->
Not established yet.
<!-- engineering-memory:root-cause:end -->

## Decisions
<!-- engineering-memory:decisions:start -->
- User selected generated hero concept 1, editorial minimalism. Replace the rejected mountain hero with white space, oversized two-line dark headline, right-side supporting copy with blue divider, text early-access link, and real product recording below on pale blue. Keep fixed navigation opaque white and align its width with the hero.
- User requested replacing hero GIF with component-built clinical workspace based on selected design image. Use fictional demo patient content and local-only interactions. Remove hero recording reference and the now-unused optional video-control plumbing; preserve recordings elsewhere.
<!-- engineering-memory:decisions:end -->

## Fixes delivered
<!-- engineering-memory:fixes:start -->
1. Implemented a fixed opaque home navbar and replaced custom desktop navigation with shadcn NavigationMenu. Removed scroll listeners, hide/condense state, intersection observer, and header animation. Preserved the 74px hero offset and existing route targets; tightened small-screen brand spacing.
2. Redesigned hero with two-column desktop headline and supporting copy/actions, stacked mobile layout, tighter spacing, smaller bounded product preview, one restrained ridgeline scene outside copy, and no entrance animation. Added optional native preview controls enabled only in hero.
3. Implemented selected editorial concept: More presence / Less paperwork headline, blue text early-access action, right-hand copy with blue divider, opaque white navbar, and wide real product recording on pale-blue band. Removed mountains and extra hero action; retained video controls.
4. Replaced hero recording with responsive ClinicalWorkspacePreview built from React and shadcn. Fictional patient note, local draft editing with save/cancel, and Note/Instructions/Summary tabs. Added editor focus entry/return. Removed unused hero capture configuration and prior optional video controls.
5. Simplified hero copy and capped desktop headline size; removed decorative divider and blue preview ground. Flattened nested preview panels, removed duplicate note index and decorative icons, reduced labels, made note text darker, and added explicit local focus outlines. Preserved tabs and draft edit/save/cancel.
6. Applied supplied HCT global theme while preserving Summit brand blue; retained application-specific styles and extra tokens in summit-components.css. Local Inter normal and italic fonts wired into root layout. Tightened hero headline leading to 1.05 without changing copy.
7. Added wide grouped shadcn navigation dropdowns for all four desktop sections using existing destinations. Hover and open states change text color only. Tightened hero letter and line spacing without copy changes. Preserved fixed solid navbar and keyboard focus outlines.
8. Removed the Request early access CTA from the hero while retaining the navbar CTA and hero content.
9. Reworked hero to match supplied reference composition: left-aligned two-line explanatory headline, medium Inter, description below, shared container with preview and no separate background band. Fluid headline sizing and compact spacing; description wraps naturally on smaller screens.
10. Removed commas full stops and hyphens from hero copy as requested and rephrased description for readability without punctuation
11. Shortened early access CTA labels to Early access across marketing navigation sections footer form signup and not-found links
12. Replaced repeated care headline with One EHR for your clinic / from intake to follow up and added whitespace between rendered headline spans for accessible text and copying. Focused Biome and diff whitespace checks passed.
13. Refined patient timeline into an icon-led editorial journey. Removed visible numbered markers and their n data field, kept workflow order through the ordered list, balanced heading measure and spacing, and used a restrained semantic-token active state.
14. Rebuilt the hero product preview as a high-detail static clinical workspace with product chrome, navigation, patient context, vitals, structured visit note, and a clinician-review assistant panel. Removed all preview state and event handlers; visual controls retain pointer cursors and stay outside the accessibility tree. Added visible Demo data labeling.
15. Strengthened timeline visual identity around one continuous record: added a branded continuity label and connected care-path rail, retained workflow-specific icons, and made the selected waypoint a solid Summit-blue state with restrained surrounding typography.
16. Removed the repeated In command landing section and its duplicate GIF-14 usage while retaining six distinct patient journey stages. Expanded the timeline to a 1440px container, allocated two thirds of the desktop grid to media, made desktop frames full width, and raised phone preview width to 340px with matching image sizing.
17. Removed browser chrome from the hero product preview so the application UI is presented directly. Increased sidebar width and navigation spacing, replaced generic icons with clinical-context icons, removed decorative shadows, and replaced custom underlined tabs and control markup with existing shadcn Tabs, Button, Badge, and Avatar components using global theme defaults.
18. Added subtle SVG Gaussian blur fades at both horizontal edges of the hero product preview on narrow and medium layouts. The fades are pointer-transparent, hidden from assistive technology, and removed at the lg breakpoint where the preview has sufficient page margin.
19. Removed the visible Demo data badge from the product preview. Refined the patient summary area with a responsive four-item clinical vitals grid, contextual Hugeicons, compact units, and useful status details without shadows.
20. Installed Hugeicons React and free icon data packages. Replaced Lucide icons throughout marketing components and shared navigation sheet select and checkbox primitives used by marketing. Added a typed marketing icon adapter and preserved dashboard-specific Lucide usage outside landing scope.
21. Reduced the landing timeline to four distinct stages and four desktop captures only: GIF-01 booking, GIF-08 provider briefing, GIF-10 live workspace, and GIF-14 review and sign. Removed phone-only intake, pre-visit call, and after-visit entries; updated the section promise to end at clinician review. All previews now render as full-width desktop frames.
22. Removed the One continuous record label and the timeline supporting sentence, including their unused content fields. Timeline now opens directly with its main heading.
23. Removed redundant italic payoff copy from all timeline steps and deleted the unused kicker field. Shortened every step body to one direct sentence and simplified titles while preserving the four distinct stages, desktop captures, section heading, and platform link.
24. Made the hero workspace preview full-bleed by separating it from the constrained headline container. Removed horizontal preview padding, side borders, and outer corner rounding while preserving the text content margins and vertical section spacing.
25. Removed the Explore the platform timeline CTA and cleaned up its unused component import and content field.
26. Replaced narrow side-only SVG blur strips with a Linear-inspired responsive visibility vignette. The light-theme SVG veil fades the workspace preview toward the page background at both sides and bottom on small and medium screens, then disappears at the lg breakpoint.
27. Capped the hero workspace preview at Tailwind max-w-7xl and centered it on wide screens. Preserved full-width behavior on smaller screens; restored rounded side borders only at lg where page margins are present.
28. Aligned the workspace logo with the adjacent product header by replacing free top padding with a dedicated h-14 sidebar header row sharing the same bottom border. Moved navigation into a separate padded flex body.
29. Reduced the workspace tab list vertical size from the shadcn default 36px row to a compact 32px row with 2px internal padding, preserving default selected-state styling and horizontal spacing.
30. Removed the remaining large-screen corner radius from the workspace outer frame so the main container uses square corners at every breakpoint.
31. Removed the AM profile control from the workspace top header and removed its now-unused chevron icon import. Preserved the sidebar clinician profile and appointment time.
32. Consolidated patient context into the workspace header: patient icon, Jamie Rivera, Active status, and a compact MRN-age-pronouns line. Moved patient message and overflow actions into the header, removed the duplicated body identity block, and made stat cards the first page content.
33. Fixed the workspace bottom dead band by making the patient workspace column a full-height flex layout and its center/right grid fill remaining height. Anchored the sidebar clinician profile, center clinician-review footer, and assistant composer to their respective bottoms. Added a Plan note section and provider-approval footer to complete the center content.
34. Extended the workspace visibility fade breakpoint from lg to xl, keeping the side and bottom veil visible through layouts below 1280px.
35. Implemented selected horizontal patient journey in light theme using native isometric SVG illustrations and open four-column layout with generous text spacing. Responsive one/two-column arrangement keeps artwork with each stage on smaller screens. Removed GIF previews auto-advance and client effect from this section. Copy makes clinician review before signing explicit.
36. Aligned the hero workspace preview with the headline by replacing max-w-7xl with the same max-w-[1440px] container and responsive px-4, sm:px-6, lg:px-12 horizontal padding used by the hero text.
37. Compressed journey SVG viewBox from 440 to 280 high with gentler 24-unit stage ascent instead of 65. Repositioned symbols onto plane surfaces. Reduced desktop section padding from 112 to 64 pixels and tightened diagram-to-copy spacing. Removed redundant divider. Focused Biome and diff whitespace checks passed.
38. Tightened hero vertical rhythm: headline-to-description spacing now uses mt-4 and sm:mt-5; description-to-workspace spacing now uses mt-6, sm:mt-8, and lg:mt-10 instead of the previous larger steps.
39. Side conversation scoped to closing CTA only: replaced decorative wave and wordmark backdrop with compact navy two-column invitation and high-contrast pale Early access button. Simplified closing copy and retained existing footer and other section work. Focused Biome and diff checks passed. Declared text contrast ratios 15.24 and 13.03 to 1. No browser validation performed.
40. Adjusted closing CTA to the shared light palette after user feedback: white background charcoal heading muted description and standard Summit blue CTA. Removed navy behind footer corners for continuous light transition. Focused Biome and diff checks passed and declared foreground pairs were measured for contrast.
41. Refined native journey SVG artwork with centered common isometric projection thinner layered surfaces selected calendar date structured patient context editable draft and signed note symbols. Kept compact composition and responsive reuse. Focused Biome and diff whitespace checks passed. Changes left uncommitted.
42. Updated closing invitation per explicit dark blur direction: charcoal and navy mixed background with two static low-opacity blurred blue layers. Kept text and pale CTA sharp with decorative layers pointer-inert and hidden from accessibility tree. Focused Biome and diff checks passed.
43. Added an xl-only presentation frame around the hero workspace: faint dashed vertical rails extend beyond the preview and thin bottom rules continue toward the viewport edges, based on the supplied lined-grid reference while preserving the existing smaller-screen fade.
44. Simplified closing band to solid primary Summit blue using bg-brand which resolves to darker brand shade 1478bc on the landing page. Removed blur and color mixing. Used white brand foreground for text and inverse CTA with matching focus offset. Focused Biome and diff checks passed.
45. Side conversation redesigned only whole-system.tsx as grouped care delivery patient experience and practice operations directory with compact shared-workspace SVG and visible links. Preserved all ten existing destinations and removed client hover state and timers. Other active landing edits left alone.
46. Added a shared lower plane to all journey illustrations so booking and draft have the same visible layered depth as review. Preparation retains three planes. Focused Biome and whitespace checks passed. Uncommitted.
47. Added faint 10px dot pattern confined to journey illustration areas with an elliptical mask clearing the center. Decorative pseudo-element stays behind native SVG art and cannot intercept pointer input. Focused Biome and whitespace checks passed. Uncommitted.
<!-- engineering-memory:fixes:end -->

## Affected behavior and files
<!-- engineering-memory:affected:start -->
- None recorded.
<!-- engineering-memory:affected:end -->

## Verification performed
<!-- engineering-memory:verification:start -->
- Focused Biome check passed for both changed files. git diff --check passed. Inspected header rendering, Next Link composition, existing route targets, hero clearance, and anchor offset.
- Hero and two video primitives passed focused Biome and git diff --check. Reviewed 74px fixed-header clearance, timeline anchor, preview asset presence, accessible labeling, and optional controls forwarding. Local source verification only.
- Selected concept implementation passed focused Biome for hero, content, and header plus git diff --check. Inspected responsive type classes, matching content edges, mobile source order, existing early-access link, and presence of all preview media files.
- Three affected files passed focused Biome; git diff --check passed. Server-render smoke verified synthetic demo content, edit control and tab markup, with no video/capture asset in the preview. Reviewed local-only state updates, save/cancel and keyboard focus wiring.
- Focused Biome for three hero files, server-render smoke, and git diff --check passed. Computed declared force-light token contrast: foreground on white 18.05:1; muted on white 5.76:1 and muted background 5.12:1; brand on white 4.73:1. Source inspection covered copy, hierarchy, focus classes, and responsive structure.
- Focused Biome checks passed for theme stylesheets, root layout and hero. CSS parsing and source token comparison passed; git diff whitespace check passed. Font source hashes match. Source-only optional shadcn utility import omitted because this app does not install or consume it.
- Focused Biome checks and git diff whitespace checks passed. Inspected local Radix pointer/click handlers and destination section IDs. No browser validation performed.
- Focused Biome check and git diff whitespace check passed for home-hero.tsx.
- Focused Biome checks on hero component and content passed; git diff whitespace check passed. Inspected content references. No browser validation.
- Focused Biome checks and git diff whitespace check passed. Source inspection confirmed timeline number fields and renders are gone. Browser validation was not run.
- Source search confirmed timeline number fields and number render branches are absent.
- Focused Biome formatting and lint passed for clinical-workspace-preview.tsx. Source inspection confirmed no client directive, state, or event handlers remain; git diff whitespace check passed.
- Focused Biome checks and git diff whitespace check passed for the timeline component and content. Source review confirmed semantic tokens, visible focus remains owned by StickyPreviewList, reduced-motion handling remains intact, and no numbered markers returned. Browser validation was not run.
- Focused Biome and git diff whitespace checks passed. Source assertions confirmed no duplicate capture IDs remain on the landing page and no InCommand references remain. Browser validation was not run.
- Focused Biome formatting and lint passed for clinical-workspace-preview.tsx. Source checks confirmed browser URL chrome and custom tab underline are removed, shadcn default Tabs are used, no state or event handlers were introduced, and git diff whitespace check passed.
- Focused Biome formatting and lint passed for clinical-workspace-preview.tsx. Source inspection confirmed both edge fades, pointer-events-none, aria-hidden SVGs, and lg:hidden responsive removal; git diff whitespace check passed.
- Focused Biome check passed for clinical-workspace-preview.tsx. Confirmed the Demo data string is absent, all four Hugeicons exports exist, and git diff whitespace check passed.
- Focused Biome checks passed for all migrated components. Confirmed all referenced Hugeicons exports resolve and no lucide-react imports remain in marketing source or its icon-bearing shared primitives. Git diff whitespace check passed. No typecheck build or browser validation performed.
- Focused Biome and git diff whitespace checks passed. Source assertion confirmed exactly four unique timeline capture IDs, all registered as desktop, with no phone frame or removed mobile IDs remaining. Browser validation was not run.
- Focused Biome formatting and lint passed for home-hero.tsx and clinical-workspace-preview.tsx. Source inspection confirmed the preview sits outside the 1440px padded container and uses only top and bottom borders; git diff whitespace check passed.
- Focused Biome formatting and lint passed for clinical-workspace-preview.tsx. Source inspection confirmed three gradient fades, Gaussian blur, pointer transparency, assistive-technology hiding, and lg:hidden removal; git diff whitespace check passed.
- Focused Biome and git diff whitespace checks passed for home-hero.tsx and clinical-workspace-preview.tsx. Source inspection confirmed max-w-7xl centering and responsive large-screen side framing.
- Focused Biome formatting and lint passed for clinical-workspace-preview.tsx. Source inspection confirmed both logo and product header use matching h-14 rows; git diff whitespace check passed.
- Focused Biome and git diff whitespace checks passed for clinical-workspace-preview.tsx; source inspection confirmed the compact h-8 tab list override.
- Focused Biome and git diff whitespace checks passed for clinical-workspace-preview.tsx.
- Focused Biome and git diff whitespace checks passed for clinical-workspace-preview.tsx; source inspection confirmed AM no longer appears in the top header.
- Focused Biome formatting and lint passed for clinical-workspace-preview.tsx. Source inspection confirmed Jamie Rivera and MRN metadata render once and the main content begins with the vitals grid; git diff whitespace check passed.
- Focused Biome formatting and lint passed for clinical-workspace-preview.tsx. Source inspection confirmed full-height flex ownership, bottom-anchored profile and review footer, stretched assistant panel, and no residual sidebar bottom padding; git diff whitespace check passed.
- Focused Biome and git diff whitespace checks passed for clinical-workspace-preview.tsx; source inspection confirmed the fade now uses xl:hidden.
- Focused Biome checks passed for journey component SVG component and content. Git diff whitespace check passed. Source inspection confirmed GIF and auto-advance references removed from journey section and semantic ordered stages preserved. No browser validation performed.
- Focused Biome and git diff whitespace checks passed for home-hero.tsx. Source inspection confirmed the headline and workspace wrappers now share identical max-width and horizontal padding rules.
- Focused Biome and git diff whitespace checks passed for home-hero.tsx; source inspection confirmed the reduced responsive spacing values.
- Focused Biome format and check passed for clinical-workspace-preview.tsx; git diff --check passed. No build, typecheck, or browser validation was run.
- Whole-system focused Biome and diff whitespace checks passed. Source checks confirmed ten feature mappings existing destinations and no client state. Computed declared foreground and muted foreground contrast on white as 19.75 and 4.95 respectively. No browser validation performed.
- Confirmed the source worktree was clean after commit 141af4522.
- Focused Biome check passed for the four edited source files and git diff check reported no whitespace errors.
- Focused Biome check passed after the infinite loop update and git diff check reported no whitespace errors.
<!-- engineering-memory:verification:end -->

## Progress and handoff
<!-- engineering-memory:progress:start -->
- 2026-09-10T19:14:01.1860251+05:00 — Task claimed.
- 2026-09-10T19:14:05.2869676+05:00 — Task resumed.
- 2026-09-10T19:18:40.5109876+05:00 — Navbar implementation is local on feat/landing-page-improvements. Existing unrelated generated API changes and node_modules.local were preserved. No commit or push requested.
- 2026-09-10T19:20:27.0875742+05:00 — Scope extended by user to improve the homepage hero in the same worktree. Selected a compact two-column headline/copy layout above the existing product capture; move decorative ridges away from text and preserve clinician-control messaging.
- 2026-09-10T21:14:42.4634435+05:00 — Committed landing page and related theme icon and typography changes as 4016877dc on feat/landing-page-improvements under configured Himesh identity. Pre-commit staged Biome checks passed. Unrelated generated Convex change and untracked local dependency and public font files left uncommitted. No push performed.
- 2026-09-10T21:20:16.4915548+05:00 — User authorized committing all remaining changes including generated Convex metadata and public font assets. Excluded node_modules.local because inspection identified credential-bearing environment data and added a gitignore rule. Staged whitespace and pre-commit Biome checks passed. No push requested.
- 2026-09-10T21:27:02.5412528+05:00 — Committed approved illustration refinement as 56ad422d then implemented an uncommitted boxed layout experiment with four equal bordered stages and lightly tinted artwork areas. Removed unused panoramic SVG component. Focused Biome and whitespace checks passed. Other pending user changes preserved.
- 2026-09-10T21:29:16.4832141+05:00 — Committed approved boxed journey layout as 5dcc8da62 with staged Biome and whitespace checks passing. Other ongoing workspace edits remain uncommitted. No push performed.
- 2026-09-11T15:04:35.3591756+05:00 — Committed the completed landing page refinement batch as 141af4522 before migrating the public marketing routes into the standalone Summit HCT landing repository.
- 2026-09-11T15:58:35.6329291+05:00 — Replaced the animated integrations carousel with a static horizontal technology strip using local brand SVGs and removed its client state and marquee CSS.
- 2026-09-11T16:02:13.0182412+05:00 — Changed the centered technology row to a seamless two-track infinite loop without an animation control and restored each logo original brand color.
- 2026-10-05T15:05:46.2793317+05:00 — Task rebound: summit-poc moved from the Windows checkout to WSL on 2026-10-05; same branch, worktree recreated at the same commit with its uncommitted changes re-applied
- 2026-10-07T22:26:14.3675991+05:00 — Task closed as completed: Closed on user request 2026-10-07: old task with no PR on its branch; no further work planned.
<!-- engineering-memory:progress:end -->

## Change-request description
<!-- engineering-memory:change-description:start -->
Not created yet.
<!-- engineering-memory:change-description:end -->
