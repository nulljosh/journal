#!/usr/bin/env bash
# Publish the journal to Cloudflare Pages.
# Jekyll builds locally, then we ship _site via wrangler pages deploy.
set -euo pipefail
cd "$(dirname "$0")/.."

# Fresh graphs go into the build, not into git: put the committed copies back on exit.
trap 'git restore _includes/graphs assets/og' EXIT
python3 scripts/graphs.py

# Gate: post rules are checked mechanically, not just written in CLAUDE.md.
# The linter is written in Plank (brew install nulljosh/tap/plank-lang). The Python one is for a Mac without it.
if command -v plank >/dev/null; then plank run scripts/lint-posts.pk; else python3 scripts/lint-posts.py; fi

# A new post includes its graph, so CI's checkout needs that file once. Commit only files git has never seen.
new=$(git ls-files --others --exclude-standard _includes/graphs assets/og)
if [ -n "$new" ]; then
  git add $new
  git commit -m "graphs: add new post" -- $new
  git push
fi

bundle exec jekyll build

# journal.jaybulb.com is attached to the `journal-heyitsmejosh` project, NOT
# `journal` -- deploying to `journal` succeeds and changes nothing live.
npx wrangler pages deploy _site --project-name journal-heyitsmejosh --branch=main

./scripts/sync-portfolio.sh
