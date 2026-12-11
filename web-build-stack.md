---
name: web-build-stack
description: Our house workflow for building any website, landing page, hero, section or UI. Load it first
  whenever the user asks to create, redesign or improve a site or page; it says which installed skills and
  tools to use and in what order.
---
# Web build stack
Before building, load and follow these installed skills and tools:
- ui-ux-pro-max: run its design-system search first
  (python3 ~/.claude/skills/ui-ux-pro-max/scripts/search.py "<product> <industry> <mood>" --design-system)
  and use the colors, fonts, layout pattern and checklist it returns.
- motionsites-web-builder: for any website, landing page or hero, start from the closest reference design
  in its examples/INDEX.md, make it ours (new copy, palette, media), then screenshot and fix it as the
  skill describes.
- gsap-core, gsap-timeline, gsap-scrolltrigger (plus gsap-react or gsap-frameworks for React, Vue or
  Svelte): use GSAP for all animation, with gsap.matchMedia() so prefers-reduced-motion is respected.
- 21st MCP server: before writing each UI section, search 21st for that section, compare a few results,
  fetch the best one with get_component (free plan: 2 fetches a day, so fetch only the top pick), and
  adapt its structure to our design tokens instead of copying its style.
- site-features: always load it; add the house buttons that fit this site's real actions and run its
  not-AI-slop checklist before delivering.
- design-taste-frontend: on every build follow its house rules, copy rules and finish gate (scripts/gate.mjs);
  if skills disagree, the user's brief wins, then taste-skill.
- algorithmic-art: when a hero or background needs original generative art (p5.js), use it instead of stock
  imagery or decorative blobs.
- scroll-craft (also /scroll-craft): for premium scroll-driven, cinematic or "Apple-style" pages and layered
  heroes. Build from the client's own or licensed photos; its kie.ai image generation is paid, so only use it
  when the user has set KIE_AI_API_KEY and asked for generated imagery.
If a skill or tool is not available, say which one and continue without it.
Never invent testimonials, client logos, results or prices. Use clearly marked sample content instead.
