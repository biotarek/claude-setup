#!/bin/bash
# Installs Claude Code skills, plugins and tools in every cloud session. The Default environment's setup script
# fetches this repo at a pinned commit and runs this file from the folder that holds the session's repos. Never fatal.
export HOME="${HOME:-/root}"; export PATH="$HOME/.local/bin:/opt/node22/bin:$PATH"  # Agent tools for every session, pinned; never fatal.
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)  # this repo
T=$(mktemp -d); if git clone -q --depth 1 https://github.com/NVIDIA/skillspector "$T/skillspector"; then
  uv tool install -q --force "skillspector[mcp] @ $T/skillspector" || echo "setup: skillspector install failed"
  mkdir -p "$HOME/.claude/skills/skill-inspector"; cp "$T/skillspector/skills/skill-inspector/SKILL.md" "$HOME/.claude/skills/skill-inspector/"
else echo "setup: could not clone skillspector"; fi; rm -rf "$T"
claude plugin marketplace add google/elephant-goldfish-model; claude plugin install egm@egm || echo "setup: egm install failed"
npx -y skills@1.8.1 add https://github.com/Leonxlnx/taste-skill --skill design-taste-frontend -g -a claude-code -y >/dev/null || echo "setup: taste-skill install failed"
npm install -g @playwright/cli@0.1.24 >/dev/null 2>&1 || echo "setup: playwright-cli install failed"; mkdir -p "$HOME/.playwright"
[ -f "$HOME/.playwright/cli.config.json" ] || echo '{"browser":{"browserName":"chromium","launchOptions":{"executablePath":"/opt/pw-browsers/chromium"}}}' > "$HOME/.playwright/cli.config.json"
(cd "$HOME" && NO_UPDATE_NOTIFIER=1 playwright-cli install --skills --global >/dev/null) || echo "setup: playwright skill failed"
npx -y img2threejs@0.2.0 install --host claude --ref v2.0.1 >/dev/null || echo "setup: img2threejs install failed"
getdir() { local d; d=$(mktemp -d); git -C "$d" init -q && git -C "$d" remote add origin "https://github.com/$1" &&
  git -C "$d" sparse-checkout set --no-cone $(printf '/%s ' "${@:3}") >/dev/null 2>&1 &&
  git -C "$d" fetch -q --depth 1 --filter=blob:none origin "$2" && git -C "$d" checkout -q FETCH_HEAD && echo "$d"; }
put() { [ -e "$1" ] && rm -rf "$HOME/.claude/skills/${1##*/}" && cp -r "$1" "$HOME/.claude/skills/"; }
inst() { local d p; d=$(getdir "$@") && { for p in "${@:3}"; do put "$d/$p"; done; rm -rf "$d"; } || echo "setup: $1 failed"; }
python3 -m pip install -q "scrapling[ai]==0.5.1" >/dev/null 2>&1 || echo "setup: scrapling install failed"
if d=$(getdir D4Vinci/Scrapling bb223f2f5fc8f743772751a5ce283ef7851ca6be agent-skill/Scrapling-Skill); then
  mv "$d/agent-skill/Scrapling-Skill" "$d/scrapling-official"; put "$d/scrapling-official"; rm -rf "$d"; else echo "setup: scrapling skill failed"; fi
claude mcp add --scope user scrapling -- scrapling mcp >/dev/null 2>&1 || echo "setup: scrapling mcp failed"
claude plugin marketplace add addyosmani/agent-skills >/dev/null; claude plugin install agent-skills@addy-agent-skills >/dev/null || echo "setup: agent-skills failed"
SKIP=" brainstorming docx doc minimax-docx pdf minimax-pdf pptx slides pptx-generator taste-skill taste-skill-v1 gpt-tasteskill "
SKIP+=" frontend-design frontend-skill soft-skill redesign-skill image-to-code-skill agent-browser full-page-screenshot "
SKIP+=" artifacts-builder web-artifacts-builder plan-design-review copywriting research-decision-room pr-feedback-quality-gate brand-extract od-next-media-inputs library-curator ui-ux-pro-max "
SKIP+=" impeccable-design-polish "  # the impeccable plugin below is the original
if d=$(getdir nexu-io/open-design e427ad965595382fa3ba25ce172b1d7f732458d0 skills); then
  for s in "$d"/skills/*/; do b=$(basename "$s"); [ -f "$s/SKILL.md" ] || continue; [[ "$SKIP" == *" $b "* ]] && continue
    n=$(sed -n 's/^name: *//p' "$s/SKILL.md" | head -1 | tr -d "\"'\r"); n=${n:-$b}
    [ -e "$HOME/.claude/skills/$n" ] || cp -r "$s" "$HOME/.claude/skills/$n"; done; rm -rf "$d"; else echo "setup: open-design skills failed"; fi
