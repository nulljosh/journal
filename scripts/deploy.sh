#!/usr/bin/env bash
# Publish the journal to Cloudflare Pages.
# Jekyll builds locally, then we ship _site via wrangler pages deploy.
set -euo pipefail
cd "$(dirname "$0")/.."

# Gate: post rules are checked mechanically, not just written in CLAUDE.md.
python3 scripts/graphs.py
# The linter is written in Plank (brew install nulljosh/tap/plank-lang). The Python one is for a Mac without it.
if command -v plank >/dev/null; then plank run scripts/lint-posts.pk; else python3 scripts/lint-posts.py; fi

# graphs.py writes generated assets; commit them so CI's checkout has what this build has.
git add _includes/graphs assets/og
git diff --cached --quiet || { git commit -m "graphs: regenerate"; git push; }

bundle exec jekyll build

# journal.jaybulb.com is attached to the `journal-heyitsmejosh` project, NOT
# `journal` -- deploying to `journal` succeeds and changes nothing live.
npx wrangler pages deploy _site --project-name journal-heyitsmejosh --branch=main

./scripts/sync-portfolio.sh
