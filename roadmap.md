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
- [ ] Proposed, not agreed: tidy the journal. Split December out of Autumn into a Winter post, write by theme with fewer dates, and put the latest post on the home page. Drop the Book, Year and Projects pages with redirects. Replace the service worker, which ignores the version query and can leave returning visitors on old CSS. Fix the reading time, which counts SVG code (Autumn shows 12 minutes, about 6 really). Stop publishing roadmap.md, docs and kmp build files to the site. Delete unused header and share images. Stop committing regenerated graphs (501 of 1,142 commits). Delete or fix docs/ARCHITECTURE.md and CONTRIBUTING.md, which are wrong. Possibly delete kmp/.
