# journal roadmap

## WebMCP + REST API rollout -- assessed and closed 2026-08-27

Not doing this here. Jekyll blog. The only interactivity is a dark-mode toggle. An agent reads a post by reading the page.

A tool on a page like this would be `get_page_content`, which spends an
agent's context restating text it can already read. That is noise, not
coverage, and it makes the honest tools in the other repos harder to find.

Shipped instead in: epiphany, healstack, roost, curvely, wiretext, litigate,
cadence, sparkjar, lexly, talli, quotable, wordroot, newsline, nyc, notes,
bookrank, homeward.

## Archive navigation and discovery

Done 2026-11-01: /projects/ lists every project and theme with the posts that name it (old names count), and the footer has had an rss link all along.

## Ingested 2026-11-16
- [ ] (Note "Journal") Needs a /mobbin pass and some theming, not just black and white. The style right now sucks.

## Proposed 2026-12-15, waiting on Joshua
- [ ] Proposed, not agreed: tidy the journal. Split December out of Autumn into a Winter post and write by theme with fewer dates. Drop the Book, Year and Projects pages with redirects. Delete unused header and share images. Possibly delete kmp/.
- [x] From the same proposal: the home page shows the latest post in full above the post list.
- [x] From the same proposal: deploys stop committing regenerated graphs (501 of 1,142 commits). Only a new post's graph files are committed.
- [x] From the same proposal: the service worker respects the version query, the reading time skips SVG code, roadmap.md, docs and kmp stay off the site, and docs/ARCHITECTURE.md and CONTRIBUTING.md match the repo.
