#!/usr/bin/env bash
# Renders the full website into docs/ (used locally and by the GitHub action).
# Book projects only render their chapters, so slides & handouts are rendered
# in place and copied over afterwards (their relative ../images paths stay valid).
set -euo pipefail
cd "$(dirname "$0")"

quarto render  # the book -> docs/

for f in slides/*.qmd resources/*/*.qmd transfer-assignment.qmd; do
  quarto render "$f"
done

rsync -a --exclude='*.qmd' --exclude='_metadata.yml' slides resources images docs/
cp transfer-assignment.pdf docs/
