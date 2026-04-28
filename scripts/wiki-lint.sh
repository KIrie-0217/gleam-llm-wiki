#!/usr/bin/env bash
# wiki-lint.sh — Deterministic health checks for the Gleam LLM Wiki
# Run from the repository root: ./scripts/wiki-lint.sh
set -euo pipefail

WIKI_DIR="wiki"
CONTENT_DIRS="$WIKI_DIR/concepts $WIKI_DIR/conventions $WIKI_DIR/reference"
EXIT_CODE=0

red()   { printf '\033[0;31m%s\033[0m\n' "$*"; }
green() { printf '\033[0;32m%s\033[0m\n' "$*"; }
yellow(){ printf '\033[0;33m%s\033[0m\n' "$*"; }
header(){ printf '\n━━━ %s ━━━\n' "$*"; }

# Collect all content pages (basename without .md)
pages=$(find $CONTENT_DIRS -name '*.md' -exec basename {} .md \; | sort -u)
page_count=$(echo "$pages" | wc -l | tr -d ' ')

# Collect all wikilink targets referenced from content pages
targets=$(grep -roh '\[\[[a-z][a-z0-9-]*\]\]' $CONTENT_DIRS | sed 's/\[\[//;s/\]\]//' | sort -u)

header "1. Missing Pages (wikilinks → no file)"
missing=0
while IFS= read -r target; do
  if ! echo "$pages" | grep -qx "$target"; then
    red "  MISSING: [[$target]] — linked but no page exists"
    missing=$((missing + 1))
  fi
done <<< "$targets"
if [ "$missing" -eq 0 ]; then
  green "  OK: all wikilink targets have corresponding pages"
else
  EXIT_CODE=1
fi

header "2. Orphan Pages (no incoming links from other pages)"
orphans=0
while IFS= read -r page; do
  count=$(grep -rl "\[\[$page\]\]" $CONTENT_DIRS 2>/dev/null | grep -v "/$page\.md$" | wc -l | tr -d ' ')
  if [ "$count" -eq 0 ]; then
    yellow "  ORPHAN: $page (0 incoming links)"
    orphans=$((orphans + 1))
  fi
done <<< "$pages"
if [ "$orphans" -eq 0 ]; then
  green "  OK: all pages have at least 1 incoming link"
fi

header "3. Frontmatter Check"
required_fields="title type sources related confidence gleam_version source_count created updated last_verified"
fm_errors=0
for f in $CONTENT_DIRS/*.md; do
  [ -f "$f" ] || continue
  page=$(basename "$f" .md)
  missing_fields=""
  for field in $required_fields; do
    if ! grep -q "^${field}:" "$f"; then
      missing_fields="$missing_fields $field"
    fi
  done
  if [ -n "$missing_fields" ]; then
    red "  $page: missing$missing_fields"
    fm_errors=$((fm_errors + 1))
    EXIT_CODE=1
  fi
done
if [ "$fm_errors" -eq 0 ]; then
  green "  OK: all $page_count pages have complete frontmatter"
fi

header "4. Index Sync"
index_errors=0
while IFS= read -r page; do
  if ! grep -q "\[\[$page\]\]" "$WIKI_DIR/index.md"; then
    red "  NOT IN INDEX: $page"
    index_errors=$((index_errors + 1))
    EXIT_CODE=1
  fi
done <<< "$pages"
if [ "$index_errors" -eq 0 ]; then
  green "  OK: all $page_count pages listed in index.md"
fi

header "5. Stale tmp/ Files"
if [ -d "tmp" ]; then
  tmp_count=$(find tmp -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
  if [ "$tmp_count" -gt 0 ]; then
    yellow "  $tmp_count stale file(s) in tmp/:"
    find tmp -name '*.md' -exec echo "    {}" \;
  else
    green "  OK: tmp/ is clean"
  fi
else
  green "  OK: no tmp/ directory"
fi

header "Summary"
echo "  Pages: $page_count"
echo "  Missing pages: $missing"
echo "  Orphans: $orphans"
echo "  Frontmatter errors: $fm_errors"
echo "  Index sync errors: $index_errors"

if [ "$EXIT_CODE" -eq 0 ]; then
  green "  PASS"
else
  red "  FAIL (see errors above)"
fi

echo ""
echo "Checks NOT included (require LLM sub-agent):"
echo "  - Stale sources (raw/ updated since last_verified)"
echo "  - Code examples using deprecated syntax"
echo "  - Contradiction detection between pages"
echo "  - gleam_version vs current Gleam release"

exit $EXIT_CODE
