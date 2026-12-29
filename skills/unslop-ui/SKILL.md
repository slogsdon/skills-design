---
name: unslop-ui
description: Audit and fix product UI that reads as AI-generated, using 50 rules, a source scan and a two-pass deletion critique. Covers app screens, dashboards, forms, settings, lists and modals. Use when Shane says "unslop this", "this UI looks AI-generated", "clean up this screen", "de-slop the dashboard", "/unslop-ui", or before calling any new or changed app screen done. Do NOT use for social artifacts or brand work (use the design-* skills), for choosing a visual direction (use design-plan), or for prose (use humanize).
---

# Skill: /unslop-ui [path or screen]

Make a generated interface read as if someone decided every element on it. Most fixes are deletions.

**Don't:** restyle what should be deleted. **Don't** add an element to fix a problem another element caused. **Don't** treat a scan hit as a verdict or a clean scan as a pass. **Don't** claim to have studied an app or taken a screenshot that you did not.

## Precedence

1. The project's `DESIGN.md` or existing design system
2. `../../design-anti-patterns.md`, the hard floor shared by this plugin. Read it first; its rules are not repeated here unless product UI needs something more specific.
3. The rules below

**Left rules:** the shared file allows a thin left rule on callouts in body content. That stands. Rule 24 covers rows, cards and list items.

**Component library:** `design-ui-components` offers a text button with an arrow suffix, numbered eyebrows and dot-separated badges for brand artifacts. Do not use those on product screens unless `DESIGN.md` asks for them (rules 2, 8, 9, 10).

## Rules

### Remove
1. **Extra text.** Delete text that repeats a label, explains an obvious control or narrates what a button will do.
2. **Eyebrow labels.** No tracked capitals or pill above a heading. If it holds a real fact, move that into the heading or the line below.
3. **Badges on normal states.** Put normal status in the row's secondary text. Badge only the row that needs attention.
4. **Fake live dots.** A dot or pulse appears only on something live right now, bound to real state.
5. **Greetings.** Open with what the person came for: "5 repairs today", not "Good morning, Dave".
6. **Toasts for the obvious.** A switch that moved is its own confirmation.
7. **The sparkles icon.** Name the action: Summarize, Shorten.
8. **Arrows on buttons.** Keep chevrons on rows that open something and the outward arrow on external links.
9. **Decorative numbers.** Number only steps that happen in order.
10. **Separator characters.** No dots or pipes between facts. Use columns and spacing.
11. **Borders.** Spacing and headings do the grouping. Never a box in a box.
12. **Duplicate components.** Same job, same component. Four on/off settings use the same switch.

### Write
13. **Plain names.** Name a thing by what it is. A page that lists files is called Files.
14. **Buttons name the action.** Verb plus object: Send invite, Archive class. Not Submit, OK, Confirm or Let's go.
15. **No AI words.** Seamlessly, effortless, unlock, supercharge, elevate, game-changing, cutting-edge. Delete the word and keep the noun.
16. **Words customers know.** Unplugged, not DISCONNECTED. Send home, not Initiate retrieval.
17. **Say what went wrong.** Give the cause and the next step, mark the field at fault, and make the button do the fix.
18. **One format** each for dates, times, currency and numbers, through a shared helper.
19. **Ordinary characters.** No section signs, pilcrows, em dashes or ellipses as decoration, and no quote marks around control names.
20. **No invented numbers.** Every customer count, rating, uptime or speed claim needs a source. Without one, show the product doing its job.

### Style
21. **Color only for meaning.** Grey icons, black action, one color for what needs attention.
22. **No default beige.** Cream page, serif headline and rust button is the new purple gradient. Take the palette from the subject.
23. **No default font or icon set.** Choose both together so stroke weight and letter weight agree.
24. **No colored left borders** on rows, cards or list items. If the color carried meaning, say it in words.
25. **No glows or gradients.** One flat surface color, one flat action color.
26. **No grid or dot backgrounds** behind content.
27. **No emoji as icons.** One icon set, one stroke weight, one color. Skip the icon if the label is clear alone.
28. **Real photos.** Never draw a scene where a photo belongs. With no photo, leave a labelled gap and ask for one.
29. **One strong visual anchor** per page. Give it the space and cut the text it replaces.
30. **One primary button** per screen. Everything else is secondary.
31. **Logos over name lists** for brands people know on sight, each with an accessible name.
32. **Three text sizes per component, at most.** Build hierarchy with weight and color first.
33. **Nested corners match.** Inner radius equals outer radius minus the gap.
34. **Quiet scrollbars.** Slim, visible, and never pushing content: `scrollbar-width: thin; scrollbar-gutter: stable`.

### Lay out
35. **Study real apps.** Compare three that solve the same screen, name the structure they share and use it. If you cannot open any, say so.
36. **One app.** Screens share title position, row height, button shape, case and time format.
37. **One width** for every page in a section. Tabs must not make the edges jump.
38. **One left edge** for title, labels, fields and buttons.
39. **Numbers line up.** Right-aligned, `font-variant-numeric: tabular-nums`, consistent decimals.
40. **Group related things.** Space between groups is several times the space inside them.
41. **Controls sit beside what they change.** No quick actions panel.
42. **Text gets its space first.** Shrink the control, for example a select in place of a segmented control.

### Behave
43. **No modal from a modal.** Do the sub-task inline, for example with an autocomplete field, or give the flow its own page.
44. **Whole row clickable.** Stretch the row's main link over the row. Never nest a control inside a link.
45. **No layout shift.** Reserve space for images, banners and async rows.
46. **Rows highlight** on hover and on keyboard focus.
47. **One skeleton,** shaped like the final content, then the content. An empty state appears only after a response arrives empty.
48. **No fade-in on scroll.** Content is there when the person gets to it.
49. **Filters live in the URL,** with search, sort and tab, and survive a reload.

### Finish
50. **Critique it, then delete more.** Always two passes. The second finds what the first made look normal.

## When a rule bends

- **1:** keep text that states a cost, a deadline, a required format or something that cannot be undone.
- **6:** failures still need a message, and screen readers still need the new state announced.
- **15:** judge the use, not the word. "Unlock" is right for a door.
- **19:** legal documents need section signs, and quoted speech needs quote marks.
- **22, 23, 25:** a palette, typeface or gradient named in `DESIGN.md` stays.
- **31:** keep visible names when logos are unfamiliar, look alike or need to be searched.
- **37:** long reading text and wide tables can differ. Keep the left edge fixed.
- **44:** with several row actions, keep one main target and put the other buttons above the overlay.
- **46:** touch screens have no hover. Use a pressed state.
- **49:** leave out names, emails and other personal data. URLs end up in logs and shared links.
- **50:** do not cut filters, bulk actions or accessibility text for looking busy. Ask, or check usage.

## Steps

1. Read `../../design-anti-patterns.md`, then the project's `DESIGN.md` and existing components if there are any.
2. Run the scan and judge each hit in context:
   ```bash
   bash <skill-dir>/scripts/scan.sh <source-dir>
   ```
   It covers rules 2, 4 to 10, 14, 15, 17, 19, 20, 22 to 27, 32, 45 and 48 in part. The rest need eyes on the code or the screen.
3. Render the screen at 390px and 1280px wide and look at both. Render a neighbouring screen too, for rules 36 and 37. If you cannot render it, say the review was source-only.
4. **Pass 1:** list every element a user would not miss. Delete those and close the gaps.
5. Fix what remains: words, then style, then layout, then behavior.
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

The rules come from @gkurttech's "How to unslop your UI", parts 1 to 5, condensed. The exceptions, scan and output format are additions.
