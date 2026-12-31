#!/usr/bin/env bash
# Usage: scan.sh [source-dir]   (default: src)
# Lists lines worth reviewing. A hit is a prompt to look, not proof of a problem.
# Exits 0 when the scan completes, with or without hits. Exits 2 if it cannot run.
set -u
dir="${1:-src}"

command -v rg >/dev/null 2>&1 || { echo "scan.sh needs ripgrep (rg)." >&2; exit 2; }
echo a | rg -qP a 2>/dev/null || { echo "This ripgrep build has no PCRE2 support (-P)." >&2; exit 2; }
[ -e "$dir" ] || { echo "No such path: $dir" >&2; exit 2; }

files='*.{html,css,scss,js,jsx,ts,tsx,vue,svelte,astro,php}'

look() {
  printf '\n== %s\n' "$1"
  # Long lines (minified files, inline SVG) are cut short.
  rg -nP --no-heading --with-filename --max-columns 200 --max-columns-preview -g "$files" -- "$2" "$dir"
  case $? in
    0) ;;
    1) echo "none" ;;
    *) echo "scan failed for this rule" >&2; exit 2 ;;
  esac
}

look "Eyebrow labels (rule 2)" 'uppercase[^"]*tracking-|tracking-[^"]*uppercase|text-transform:\s*uppercase'
look "Pulsing dots (rule 4)" 'animate-(ping|pulse)|animation(-name)?:[^;]*(ping|pulse)'
look "Greetings (rule 5)" '(?i)good (morning|afternoon|evening)\b|welcome back'
look "Toasts to justify (rule 6)" '\btoast(\.success)?\('
look "Sparkles icon (rule 7)" '\b(Wand)?Sparkles?(Icon)?\b|auto_awesome|(fa|lucide|icon)-[a-z-]*sparkles?|\x{2728}'
look "Arrows (rule 8)" '\x{2192}|&rarr;|<Arrow(Up)?Right'
look "Decorative numbers (rule 9)" '>\s*0[1-9]\.?\s*<'
look "Separator characters (rule 10)" '\x{2022}|\x{00B7}|&(bull|middot);|>\s*\|\s*<'
look "Vague buttons (rule 14)" '>\s*(Submit|OK|Okay|Confirm|Yes|Go|Continue|Let.s go!?|Get started|Learn more)\s*<'
look "AI words (rule 15)" '(?i)\b(seamless(ly)?|effortless(ly)?|supercharge[ds]?|elevate|unleash|empower(s|ing)?|game[- ]chang(er|ing)|cutting[- ]edge|next[- ]gen(eration)?|reimagined|unlock (your|the|new|effortless))\b'
look "Vague errors (rule 17)" '(?i)\boops\b|something went wrong|an error (has )?occurred|try again later'
look "Unusual characters (rule 19)" '[\x{00A7}\x{00B6}\x{2014}\x{2026}\x{201C}\x{201D}]|&(sect|para|mdash|hellip|ldquo|rdquo);'
look "Numbers that need a source (rule 20)" '>\s*[0-9][0-9,.]*[kKM]?(\+|x|%)\s*<'
look "Beige backgrounds (rule 22)" '(?i)#f[4-9a-f][ef][0-9a-f](d[0-9a-f]|e[0-9])\b|bg-(amber|orange|stone)-50\b'
look "Default font or icons (rule 23)" 'font-family:\s*["\x27]?(Inter|Roboto|Arial|Open Sans|Lato|Helvetica)\b|family=(Inter|Roboto|Open\+Sans|Lato)\b|\bInter\b.*next/font|lucide'
look "Colored left borders (rule 24)" 'border-l-(2|4|8|\[[0-9])|border-(left|inline-start)(-width)?:\s*([2-9]|[1-9][0-9])px'
look "Glows, gradients and grid backgrounds (rules 25, 26)" '(linear|radial|conic)-gradient\(|bg-(gradient|linear|radial|conic|grid)-|shadow-\[0_0_|box-shadow:\s*0 0 [1-9]|bg-clip-text'
look "Emoji (rule 27)" '\p{Emoji_Presentation}|\x{FE0F}'
look "Images with no reserved size (rule 45)" '<img(?![^>]*(width|aspect|fill))[^>]*>'
look "Fade-ins (rule 48)" 'whileInView|data-aos|animate-(fade|in\b)|fade-?in|fadeIn'

printf '\n== Font sizes in use (rule 32)\n'
sizes=$(rg -oNIP -g "$files" -- '\btext-(xs|sm|base|lg|[2-9]?xl|\[[0-9.]+(px|rem)\])(?![\w-])|font-size:\s*[^;}"]+' "$dir" | sort | uniq -c | sort -rn)
printf '%s\n' "${sizes:-none}"
