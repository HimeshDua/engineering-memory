# Visuals: tools, images and videos

Read this before you pick a diagram tool, build an HTML page, or make an image or a video. The core profile keeps the rules on when to make a visual and where to save it.

- Diagrams: SVG, Excalidraw or tldraw. Mermaid only inside files that draw it, such as GitHub Markdown or an HTML page.
- HTML pages: for bigger findings, make one clean page. Add tabs, toggles or sliders when they help me explore.
- Images: use the newest gpt-image model through Codex. In Codex, use `$imagegen`. In Claude, ask Codex CLI to make it:

  `codex exec --skip-git-repo-check -s workspace-write -C <folder> "Use \$imagegen to make: <full prompt>. Save it as <name>.png in this folder."`

  Codex cannot see our chat, so write a full prompt. If the file is not in the folder, look in `~/.codex/generated_images/`. Look at the image and make it again if it is wrong. If Codex errors or reports a usage limit, use a diagram or HTML page instead.

- Videos: only when I ask for one. Use Remotion for motion graphics and ElevenLabs for the voice, with the newest, most expressive voice model. Write the script in simple English. Never put API keys in files you commit.

Make every visual clean and beautiful, with a lot of space and little text.
