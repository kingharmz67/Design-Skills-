# Design Skills

The skill set for our **Design** Claude Code environment. Every new Design session runs `install.sh`,
which puts all of these into `~/.claude/skills`, so any website we build there uses them automatically.

## What gets installed

**Our own (the `.md` files next to install.sh, edit these freely)**
- `web-build-stack`: the house workflow. Says which skills to use for a build and in what order.
- `site-features`: our 11 house buttons and the "not AI slop" checklist.

**Outside skills (pinned in `install.sh` to the exact commit that was reviewed)**
- GSAP (8 skills): animation
- UI/UX Pro Max (7 skills): design system, colours, fonts, UX rules
- MotionSites web builder: reference designs to build from
- Taste Skill (`design-taste-frontend`): anti-slop rules and a browser finish gate
- Algorithmic Art (Anthropic): original generative art with p5.js
- Scroll Craft (`/scroll-craft`): premium scroll-driven landing pages and layered heroes
- MengTo/Skills: 29 hand-picked web-design skills (glass, text reveals, shadows, page playbooks, anti-slop audits)

Plus the **21st** MCP server (component library). Its API key lives in the environment's network secrets,
never in this repo.

## Adding or updating a skill

1. Review the skill's files and scripts before adding it.
2. Our own skills: add a `NAME.md` file next to `install.sh` (it becomes the `NAME` skill).
3. Outside skills: add a pinned `get ...` line to `install.sh` (repo URL + full commit id).
4. Commit. New Design sessions pick it up automatically; no environment change needed.

Never put API keys or passwords in this repo: it is public.
