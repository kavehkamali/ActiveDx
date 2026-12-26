#!/bin/bash
# Fills the page from results/ and puts it on the gh-pages branch.
set -euo pipefail
cd "$(dirname "$0")"; node analyse.js page; touch dist/.nojekyll
export GIT_INDEX_FILE="$PWD/.git/pages-index"; rm -f "$GIT_INDEX_FILE"
git --work-tree=dist add -f -A .; T=$(git write-tree); P=$(git rev-parse -q --verify refs/heads/gh-pages || true)
C=$(git commit-tree "$T" ${P:+-p "$P"} -m "Page from $(git rev-parse --short main)"); unset GIT_INDEX_FILE
git update-ref refs/heads/gh-pages "$C"; git push -q origin gh-pages; echo pushed
