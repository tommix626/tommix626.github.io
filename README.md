# Xiheng Tom Wang — academic website

A personal academic site based on [al-folio v1.2](https://github.com/alshedivat/al-folio/releases/tag/v1.2), with expandable abstracts, citations, and direct paper links. The theme runtime is supplied by the gems pinned in `Gemfile.lock`.

## Regular updates

| What to change                                                | File                                                  |
| ------------------------------------------------------------- | ----------------------------------------------------- |
| Introduction, section order, contact, and Fun things          | `_includes/home-content.md`                           |
| Research directions and ongoing work                          | `_pages/research.md`                                  |
| CV page and downloadable PDF                                  | `_pages/cv.md`, `assets/pdf/Xiheng_Tom_Wang_CV.pdf`   |
| SOP page and downloadable PDF                                 | `_pages/sop.md`, `assets/pdf/Xiheng_Tom_Wang_SOP.pdf` |
| Paper metadata, authors, and selected status                  | `_bibliography/papers.bib`                            |
| Paper abstracts, links, and optional plain-language summaries | `_data/research.json`                                 |
| Intro topic cards, authors, and figures                       | `_data/interest_cards.json`                           |
| Publication figures                                           | `assets/img/paper_figures/`                           |
| Single previews, GIFs, or short videos                        | `assets/img/publication_preview/`                     |
| Site identity and settings                                    | `_config.yml`                                         |
| Compact homepage research identity                            | `_includes/research-identity.liquid`                  |
| Agent privacy guidance                                        | `_includes/agent-guidance.txt`                        |
| Agent text rendering and contact filtering                    | `_includes/agent-profile.liquid`                      |

To add a paper, give it a unique BibTeX key and add the matching entry in `_data/research.json`. Set `selected = {true}` in the bibliography to include it on the homepage. In the data, put the full abstract in an array of paragraphs under `abstract`. List resources in `links`, with the primary paper first. The paper title opens that first URL. External resources appear as buttons and local PDFs as direct text links. No separate project page is needed.

To add a plain-language explanation later, set `"lay_summary": "Your text here."` on that paper in `_data/research.json`. A separate disclosure will appear below Abstract. Leave the field out or empty to hide it.

The CV tab displays the PDF supplied by Tom for the website, unchanged, with open and download links and a fallback for browsers without embedded PDF support. To update it, replace `assets/pdf/Xiheng_Tom_Wang_CV.pdf` with the new PDF using the same filename. The page and all CV links will continue to work; there is no separate HTML CV to maintain.

The SOP tab at `/sop/` sits beside CV and uses the same PDF viewer, open/download controls, and browser fallback. It displays the three-page `SOP_for_web.pdf` explicitly supplied for the public website on November 25, 2026, unchanged at `assets/pdf/Xiheng_Tom_Wang_SOP.pdf`. Replace that file with a future approved web version to keep the page URL stable; other application drafts remain private.

Full school-specific web versions are available for Columbia, Cornell, Harvard, Johns Hopkins, MIT, NYU, Princeton, UC Irvine, UIUC, UT Austin, and Yale at `/sop/<school>/` (Johns Hopkins uses `jhu`; UC Irvine uses `uci`; UT Austin uses `ut-austin`). Every SOP page has a school dropdown that opens the selected statement immediately, plus direct links when JavaScript is disabled. Browser Back restores the dropdown to the statement on the current page. The catalogue is `_data/sops.json`; page metadata lives in `_pages/sop-<school>.md`, and unchanged full PDFs live in `assets/pdf/sop/<school>/`. All pages share `_includes/sop-viewer.liquid` and `_includes/sop-picker.liquid`.

To add a school, verify the full PDF against the school heading, faculty section, and destination link in its short submission version. Copy only the full PDF, add its page using an existing page as a template, and add its label, URL, and PDF path to the catalogue in alphabetical order (general statement first). Run the public-site check to verify every catalogue entry and reject unlisted school PDFs. The short portal submission versions are never included in the repository or deployment. The latest December 8, 2026 refresh uses the `*-SOP-Full_Web.pdf` exports in the Columbia, Cornell, Harvard, Johns Hopkins, Princeton, UT Austin, and Yale school folders. MIT/UIUC use their existing `*-web-SOP-full.pdf` files, and NYU uses its full PDF in the school reference folder. The December 9 addition for UC Irvine copies `reference/UC_Irvine-SOP-Full.pdf` from its school folder to the exact `/sop/uci/` destination linked in its shortened portal TXT. All eleven school PDFs were checked for a matching school header and a substantive “Why [school]” section; the general `/sop/` PDF remains the separately approved general statement. Publish the complete PDF, including the school-specific section, without rewriting or substituting the general statement.

For coverage audits, the user counts near-full two-page versions without a full-statement note/link (Stanford and CMU CSD/MLD/LTI) as “only full version exists”; these do not need separate web uploads. Brown’s full portal statement also needs no separate upload. This classification describes which statement version is used, not confirmation of an admissions-portal submission.

The homepage keeps the existing three selected entries under **Selected Projects and Publications**. **See all** opens the full list, including CrossWeave and the logical-insufficiency report. Public paper PDFs go in `assets/papers/`; the supplied report is preserved unchanged at `assets/papers/when-llms-know-they-dont.pdf`. The five-year research agenda has deliberately been left out. The opening biography is reserved for Tom's own edits. Visible research TODOs remain draft markers.

The archived notebook stays outside this repository and the generated site. Edit **Fun things** at the bottom of `_includes/home-content.md`. The linked game images in `assets/img/games/` are the 460 × 215 header images from the Steam listings for [Outer Wilds](https://store.steampowered.com/app/753640/), [Braid, Anniversary Edition](https://store.steampowered.com/app/499180/), [The Witness](https://store.steampowered.com/app/210970/), [Order of the Sinking Star](https://store.steampowered.com/app/499170/), and [Message From Aliens](https://store.steampowered.com/app/1858720/).

The homepage links to `/research/#questions-heading`. Edit the expandable questions at the end of the research page in `_data/research_questions.json`. Keep the original drafts and editing notes outside the repository.

The homepage body is shared through `_includes/home-content.md`; `_pages/about.md` supplies its page settings. The same content generates `/agents.txt` and `/llms.txt`, served as plain text with privacy guidance first. `/agents/` redirects to `/agents.txt`. Expandable notes and paper cards are included, public links are written out, and media become direct links. The agent edition removes the profile/contact link block, mail/telephone links, ordinary email addresses and North American phone numbers, LinkedIn/CV destinations, portrait markup, and embedded scripts/frames. No private application files are read to generate it.

These are filtered public reading copies, not an access-control system. The human-facing homepage and supplied CV still contain contact information. Any new kind of sensitive content needs an explicit filtering rule or should be left out of the public site. Keep the shared homepage include in Markdown format so formatting tools preserve HTML tags correctly. After changes, run `ruby -rbundler/setup bin/check-agent-text.rb PATH_TO_BUILD`; it checks both generated files and exercises contact/metadata redaction with synthetic examples. The deployment workflow runs it after building.

Design rule: make exploration take as little effort as possible. Provide useful context, figures, and direct source links on the page. Interactions must support keyboard and touch access. The portrait is `assets/img/xiheng-tom-wang.jpg`.

Research snapshots are off by default. Add `"show_snapshot": true` to a paper in `_data/research.json` to enable an inline disclosure. The optional `metrics` and `steps` fields feed `_includes/research-widget.liquid`.

The introduction's topic links open separate paper cards, rendered by `_includes/interest-cards.liquid`. Update authors, figures, and captions in `_data/interest_cards.json`. The cards and publication list share abstracts, links, and author notes in `_data/research.json`. Keep author names and order aligned with `_bibliography/papers.bib`; `self: true` bolds Tom's name in cards, while `scholar.first_name` in `_config.yml` records his name variants for the publication list. Set `equal_contribution: true` and `equal_contribution_count` in the research data to mark the first N authors with asterisks in both places, explained directly below the author line. The count defaults to three. Use `author_order_note` for other ordering conventions; CrossWeave retains its published order with an alphabetical student-author note. The links fall back to the corresponding publication entry without JavaScript. Cards support keyboard activation, Escape, backdrop dismissal, and full-size figure links.

Card figures in `assets/img/paper_figures/` come from Tom’s coauthored projects. The PipeT chart (`pipet-tradeoff.svg`) redraws Figure 2a using the measurements in Table 12. The stars show the selected PipeT configurations. The dashed line joins the lowest-loss standard Transformer at each parameter budget. The other cards use Marformer’s architecture from Figure 2a of arXiv:2610.12379v1 and SpeedRunner’s cost–performance plot from Figure 1 of arXiv:2608.11338v1. Each card links its figure and abstract sources. Abstract wording is preserved with paragraph breaks and plain-text mathematical notation for readability. The introductory interests were informed by Tom’s SOP. The private PDF is outside the repository.

Publication entries use the `figures` array in `_data/research.json`. Give each view a short `label`, a `file` in `assets/img/paper_figures/`, descriptive `alt` text, and a `caption` that includes the paper’s figure number. The first view appears by default and the second on hover or keyboard focus. Selecting a label opens that figure directly. Both views are available in the enlarged viewer.

PipeT opens on the Figure 2a tradeoff, previews the Figure 1 timeline on hover, and keeps Figure 10 under **Schedules**. The other entries pair Marformer Figures 1 and 2, SpeedRunner Figures 1 and 2, CrossWeave Figures 1a and 1b, and Figures 2 and 1 from the logical insufficiency report.

For a single preview, omit `figures`, set the BibTeX `preview` field to a filename in `assets/img/publication_preview/`, and add `image_alt` in the research data. SVG, PNG, JPEG, and GIF render as images. MP4 and WebM render with video controls. Prefer a short controlled video when motion is sustained.

## Local preview

Use Ruby 3.3+ and Node.js 20+; this draft was validated with Ruby 4.0.10. Install dependencies once:

```sh
bundle install
npm ci
```

Create an untracked `_config.local.yml` with:

```yaml
url: http://localhost:4000
baseurl: ""
```

Then run:

```sh
bundle exec jekyll serve --config _config.yml,_config.local.yml --host 127.0.0.1 --port 4000
```

Open `http://localhost:4000/`. Content changes rebuild automatically; refresh the page. Restart the server after changing `_config.yml`.

## Checks and theme updates

```sh
npm run format:check
bundle exec jekyll build
ruby -rbundler/setup bin/check-agent-text.rb _site
ruby bin/check-public-site.rb _site
bundle exec al-folio upgrade audit
bundle exec al-folio upgrade overrides audit --fail-on-stale
```

After theme dependency updates, review the two intentional overrides:

- `_layouts/default.liquid` adds site CSS, JavaScript, and a skip link.
- `_layouts/bib.liquid` supplies the paper list, abstracts, and citations.

Use `bundle exec al-folio upgrade overrides diff PATH` to compare each with the installed theme. Acknowledge only after reviewing with `bundle exec al-folio upgrade overrides accept PATH`. The remaining custom layouts and includes are site-owned. Theme boundary documentation is preserved in `docs/`.

## GitHub Pages

The production URL is `https://tommix626.github.io` with an empty `baseurl`. The workflow builds pull requests and deploys changes pushed or merged into `main`. The repository's **Settings → Pages → Build and deployment → Source** must be **GitHub Actions**.

Tom authorized the initial public test deployment on November 28, 2026, and the additional verified school-specific full SOPs on December 8, 2026. The portrait, downloadable CV, general web SOP, and MIT/UIUC full web SOPs were supplied for the website. PDFs are included exactly as supplied; portal submission PDFs, other SOP drafts, transcripts, and notebook material are not part of this site.
