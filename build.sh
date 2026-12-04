#!/usr/bin/env bash
# Builds dist/ from the skill source. Run before every commit (the GitHub Action runs it too).
set -euo pipefail
cd "$(dirname "$0")"
S=plugins/how-to-erppkg/skills/how-to-erppkg
mkdir -p dist
{
  echo "# How to ERPPKG — all-in-one (latest)"
  echo
  sed '1,/^---$/{/^---$/!d};/^---$/d' "$S/SKILL.md"
  for f in login billing receipts-tds purchases gst send-print tasks faq; do
    echo; echo "---"; echo; cat "$S/references/$f.md"
  done
} > dist/how-to-erppkg-all-in-one.md
# Upload-once skill for the Claude app: loader + offline fallback copy
rm -rf dist/browser-skill && mkdir -p dist/browser-skill/how-to-erppkg/offline
cp browser-skill/SKILL.md dist/browser-skill/how-to-erppkg/SKILL.md
cp dist/how-to-erppkg-all-in-one.md dist/browser-skill/how-to-erppkg/offline/
echo "built dist/"
