# Changelog

## 0.2.0 — 2026-08-04

**Removed 7 streaming and speaking artifact generators:**
`design-obs-alert-overlay`, `design-obs-scene-pack`, `design-stream-overlay`,
`design-twitch-panels`, `design-podcast-cover`, `design-talk-slide`,
`design-speaker-bio-card`.

**Why:** a prompt-and-skill audit over 539 sessions (2026-04-03 → 2026-08-04)
found zero invocations of any of them, and no session title across the whole
corpus mentioned streaming, Twitch, OBS, podcasting, or conference speaking.
They generated artifacts for activities that are not part of the tracked
personal-brand program, while competing for trigger matching with the
generators that are.

**Where the content went:** SKILL.md and `examples/sample.html` for all seven
remain in this repo's git history at `00fa2d0` and earlier. If any of these
activities starts up, restore from there rather than rewriting.

**Kept** — the brand-program set plus general artifacts: `design-plan`,
`design-system`, `design-ui-components`, `design-blog-hero`,
`design-linkedin-post`, `design-twitter-card`, `design-quote-card`,
`design-carousel-slide`, `design-instagram-post`, `design-youtube-thumbnail`,
`design-youtube-channel-art`, `design-newsletter-header`,
`design-business-card`, `design-landing-page`, `design-link-in-bio`,
`pdf-html`, `pdf-paginated`, `screenshot-html`.

## 0.1.0

Initial release — 23 design templates plus screenshot-html PNG export.
