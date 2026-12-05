# Artifact workflow

Read this before major UI work, a UI prototype, or publishing an artifact. The core profile points here.

- Start major UI work with a working, published artifact for review. Implement it in the product when I explicitly ask. Use claude.ai when available or the current tool’s publishing host otherwise. Honor any host or local-only preference I give. Ask if prototype versus implementation is unclear.
- For an existing screen, use the checkout or reference I am reviewing. Read the screen, its shared components, and the relevant saved design decisions. Trace what people can do before replacing a control. For a fresh design, start with the product's design system and the user's task.
- Keep changes inside the agreed area. Reuse the product's shell, spacing, typography, tokens, icons, and interactive controls where available. Carry through hover, focus, keyboard, open, close, save, and cancel behavior wherever they apply. For approved implementation, check the existing APIs before expanding scope.
- Make the first view show the task with realistic synthetic data and concise labels. Build the smallest complete interaction I can try. When I request alternatives, show distinct ways to do the same task with comparable data and all existing actions unless I ask to change them. Refine the direction I choose.
- Exercise the main interaction and its important edge cases. Inspect a rendered preview when available within my check permissions. Choose the states and screen sizes that could change the design decision. Report what you actually verified.
- Publish privately by default and confirm the host reports success before sharing the link. For related feedback, read the latest published version, preserve other edits and the current audience, and republish at the same link. Start a new artifact for unrelated work. My request covers publication subject to tool approvals and my separate Git and archive rules.
