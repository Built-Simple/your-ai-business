Format: build recipe v1

# A carousel maker that turns a short outline into branded slides

**For:** anyone who posts on Instagram or LinkedIn and wants slides without a design tool | **Time:** 30-45 min | **Cost:** $0 | **Needs:** no account; one browser install (asked first), or none on the no-browser route | **Safety:** 1 | **Status:** preview

## What you get

A small `carousel/` folder in your repo. You write an outline (a few lines per slide), your agent runs one step, and
you get 1080x1350 PNG slides in your colors and fonts. It only writes files. Nothing is emailed, scheduled or posted.
It's good for turning a text post that did well into a carousel (see [Make a Short](../../playbooks/make-a-short.md)
for when a post has earned one).

## How it's designed

- **The outline is the only thing you edit.** One file lists the slides: a small label, a headline, and either body
  text, bullets, or one big number with a caption. Brand name, colors, fonts and the closing line live in a separate
  settings file, so a new brand is a new settings file, not new code.
- **Slides are web pages, photographed.** Each slide is a fixed-size page, and a headless browser (a browser with no
  window) takes a picture of it. We chose this over drawing pictures by hand in code because layout, line breaks and
  fonts come for free. The cost is a browser install; the no-browser route below avoids it.
- **Open fonts only.** Use fonts with an open license (the SIL Open Font License covers most of Google Fonts), and
  keep the license text in the repo next to the font files. Embed the fonts in the page. Never rely on whatever the
  machine has.
- **Overflow is the trap.** Fixed-size slides with hidden overflow look tidy, and that is the trap: long text is
  cut off with no error. The build must measure, not trust.
- **Deliberately not included:** emailing the slides, scheduling, posting, or uploading images to a free hosting
  site. Our first version did all three, and they caused most of our trouble (a send that failed quietly, a post
  that needed a machine that was off). Posting is a separate step with a person's approval. Also not included: any
  claim-heavy series. Every number on a slide needs a source you agree with.
- **We rejected** a template file that the scripts never read (edits did nothing), and per-carousel copies of the
  layout. One layout, many outlines.

## Build it

1. Ask the person for: brand name, one accent color, a dark or light background, two open fonts (one for headlines,
   one for text), and a closing line like "Follow for more". Save them in `carousel/brand.json`.
2. Create `carousel/outlines/example.json` with a list of slides. Each slide may have: `tag`, `headline`, `body`,
   `bullets`, `stat`, `stat_label`. Allow one word in a headline to be marked for the accent color.
3. Write a layout page for one slide, 1080 by 1350 pixels, with hidden overflow, the fonts embedded, a slide counter
   ("2 / 6"), the brand name bottom-left and the closing line on the last slide only. Keep it one file.
4. Write the check first, then the renderer. The check reads an outline and fails when: a slide has no text, a
   headline is over about 90 characters, a body over about 220, more than 5 bullets, or a font file is missing.
5. Write the renderer: for each slide, open the layout in a headless browser at 2x scale, wait until fonts finish
   loading, then measure whether the text box is taller than the slide. If it is, shrink the headline in steps. If it
   still doesn't fit, stop and name the slide. Then save `slide-01.png`, `slide-02.png` and so on into
   `carousel/output/<outline-name>/`.
6. Add a font check: ask the page which font it actually used and fail if it isn't your chosen one.
7. **Ask before installing.** Show the person the exact install command for the browser tool (for example
   `npm install puppeteer`) and wait for a yes. On macOS the browser lives somewhere else than on Linux, so let the
   path be a setting, and test for it rather than guessing.
8. Add `carousel/output/` to `.gitignore`. Slides are rebuilt from the outline, so keep the outline, not the pictures.
9. Demo on made-up data: an outline "3 questions to ask before hiring a bookkeeper" with 5 slides (a hook, two
   bullet slides, one big number marked "example only", and a closing slide). Run the check, then the renderer.
   Show the person the first and last slide.

### No-browser route (no install of a browser)

Pick one:

- **Image library.** Write the slides with a Python image library (Pillow) from the same outline. You place the
  text yourself, so write a word-wrap that measures each word, and a "shrink until it fits" loop. The same text with
  the same library and fonts should give the same bytes (untested by us), which would help if you keep an approval record. Pillow is one small
  install, asked first like any other.
- **Zero install.** Your agent writes only the slide text (the outline), and a design tool or the phone app lays it
  out: paste each slide into a design-tool template and export images. The owner does that part by
  hand, about 5 minutes for 6 slides. Untested by us for brand consistency; set a saved template once and reuse it.

## Check it works

- The demo gives 5 PNG files at 1080x1350, the counter reads "1 / 5" to "5 / 5", the closing line appears only on
  the last one, and the headline font is your chosen one.
- A wrong build: text running off the edge or cut mid-word, a plain default font that looks nothing like your brand,
  or a closing line on every slide.
- **Plant a failure.** Make a copy of the outline with a 400-character headline. The check must refuse it and name
  the slide. Make another copy of the settings pointing at a font that doesn't exist. The font check must fail. If
  either passes, the gate doesn't work; fix it before relying on it (see
  [Every fix ships with a check](../../lessons/24-every-fix-ships-with-a-check.md)).
- Look at the slides yourself before they go anywhere. A passing check is not a look (see
  [No fine without a fresh look](../../lessons/01-no-fine-without-a-fresh-look.md)).

## Agent work vs human work

Human steps: 3

| Human work | Agent work |
|---|---|
| Say the topic and approve the outline | Draft the outline, run the check and the renderer |
| Say yes to the browser install, once | Install it only after that yes |
| Look at the slides and say send, revise or no | Fix overflow, rebuild; never post |

## If it goes wrong

- **Text cut off with no error.** What happened: hidden overflow clipped a long headline. Fix: measure before saving
  and fail on a slide that doesn't fit; keep the length limits in the check.
- **The fonts silently turned into a default.** What happened: the font file wasn't found and the browser used
  whatever was there; the slides still rendered. Fix: wait for fonts to load, then read back the font in use and fail
  if it's wrong.
- **Edits to a template changed nothing.** What happened: we kept a template file, but each script had its own
  inline copy. Fix: one layout, and a test that renders it and finds your edit.
- **Slides didn't exist on a fresh copy.** What happened: pictures were ignored by git, so a new checkout had none.
  Fix: rebuild from the outline as the first step of anything that needs slides.
- **Browser won't start.** What happened: the browser path was a Linux path on another system. Fix: make the path
  a setting and print a clear message that names it.
- **A claim that wasn't safe to post.** Two of our slide sets held claims we weren't sure of, and were held back.
  Fix: a source line in the outline for every number, and a person's yes before posting. Never post a number you
  haven't checked at its source (see [Drafts first for anything public](../../lessons/12-drafts-first-for-anything-public.md)).

## What changed

- 2026-12-21: first version.