claude plugin marketplace add upstash/context7 >/dev/null; claude plugin install context7@context7-marketplace >/dev/null || echo "setup: context7 failed"
if d=$(getdir upstash/context7 8dc5615b35535ca6425b3389598ed5d1ae50e3e1 skills/context7-mcp); then put "$d/skills/context7-mcp"; rm -rf "$d"; else echo "setup: context7 skill failed"; fi
claude plugin marketplace add 21st-dev/magic-mcp >/dev/null; claude plugin install 21st@21st-dev >/dev/null || echo "setup: 21st failed"
claude mcp add --scope user --transport http 21st-magic https://21st.dev/api/mcp --header "x-api-key: proxy-injected" >/dev/null 2>&1 || echo "setup: 21st mcp failed"
uv tool install -q graphifyy==0.9.108 && graphify install >/dev/null || echo "setup: graphify failed"; uv tool install -q strix-agent==1.7.0 || echo "setup: strix cli failed"
if d=$(getdir usestrix/strix 928b1ca66ea5a00e7fe83f0fce84c7d557ff8091 skills); then for s in "$d"/skills/*/; do [ -f "$s/SKILL.md" ] && put "${s%/}"; done
  rm -rf "$d"; else echo "setup: strix skills failed"; fi
npm install -g chrome-devtools-mcp@1.13.0 lighthouse@13.6.0 >/dev/null 2>&1 || echo "setup: devtools/lighthouse install failed"
claude mcp add --scope user chrome-devtools -- chrome-devtools-mcp --headless --isolated --executablePath /usr/bin/google-chrome \
  --no-usage-statistics --no-performance-crux >/dev/null 2>&1 || echo "setup: chrome-devtools mcp failed"
G="$(npm root -g)/chrome-devtools-mcp/skills"; for s in a11y-debugging cookie-debugging debug-optimize-lcp memory-leak-debugging troubleshooting; do put "$G/$s"; done
P=~/.claude/vendor/ponytail; touch ~/.claude/.ponytail-statusline-nudged; if d=$(getdir DietrichGebert/ponytail ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10 .claude-plugin hooks skills); then
  rm -rf "$P"; mkdir -p "${P%/*}" && mv "$d" "$P" && claude plugin marketplace add "$P" >/dev/null && claude plugin install ponytail@ponytail >/dev/null || echo "setup: ponytail failed"; fi
npm install -g claude-video-vision@1.4.0 >/dev/null 2>&1 || echo "setup: claude-video-vision server failed"
V=~/.claude/vendor/claude-video-vision; N=/opt/node24/bin/node; [ -x $N ] || N=node  # its MCP server needs Node 24
if d=$(getdir jordanrendric/claude-video-vision 4a4f99016f249a24018cd19b66531ebbcd58024b .claude-plugin skills commands agents); then rm -rf "$V"; mkdir -p "${V%/*}" && mv "$d" "$V" &&
  printf '{"claude-video-vision":{"command":"%s","args":["%s/claude-video-vision/dist/index.js"]}}\n' "$N" "$(npm root -g)" > "$V/.mcp.json" &&
  claude plugin marketplace add "$V" >/dev/null && claude plugin install claude-video-vision@claude-video-vision >/dev/null || echo "setup: claude-video-vision failed"; else echo "setup: claude-video-vision failed"; fi
I=~/.claude/vendor/impeccable; if d=$(getdir pbakaus/impeccable dfc1d237aa85aace4f0a0b5d3dfd14a41626803a .claude-plugin plugin); then rm -rf "$I"; mkdir -p "${I%/*}" && mv "$d" "$I" &&
  claude plugin marketplace add "$I" >/dev/null && claude plugin install impeccable@impeccable >/dev/null || echo "setup: impeccable failed"
  sh "$I/plugin/skills/impeccable/scripts/impeccable" engine-probe >/dev/null 2>&1 || echo "setup: impeccable engine failed"; else echo "setup: impeccable failed"; fi
inst aklofas/kicad-happy 6b9767e19979cdef91631573753b1547efdbeab9 skills/kicad skills/jlcpcb
inst heygen-com/hyperframes 3eb71f5abbad0334efc2f4a69bee4ba500933570 skills/{hyperframes,hyperframes-cli,hyperframes-registry,media-use,reverse-any-video,style-sampling}  # HyperFrames v0.10.69
if d=$(getdir firebase/agent-skills 99954a30898bb5ddc8152ee10e124dc3b4106bf7 skills); then for s in basics auth-basics firestore security-rules-auditor; do
  put "$d/skills/firebase-$s"; done; put "$d/skills/firestore-rules-creation"; rm -rf "$d"; else echo "setup: firebase skills failed"; fi
if ls */next.config.* >/dev/null 2>&1; then inst netlify/context-and-tools 7b7bae3041df96c61854a20459f6775b1bcc9d63 skills/netlify-config skills/netlify-frameworks skills/netlify-caching
  inst vercel-labs/agent-skills 18e8440f8e9eebe072fe1617bf19af957e942a97 skills/react-best-practices
  inst cloudinary-devs/cloudinary-plugin 821835c5361b2a49493ece36077a50989b13f912 skills/cloudinary-transformations skills/cloudinary-upload; fi
