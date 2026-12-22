# Contributing to journal

## Setup

```
git clone https://github.com/nulljosh/journal.git
cd journal
bundle install
bundle exec jekyll serve
```

## Test

```
bundle exec jekyll build
python3 scripts/lint-posts.py
python3 scripts/lint-posts.py --selftest
```

CI runs the build on every pull request. The post linter runs from `scripts/deploy.sh`, so run it yourself after editing a post.

## Making a change

- Keep the diff scoped to what you're fixing or adding. No drive-by refactors.
- Match the existing code style in the file you're touching.
- Open a PR with a short description of the why, not just the what.
- Merging does not publish. Only `scripts/deploy.sh` does.

## Reporting a bug

Open a GitHub issue with steps to reproduce. The smaller the repro, the faster it gets fixed.
