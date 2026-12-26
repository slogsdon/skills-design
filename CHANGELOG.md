# Changelog

## 0.4.0 — 2026-12-26

**Added `unslop-ui`** — reviews and fixes app screens that read as
AI-generated: 20 rules, a ripgrep source scan, and a critique that always runs
twice. The existing skills cover brand and social artifacts; none covered
product UI such as forms, lists, modals and loading states.

It reads `design-anti-patterns.md` as the hard floor. That file allows a thin
left rule on callouts, and the new skill keeps that: its ban on colored left
borders applies to rows, cards and list items only.

Rule names come from @gkurttech's "How to unslop your UI", parts 1 and 2.

## 0.3.0 — 2026-08-04

**Added `figure-audit`** — decides whether an article should get a figure at
all: `additive`, `performative`, or `none`, against a five-type taxonomy where
each type carries a hard entry requirement.

It ran 9 times as a hand-written prompt during the shane.logsdon.io v3 work
(2026-08). The rubric is the reason this is a skill rather than a saved
prompt — the five types, their entry requirements, the one-figure limit, and
the "prefer none" default are a standard, and a standard retyped from memory
drifts lenient. The default is rejection: most articles should get no figure.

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