if ls */gradlew >/dev/null 2>&1; then L=security/android; inst android/skills 7f7b21730a605d112ca9f79b6e40105ce7b670ee devtools/android-cli $L-permissions-security $L-intent-security
  inst android/skills 7f7b21730a605d112ca9f79b6e40105ce7b670ee jetpack-compose/migration/migrate-xml-views-to-jetpack-compose
  inst allexp1/android-design e479db911d35f3e5366d4776b0820cf1813a3565 android-design
  if d=$(getdir NI3singh/android-compose-design-skill 9a9f6c4f7afff72a4d38304add19b2eb740693e5 SKILL.md references); then
    mkdir "$d/android-compose-design" && mv "$d/SKILL.md" "$d/references" "$d/android-compose-design/"; put "$d/android-compose-design"; rm -rf "$d"; fi
  A=/opt/android-sdk; M=$A/cmdline-tools/latest/bin/sdkmanager; Z=/tmp/clt.zip; [ -x $M ] || { curl -fsSL -o $Z https://dl.google.com/android/repository/commandlinetools-linux-16111833_latest.zip &&
    echo "e025545c62a8e64c7559119566a569fb1dec5f60  $Z" | sha1sum -c --quiet - && unzip -q -o $Z -d /tmp/clt && mkdir -p $A/cmdline-tools &&
    mv /tmp/clt/cmdline-tools $A/cmdline-tools/latest; rm -rf /tmp/clt $Z; }
  (yes | $M --licenses; $M "platforms;android-36" "build-tools;36.0.0" platform-tools) >/dev/null 2>&1 || echo "setup: android sdk failed"
  for g in */gradlew; do [ -f "${g%gradlew}local.properties" ] || echo "sdk.dir=$A" > "${g%gradlew}local.properties"; done; fi
if find . -maxdepth 4 -name '*.ino' | grep -q . && d=$(getdir Erablitek/esp32-arduino-development 8540c24b06170c2bbcffa624fc89ad9b20ee373a SKILL.md references templates); then
  E="$HOME/.claude/skills/esp32-arduino-development"; rm -rf "$E"; mkdir -p "$E"; cp -r "$d/SKILL.md" "$d/references" "$d/templates" "$E/"; rm -rf "$d"; fi
if find . -maxdepth 4 -name '*.ino' | grep -q . && ! command -v arduino-cli >/dev/null; then Z=/tmp/arduino-cli.tgz; mkdir -p ~/.local/bin  # without the ESP32 core (1.2 GB)
  curl -fsSL -o $Z https://downloads.arduino.cc/arduino-cli/arduino-cli_1.6.1_Linux_64bit.tar.gz && echo "dfc19ec8da960ac5ab8b527a8964ce1ba9252b29bf025971c496efc3294f24c4  $Z" | sha256sum -c --quiet - &&
    tar -xzf $Z -C ~/.local/bin arduino-cli || echo "setup: arduino-cli failed"; rm -f $Z; fi
if grep -qs ocrmypdf */CLAUDE.md; then (apt-get update -qq; DEBIAN_FRONTEND=noninteractive apt-get install -y -qq tesseract-ocr ghostscript) >/dev/null 2>&1; uv tool install -q ocrmypdf==16.13.0; fi
command -v ngspice >/dev/null || { apt-get update -qq; DEBIAN_FRONTEND=noninteractive apt-get install -y -qq ngspice; } >/dev/null 2>&1 || echo "setup: ngspice failed"  # SPICE for the kicad skill
mkdir -p ~/.local/bin ~/.claude/skills ~/.claude/claude-setup
cp "$HERE/library.tsv" ~/.claude/claude-setup/ && cp "$HERE/bin/get-skill" ~/.local/bin/ && chmod +x ~/.local/bin/get-skill  # skill library
for n in $(awk -F'\t' 'NR>1 && $5=="always" {print $1}' "$HERE/library.tsv"); do get-skill "$n" >/dev/null || echo "setup: $n failed"; done
grep -qs '^# Cloud notes$' ~/.claude/CLAUDE.md || { echo; cat "$HERE/claude-notes.md"; echo; cat "$HERE/CATALOG.md"; } >> ~/.claude/CLAUDE.md  # rules and catalog for Claude
uv venv -q --python 3.12 "$HOME/.venvs/cad" && uv pip install -q --python "$HOME/.venvs/cad/bin/python" cadquery==2.8.0 || echo "setup: cadquery failed"
printf '#!/bin/sh\nexec %s "$@"\n' "$HOME/.venvs/cad/bin/python" > "$HOME/.local/bin/cad-python" && chmod +x "$HOME/.local/bin/cad-python"
for s in "$HERE"/skills/*/; do put "${s%/}"; done  # our own skills, kept in this repo
exit 0
