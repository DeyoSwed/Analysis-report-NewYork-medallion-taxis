#!/usr/bin/env bash
# Copy the figures this code makes into the paper's private Overleaf repo.
# Only generated files go one way, from here to the paper; the paper's text
# never comes into this repository.
#
# Usage: ./sync-figures.sh [path to a clone of the paper repo]
# (default: next to this repo; cloned there on first use)
# Then in Overleaf: Menu > GitHub > Pull changes.
set -euo pipefail

PAPER_REPO=git@github.com:DeyoSwed/Analysis-of-New-York-s-medallion-yellow-taxis.git
ROOT="$(git -C "$(dirname "$0")" rev-parse --show-toplevel)"
PAPER_DIR="$(realpath -m "${1:-$ROOT/../Analysis-of-New-York-s-medallion-yellow-taxis}")"

# file here : path in the paper repo
FILES=(
  "Average_Demand_Day.png:images/Average_Demand_Day.png"
  "Average_Demand_Time.png:images/Average_Demand_Time.png"
  "correlation_matrix.png:images/correlation_matrix.png"
  "correlation_matrix_reduced.png:images/correlation_matrix_reduced.png"
)

cd "$ROOT"
[ -d "$PAPER_DIR/.git" ] || git clone -q "$PAPER_REPO" "$PAPER_DIR"
if [ -n "$(git -C "$PAPER_DIR" status --porcelain)" ]; then
  echo "$PAPER_DIR has uncommitted changes; commit or stash them first." >&2
  exit 1
fi
git -C "$PAPER_DIR" pull -q --ff-only   # take in edits pushed from Overleaf first

for pair in "${FILES[@]}"; do
  src="${pair%%:*}"; dst="${pair#*:}"
  mkdir -p "$PAPER_DIR/$(dirname "$dst")"
  cp "$src" "$PAPER_DIR/$dst"
done

git -C "$PAPER_DIR" add -A
if git -C "$PAPER_DIR" diff --cached --quiet; then
  echo "The paper's figures are already up to date."
  exit 0
fi
git -C "$PAPER_DIR" commit -q -m "Update figures from $(basename "$ROOT") $(git rev-parse --short HEAD)"
git -C "$PAPER_DIR" push -q   # never force: that breaks Overleaf's sync
echo "Pushed. In Overleaf: Menu > GitHub > Pull changes."
