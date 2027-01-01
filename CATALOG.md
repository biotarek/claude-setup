## Catalog: what install.sh installs

Pinned to a commit or version unless marked "latest". Plugin skills show up as plugin:skill.

Always:
- skill-inspector skill + skillspector CLI (NVIDIA/skillspector, latest): scan a skill or plugin before installing it.
- egm plugin (google/elephant-goldfish-model, latest): reviewer agents for design docs and READMEs.
- design-taste-frontend skill (Leonxlnx/taste-skill, latest, through npx skills@1.8.1).
- playwright-cli 0.1.24 (npm) and its skill: browser automation with /opt/pw-browsers/chromium.
- img2threejs skill (npm img2threejs 0.2.0, ref v2.0.1): an object or image to a three.js model.
- scrapling 0.5.1 (pip), scrapling-official skill (D4Vinci/Scrapling@bb223f2) and scrapling MCP: web scraping.
- agent-skills plugin (addyosmani/agent-skills, latest): engineering workflow skills and reviewer agents.
- About 140 design skills from nexu-io/open-design@e427ad9: decks, video and poster templates, social cards, UI styles,
  image and video generation, GSAP, Figma. Skipped there on purpose (duplicates of other skills, or not useful here):
  brainstorming docx doc minimax-docx pdf minimax-pdf pptx slides pptx-generator taste-skill taste-skill-v1 gpt-tasteskill frontend-design
  frontend-skill soft-skill redesign-skill image-to-code-skill agent-browser full-page-screenshot artifacts-builder web-artifacts-builder
  plan-design-review copywriting research-decision-room pr-feedback-quality-gate brand-extract od-next-media-inputs library-curator ui-ux-pro-max
  impeccable-design-polish.
- context7 plugin (upstash/context7, latest) and context7-mcp skill (@8dc5615): current library docs. Key: network secret for mcp.context7.com.
- 21st plugin and 21st-magic MCP (21st-dev/magic-mcp, latest): UI components. Key: network secret for 21st.dev.
- graphify 0.9.108 (PyPI graphifyy) and its skill: knowledge graphs.
- strix 1.7.0 (PyPI strix-agent) and 9 security-testing skills (usestrix/strix@928b1ca).
- chrome-devtools MCP 1.13.0 and lighthouse 13.6.0 (npm), with skills a11y-debugging cookie-debugging debug-optimize-lcp
  memory-leak-debugging troubleshooting.
- ponytail plugin (DietrichGebert/ponytail@ebd8654).
- kicad and jlcpcb skills (aklofas/kicad-happy@6b9767e): PCB design in KiCad and ordering from JLCPCB.
- ngspice (apt, latest): circuit simulator. The kicad skill runs its SPICE checks with it.
- HyperFrames v0.10.69 skills (heygen-com/hyperframes@3eb71f5): hyperframes hyperframes-cli hyperframes-registry media-use
  reverse-any-video style-sampling. The environment sets HYPERFRAMES_NO_TELEMETRY=1 and allows static.heygen.ai.
- Firebase skills (firebase/agent-skills@99954a3): firebase-basics firebase-auth-basics firebase-firestore
  firebase-security-rules-auditor firestore-rules-creation.
- claude-video-vision plugin (jordanrendric/claude-video-vision@4a4f990, server 1.4.0 on Node 24): watch a video as frames
  (watch-video command). Audio needs GEMINI_API_KEY; its local whisper models come from huggingface.co, which is not allowed here,
  so call video_watch with skip_audio when there is no key.
- impeccable plugin (pbakaus/impeccable@dfc1d23): design, critique, audit and polish a frontend (/impeccable audit, polish, ...),
  with quick checks on UI edits. Replaces open-design's impeccable-design-polish, which is skipped.
- humanizer (blader/humanizer@772ddef, from library.tsv): rewrite AI-sounding English so it reads like a person wrote it.
- teardown (elvarofficial/teardown@a91262a, from library.tsv): a real machine as an interactive 3D page people can take apart, with an
  optional video. Here: npm install in its folder, skip npx playwright install, and set CHROMIUM=/opt/pw-browsers/chromium.
