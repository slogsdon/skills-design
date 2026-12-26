---
name: unslop-ui
description: Audit and fix product UI that reads as AI-generated, using 20 rules, a source scan and a two-pass deletion critique. Covers app screens, dashboards, forms, settings, lists and modals. Use when Shane says "unslop this", "this UI looks AI-generated", "clean up this screen", "de-slop the dashboard", "/unslop-ui", or before calling any new or changed app screen done. Do NOT use for social artifacts or brand work (use the design-* skills), for choosing a visual direction (use design-plan), or for prose (use humanize).
---

# Skill: /unslop-ui [path or screen]

Make a generated interface read as if someone decided every element on it. Most fixes are deletions.

**Don't:** restyle what should be deleted. **Don't** add an element to fix a problem another element caused. **Don't** treat a scan hit as a verdict or a clean scan as a pass. **Don't** claim to have studied an app or taken a screenshot that you did not.

## Precedence

1. The project's `DESIGN.md` or existing design system
2. `../../design-anti-patterns.md`, the hard floor shared by this plugin. Read it first; its rules are not repeated here unless product UI needs something more specific.
3. The rules below

**Left rules:** the shared file allows a thin left rule on callouts in body content. That stands. The ban below covers rows, cards and list items.

## Rules

### Remove
1. **Extra text.** Delete text that repeats a label, explains an obvious control or narrates what a button will do.
2. **Eyebrow labels.** No tracked capitals or pill above a heading. If it holds a real fact, move that into the heading or the line below.
3. **Badges on normal states.** Put normal status in the row's secondary text. Badge only the row that needs attention.
4. **Fake live dots.** A dot or pulse appears only on something live right now, bound to real state.

### Write
5. **Plain names.** Name a thing by what it is. A page that lists files is called Files.
6. **Buttons name the action.** Verb plus object: Send invite, Archive class. Not Submit, OK, Confirm or Let's go.
7. **Ordinary characters.** No section signs, pilcrows, em dashes or ellipses as decoration, and no quote marks around control names.
8. **No invented numbers.** Every customer count, rating, uptime or speed claim needs a source. Without one, show the product doing its job.

### Style
9. **No colored left borders** on rows, cards or list items. If the color carried meaning, say it in words.
10. **No glows or gradients.** One flat surface color, one flat action color.
11. **No emoji as icons.** One icon set, one stroke weight, one color. Skip the icon if the label is clear alone.
12. **Three text sizes per component, at most.** Build hierarchy with weight and color first.
13. **One component per job.** Four on/off settings use the same switch. Check the project before writing a new one.
14. **Quiet scrollbars.** Slim, visible, and never pushing content: `scrollbar-width: thin; scrollbar-gutter: stable`.

### Behave
15. **No modal from a modal.** Do the sub-task inline, for example with an autocomplete field, or give the flow its own page.
16. **No layout shift.** Reserve space for images, banners and async rows.
17. **Whole row clickable.** If a row opens something, stretch its main link over the row, with hover and focus states. Never nest a control inside a link.
18. **One skeleton,** shaped like the final content, then the content. An empty state appears only after a response arrives empty.
19. **Study real apps.** Compare three that solve the same screen, name the structure they share and use it. If you cannot open any, say so.

### Finish
20. **Critique it, then delete more.** Always two passes. The second finds what the first made look normal.

## When a rule bends

- **1:** keep text that states a cost, a deadline, a required format or something that cannot be undone.
- **7:** legal documents need section signs, and quoted speech needs quote marks.
- **10:** a brand gradient named in `DESIGN.md` stays where the brand puts it.
- **17:** with several row actions, keep one main target and put the other buttons above the overlay.
- **20:** do not cut filters, bulk actions or accessibility text for looking busy. Ask, or check usage.

## Steps

1. Read `../../design-anti-patterns.md`, then the project's `DESIGN.md` and existing components if there are any.
2. Run the scan and judge each hit in context:
   ```bash
   bash <skill-dir>/scripts/scan.sh <source-dir>
   ```
   It covers rules 2, 4, 6, 7, 8, 9, 10, 11, 12 and 16 in part. The rest need eyes on the code or the screen.
3. Render the screen at 390px and 1280px wide and look at both. If you cannot render it, say the review was source-only.
4. **Pass 1:** list every element a user would not miss. Delete those and close the gaps.
5. Fix what remains: words, then style, then behavior.
6. **Pass 2:** render again and repeat step 4 on the result.
7. Check that nothing functional went with the clutter: labels, focus states, error text, keyboard access.

If asked only to audit, stop after step 3 and report the same findings without editing.

## Output

```
screen:     <path or name>
reviewed:   rendered at 390 and 1280 | source only
pass 1:     <element removed> (rule n), ...
pass 2:     <element removed> (rule n), ...
changed:    <before> -> <after> (rule n), ...
kept:       <rule broken on purpose> because <reason>
unverified: <what could not be checked>
```

An empty pass 2 needs a sentence saying what you considered and why it stayed.

## Source

The 20 rule names come from @gkurttech's "How to unslop your UI", parts 1 and 2. The exceptions, scan and output format are additions.
