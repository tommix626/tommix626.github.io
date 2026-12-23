# Xiheng Tom Wang academic website

This is a personal site built from al-folio v1.2, not the upstream starter. Site-specific layouts, includes, and CSS are permitted. Keep normal content edits in `_pages`, `_data`, and `_bibliography`. Track any overridden gem-owned files with `bundle exec al-folio upgrade overrides audit`.

The user's designated working repository is `/Users/xhwang/Desktop/JHU/Personal Website/tommix626.github.io`. Continue website edits here; the original working copy was moved from the PhD Application workspace.

Design principle: minimize the effort visitors need to explore. Put useful context, visual previews, and playable media directly on the page; link to the specific resource or performance rather than making people search an external homepage. Keep keyboard and touch access as convenient as hover. Do not autoplay media before a visitor asks to play it.

Keep the archived notebook outside this repository, generated pages, search data, and the agent edition. The user separately requested a public “Fun things” section at the bottom of the homepage with a few lines about The Egg and puzzle games. Keep those references visible inline. Keep research identity compact and above Selected Projects and Publications. The homepage links to the expandable questions at the end of `/research/#questions-heading`. Keep the original drafts and editing notes outside this repository.

Publication entries use inline Abstract and Cite disclosures with direct links to the papers and external project sites. Do not generate separate project overview pages. Plain-language summaries are optional and appear only when a paper has a nonempty `lay_summary`.

The homepage body lives in `_includes/home-content.md` and also generates `/agents.txt` and `/llms.txt`. Keep those endpoints as plain text with the privacy guidance first. Preserve contact redaction in `_includes/agent-profile.liquid`; run `ruby -rbundler/setup bin/check-agent-text.rb PATH_TO_BUILD` after changing shared content or the filter. The agent edition is not an access-control mechanism for other public pages or the user-supplied CV.

The user explicitly approved `SOP_for_web.pdf` for the public website on November 25, 2026. Preserve that supplied version unchanged at `assets/pdf/Xiheng_Tom_Wang_SOP.pdf`, displayed at `/sop/` beside the CV. Other SOP drafts, transcripts, phone numbers, student identifiers, and private application materials must not be published. Distinguish published papers, preprints, manuscripts, and ongoing work. Do not invent links, results, or publication acceptances.

On November 28, 2026, the user also authorized the full school-specific web SOPs at `/sop/mit/` and `/sop/uiuc/`, and deployment of the current site to `tommix626.github.io`. Copy only the explicitly supplied `*-web-SOP-full.pdf` versions unchanged. The corresponding `*-portal-SOP-1k.pdf` files are submission documents and must not enter this repository or deployment. Run `ruby bin/check-public-site.rb PATH_TO_BUILD` before deployment in addition to the checks below.

On December 8, 2026, the user authorized publishing additional full school SOPs when a short submission version links to them. The verified additions are Cornell, Harvard, Johns Hopkins, NYU, Princeton, and Yale. Check the full PDF’s school heading and faculty section against the short version and publish at its exact linked path; never substitute a short PDF. `_data/sops.json` is the catalogue used by every SOP page’s dropdown and the public-site checks. Keep the general statement first and school names alphabetized. Future additions need the same verification.

The December 8 re-export refresh also includes Columbia and UT Austin at `/sop/columbia/` and `/sop/ut-austin/`. Prefer the newest full web PDF in its school folder; the seven refreshed files are named `*-SOP-Full_Web.pdf`. Every school-specific full PDF must include its matching “Why [school]” section and faculty discussion, not just a school header or the general research statement. Preserve the full supplied file unchanged.

On December 9, 2026, the user clarified that near-full two-page portal versions without a full-statement note/link (Stanford and CMU CSD/MLD/LTI) need no separate web upload and count as “only full version exists” in status audits. Brown’s current full portal statement likewise needs no web upload. UC Irvine’s shortened portal TXT explicitly links to `/sop/uci/`; its verified `reference/UC_Irvine-SOP-Full.pdf` is authorized for that page and is preserved unchanged at `assets/pdf/sop/uci/UCI-web-SOP-full.pdf`.

The later December 9 refresh adds UCLA at `/sop/ucla/`, exactly as linked in its short portal TXT. Publish `12-15-UCLA/UCLA-SOP-Full_Web.pdf` unchanged; its three-page full statement includes the matching UCLA faculty section. USC and Georgia Tech now have full portal statements and need no separate web upload. All 27 schools in the user's checklist now have statements accounted for: 12 full versions on the website and 15 full or near-full versions intended for direct portal use.

Validate with a Jekyll build, al-folio upgrade audits, formatting checks, and browser checks of affected pages. The production base URL is blank because this is a GitHub user site.
