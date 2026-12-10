#!/usr/bin/env bash
# Builds dist/ from the skill source. Run before every commit (the GitHub Action runs it too).
set -euo pipefail
cd "$(dirname "$0")"
S=plugins/how-to-erppkg/skills/how-to-erppkg
mkdir -p dist
{
  echo "# How to ERPPKG — all-in-one (latest)"
  echo
  sed '1,/^---$/{/^---$/!d};/^---$/d' "$S/SKILL.md" | sed '/^## Step 0/,/^## Who uses the system/{/^## Who uses the system/!d}'
  for f in login billing receipts-tds journals purchases gst send-print tasks faq; do
    echo; echo "---"; echo; cat "$S/references/$f.md"
  done
} > dist/how-to-erppkg-all-in-one.md
rm -rf dist/browser-skill
echo "built dist/"
