---
name: site-features
description: Our house button features and anti-AI-slop rules for every website built in Design. Load it with
  web-build-stack whenever building or redesigning a site or page, and add the features that fit its actions.
---
# Site features
## Pick, don't pile on
- Use only the features that match a real action on this site, usually 3 to 5. All 11 on one page is slop.
- One motion language per site: the same easing, durations, radius and colours on every button.
- Every feature works by keyboard and touch, keeps a visible focus ring, and becomes an instant state change
  under prefers-reduced-motion. Press feedback 100-150ms, state changes 200-300ms, never block the next click.
- Default easing cubic-bezier(.22,1,.36,1); springy overshoot only where a feature says so.
## The 11 buttons
1. Spinner check (submit, order, save, book): lock the width, swap the label for a spinner, then morph into a
  check and a past-tense label ("Ordered"), hold 1.5s, revert. On failure show an error state, never spin forever.
2. Hold to fill (destructive or big commitments: cancel, delete): hold about 1.5s while a fill sweeps across;
  releasing early drains it back; completes with a check. Label "Hold to cancel". Space/Enter hold works too.
3. Slide to confirm (checkout, pay, book): drag a thumb along a track; past 85% it snaps to the end and confirms,
  otherwise springs back. Track text fades as the thumb passes. role=slider; arrow keys or Enter also confirm.
4. Shake on wrong code (promo code, PIN, login, form errors): once per failed submit, translateX 0,-6,6,-4,4,0
  over about 350ms, error border, and a message beside the field in aria-live. Never shake without text.
5. Heart pop (favourite, like, save an item): scale .8 > 1.2 > 1 with a spring, fill colour, 6-8 small particles
  burst out and fade in about 500ms, count ticks up. aria-pressed toggles; un-liking is a quiet un-fill.
6. Grows into screen (menu, cart, gallery, product detail, booking): the button itself expands into the panel
  (View Transitions API, or FLIP with transform/clip-path); content fades in after the shape lands; closing
  shrinks back into the button. Focus moves into the panel and returns to the button on close.
7. "Copied" (promo codes, address, phone, email, code): icon and label swap to a check and "Copied" at a fixed
  width, revert after about 1.8s, announced in aria-live. navigator.clipboard in the click handler, with a
  fallback message if it is refused.
8. Says why when gray (any button that can be unavailable): use aria-disabled, not disabled, so it stays focusable;
  on hover, tap or focus show a short reason ("Pick a size first") and highlight the missing field.
9. Plus menu (3-5 quick actions: order, call, directions, share): a round + rotates 45deg into x and the actions
  fan out with labels, 35ms stagger; Esc, outside click or choosing one closes. aria-expanded on the trigger.
10. Bouncy switch (filters, settings, subscribe): the knob slides with a slight overshoot
  (cubic-bezier(.34,1.56,.64,1), 300ms), stretches a little mid-move, track fills. role=switch, aria-checked.
11. Liquid glass (hero CTA or nav over a photo, video or rich gradient only): translucent pill, backdrop-filter
  blur + saturate, bright inner top edge, soft inner shadow. SVG feDisplacementMap refraction only behind
  @supports in Chromium; fall back to blur, then a solid fill. Check 4.5:1 text contrast on the busiest part
  of the background; prefers-reduced-transparency gets the solid fill.
## Not AI slop
- Decide the name, mark, palette and fonts from the business's own world before building. No Inter-only
  default, no purple or indigo gradients, no gradient text on one word.
- No reflex pill badge over a centred hero; no hero > three identical cards > pricing template; vary sections.
- No emoji icons, no letter-in-a-rounded-square logos, no filler blobs or stock-looking props.
- Real or clearly marked sample content only: no invented stats, testimonials, client logos or prices.
- Copy is specific to this business (real menu items, hours, street, people), short, no slogans.
- Every interactive element has hover, press, focus, loading, disabled and error states.
- Before delivering, look at the screenshot and ask: could this page belong to any other business? If yes,
  push the brand's own idea further before shipping.
