#!/bin/bash
# Installs our Design skill set into ~/.claude/skills.
# Run by the "Design" cloud environment's setup script at the start of every new session.
# Every outside skill is pinned to the exact commit that was reviewed; to update one, review the new
# version first, then change its commit below.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
SK="${HOME:-/root}/.claude/skills"; mkdir -p "$SK"; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
get(){ git init -q "$2" && git -C "$2" fetch -q --depth 1 "$1" "$3" && git -C "$2" checkout -q FETCH_HEAD; }
fail(){ echo "design skills: $1 install failed" >&2; }

# 1) 21st MCP server (its API key is injected by the environment's network proxy, never stored here)
if command -v claude >/dev/null 2>&1; then
  claude mcp get 21st >/dev/null 2>&1 || claude mcp add --scope user --transport http 21st \
    https://21st.dev/api/mcp --header "x-api-key: proxy-injected" >/dev/null || fail "21st MCP"
fi

# 2) Outside skills, pinned (reviewed 2026-12-07 to 2026-12-11)
get https://github.com/greensock/gsap-skills.git "$T/g" aed9cfd3277740755f6bfc1155c7aa645403b760 \
  && cp -r "$T"/g/skills/gsap-* "$SK"/ || fail "GSAP"
get https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git "$T/u" c07c6f51911d87841fefb4589e0ebeeb39e3b6d7 \
  && cp -r "$T"/u/.claude/skills/* "$SK"/ || fail "UI/UX Pro Max"
get https://github.com/Motionsites-AI/claude-skill.git "$T/m" a57e6d245ec4982fd804db5ac38711569bdfd094 \
  && cp -r "$T"/m/plugins/motionsites-web-builder/skills/motionsites-web-builder "$SK"/ || fail "MotionSites"
mkdir -p "$SK/design-taste-frontend"
get https://github.com/Leonxlnx/taste-skill.git "$T/t" 952435f63acece7d2fcb4b4d3c1786c1c43603e0 \
  && cp -r "$T"/t/skills/taste-skill/. "$SK"/design-taste-frontend/ || fail "taste-skill"
get https://github.com/anthropics/skills.git "$T/a" c82f95bc9d46711013adb11f692bcd915f559ce0 \
  && cp -r "$T"/a/skills/algorithmic-art "$SK"/ || fail "algorithmic-art"
get https://github.com/nateherkai/scroll-craft.git "$T/sc" 75d81f74e83692add18cd7a8a8e078b8a887a579 \
  && cp -r "$T"/sc/plugins/nateherk-design/skills/scroll-craft "$SK"/ || fail "scroll-craft"

# MengTo/Skills: only the 29 web-design skills we chose (sparse download, about 36 MB instead of 351 MB)
MENG_COMMIT=05c9baf082f31086c43b7d1d4824bba89c2974b4
MENG_SKILLS="
agent-skills/ui/audit-ai-design-slop agent-skills/ui/black-liquid-glass agent-skills/ui/design-first-ui-prompting
agent-skills/ui/moss-glass-controls agent-skills/ui/no-ai-design-slop agent-skills/ui/refract-liquid-glass
agent-skills/ui/segmented-field-menu agent-skills/ui/shade-glass-button-press
agent-skills/web-design/build-awwwards-quality-sites agent-skills/web-design/landing-page
agent-skills/web-design/pricing-page agent-skills/web-design/beautiful-shadows agent-skills/web-design/progressive-blur
agent-skills/web-design/scroll-scrubbed-word-reveal agent-skills/web-design/staggered-word-reveal
agent-skills/web-design/masked-reveal agent-skills/web-design/marquee-loop agent-skills/web-design/css-border-gradient
agent-skills/web-design/gradient-border-flashlight agent-skills/web-design/animation-on-scroll
agent-skills/web-design/editorial-service-booking agent-skills/web-design/product-proof-saas
agent-skills/web-design/reveal-hover-effect agent-skills/web-design/image-first-grid-layout
agent-skills/web-design/atmosphere-background agent-skills/web-design/scroll-progress-timeline
agent-skills/codex/optimize-web-animations agent-skills/codex/audit-reference-originality
agent-skills/media/unsplash-asset-images"
if git init -q "$T/mt" && git -C "$T/mt" remote add origin https://github.com/MengTo/Skills.git \
  && git -C "$T/mt" sparse-checkout set --no-cone $MENG_SKILLS \
  && git -C "$T/mt" fetch -q --depth 1 --filter=blob:none origin "$MENG_COMMIT" \
  && git -C "$T/mt" checkout -q FETCH_HEAD; then
  for p in $MENG_SKILLS; do cp -r "$T/mt/$p" "$SK"/ || fail "MengTo $(basename "$p")"; done
else fail "MengTo"; fi

# 3) taste-skill's browser checker looks for Chrome at /usr/bin/chromium; link the preinstalled Chromium
C=$(ls -d /opt/pw-browsers/chromium-*/chrome-linux*/chrome 2>/dev/null | head -1)
[ -n "$C" ] && [ ! -e /usr/bin/chromium ] && ln -s "$C" /usr/bin/chromium 2>/dev/null

# 4) Our house skills, from this repo (each NAME.md becomes ~/.claude/skills/NAME/SKILL.md)
for f in "$HERE"/*.md; do n=$(basename "$f" .md); [ "$n" = README ] && continue
  mkdir -p "$SK/$n" && cp "$f" "$SK/$n/SKILL.md" || fail "house skill $n"; done
echo "design skills: installed into $SK"
exit 0