- Video finishing skills (iamaanahmad/agents-video-editing-skills@263d96d, from library.tsv): ffmpeg-essentials audio-mixing
  captions-subtitles video-qa platform-export. Whisper transcription in captions-subtitles needs a model download from a host
  that is not allowed here; captions written from a known script work.
- cad-models skill (this repo) and CadQuery 2.8.0 in ~/.venvs/cad, run with cad-python: 3D parts and enclosures as STEP and STL.
- motion-stack skill (this repo): animated React sites with GSAP, Lenis and React Bits.

Only when a repo in the session needs them:
- next.config.*: netlify-config netlify-frameworks netlify-caching (netlify/context-and-tools@7b7bae3),
  react-best-practices (vercel-labs/agent-skills@18e8440), cloudinary-transformations cloudinary-upload (cloudinary-devs/cloudinary-plugin@821835c).
- gradlew: android-cli android-permissions-security android-intent-security migrate-xml-views-to-jetpack-compose (android/skills@7f7b217),
  android-design (allexp1/android-design@e479db9), android-compose-design (NI3singh/android-compose-design-skill@9a9f6c4),
  and the Android SDK in /opt/android-sdk (platform 36, build-tools 36.0.0, platform-tools).
- *.ino files: esp32-arduino-development (Erablitek/esp32-arduino-development@8540c24) and arduino-cli 1.6.1 (downloads.arduino.cc).
  The ESP32 core is not preinstalled (1.2 GB download, 7.8 GB on disk, about a minute). Before the first compile run:
  arduino-cli core update-index && arduino-cli core install esp32:esp32@3.3.12
- A CLAUDE.md that mentions ocrmypdf: tesseract-ocr and ghostscript (apt), ocrmypdf 16.13.0.

On demand: vetted and pinned in library.tsv, installed only when a task needs them. get-skill lists them; get-skill NAME installs one.
- anatomy: detailed, interactive isometric figures that explain a technical idea as a physical object.
- anima: sourced, interactive figures of anatomy, physiology, pharmacology, cells and molecules.
- seecode: animated, explorable diagrams in 45 types (flowchart, architecture, sequence, state, gantt, org chart) from a JSON spec.
- factory: a factory or production line as a live 3D miniature in one HTML page.
- marketingskills: 53 marketing skills (CRO, copywriting, SEO, ads, email, launch). Install only the ones needed:
  get-skill marketingskills SKILL... (ad-creative and marketing-psychology are already installed from open-design).
- motion-skills: 10 motion graphics and video skills (explainer, animated charts and infographics, lower thirds, b-roll for
  talking-head videos, Remotion, canvas animation, art direction). Install only the ones needed: get-skill motion-skills SKILL...
- motion-design-craft: motion rules for video (durations, easing, read time for on-screen text, beat grids).
- accessibility-audit, code-review-web, content-and-copy, brand-identity (rampstackco/claude-skills@9d281db): a full WCAG audit,
  a web code review with Next.js notes, website copy, and a brand identity system.
- doc-coauthoring (anthropics/skills): a guided workflow for writing docs, proposals and specs together.
- resumeskills: 22 career skills (CV, cover letter, LinkedIn, interview prep, job-post match, portfolio case study, salary).
  Install only the ones needed: get-skill resumeskills SKILL...

Left out on purpose:
- tinycharts: PolyForm Noncommercial license, so not for company work.
- greensock/gsap-skills: already installed; the gsap-* skills from open-design are the official ones at the same commit.
- hyperframes-html-video (agents-video-editing-skills): the official hyperframes skills above cover it.
- claude-mem: its memory stays on the machine, and every cloud session starts on a new one. Its cloud sync is a paid outside
  service that would receive all session activity, and it summarizes every tool call with Claude, using the plan's limits.

Not from this repo: the other plugins and skills in a session (for example superpowers, canva, brightdata, small-business,
and Anthropic's own skills) are synced from the user's claude.ai account.
