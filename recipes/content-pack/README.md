Format: build recipe v1

# One idea, fully packed: hooks, title, 30-second script, shot list, carousel outline

**For:** anyone who wants to post one good short video and has no time to plan it | **Time:** 5 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

One file, `content/pack-<date>.md`, with everything for a single post idea: three hooks, a title, a 30-second script, a shot list framed for a phone held upright, a five-slide carousel outline and the AI-disclosure line. Nothing is filmed, rendered or posted. It's the piece you hand to a camera, or to the next recipe.

This is not the same as [thirty days of post ideas](../thirty-days-of-post-ideas/README.md). That recipe gives you many small ideas. This one takes one idea and packs it all the way.

## How it's designed

- **One idea, not thirty.** A full pack takes real attention to check. Packing one idea well beats a thin pack for ten.
- **It starts from the owner's own words.** If they want to try first, it uses the example brief at `examples/first-wins/content/brief.md` (an invented bike repair shop). The agent never invents facts about a real business.
- **The script is cut to fit the clock, not sped up.** Our working number, seen 2026-11-21: our automatic check flags speech faster than 175 words per minute. At that pace 30 seconds holds about 87 words. We aim for 70 to 80 so there is room for pauses. This number came from one text-to-speech voice. Another voice can run slower, so re-measure if you change voices. When a script is too long, cut filler words. Don't raise the speed.
- **Spoken text stays plain.** Write numbers and odd words the way you'd say them ("early eighties", not "1980s"). Accents and hyphens can trip speech and transcript checks. Put the fancy version on screen only.
- **The shot list is for a phone held upright.** Keep text and the subject inside the safe zone, roughly x 60 to 940 and y 150 to 1440 on a 1080 by 1920 frame (our working number for Shorts as of late 2026; check the app). See [lesson 21](../../lessons/21-video-render-checks-safe-zone-rgb-edges-stale-frames.md). Put the subject in frame from the first frame. A dark subject on a dark backdrop reads poorly, so say what the backdrop is. A long object reads small across a tall frame, so shoot it on the diagonal.
- **The AI line goes in the description, not the title.** In our experience, titles starting with "AI" scored lower, and a shouted label hurt the content. Say AI helped, in the description, and use the platform's AI flag if a voice or picture is AI-made. Never imply a person made what an agent made.
- **Rejected:** a second hook style per hook (too many choices), and a title with a placeholder number in it.

## Build it

1. Read the owner's brief, or ask two questions: what is the one thing a customer should do or know after watching, and what is the thing in your shop you can point a camera at? If they want to try first, read `examples/first-wins/content/brief.md` and say so in the file.
2. Create `content/pack-<date>.md` with these headings: Hooks, Title, Script, Shot list, Carousel outline, Disclosure.
3. **Hooks:** write three, each one sentence that names the subject and why to care, in the first two seconds. Make them different kinds: a question, a surprising fact, a plain promise.
4. **Title:** one, plain, under 60 characters. Compare it with the owner's last titles, if any. No "AI" prefix, no placeholder number.
5. **Script:** about 75 words, spoken, in the owner's voice, using the hook the owner likes best. Count the words and write the count and the estimated seconds under it ("76 words, about 26 s at 175 wpm"). End on a plain content word.
6. **Shot list:** four to six shots as a table: shot number, what the camera sees, seconds, where the subject sits, and where any text sits. All text goes inside the safe zone. Seconds must add up to 30 or less.
7. **Carousel outline:** five slides: a cover that matches the hook, three steps or facts, and a last slide with what to do next. One short line per slide, under 15 words. Don't design anything. Slide 1 and slide 5 must not repeat each other.
8. **Disclosure:** write one line for the description, such as "Made with help from AI agents, guided by a person." Add: turn on the platform's AI flag if a voice or image is AI-made.
9. Show the person the pack and ask for send, revise or drop. Nothing is filmed or posted. Save it and commit locally: "docs: content pack".
10. End by pointing to the playbook [Make a Short](../../playbooks/make-a-short.md) for filming and posting, and to the [carousel maker recipe](../carousel-maker/README.md) for turning the outline into slides.

Demo, made-up data (a bike repair shop). Hook: "That click isn't your chain." Title: "Fix a clicking bike in 30 seconds". Script opener: "Your bike makes that clicking sound, and you think it's the chain. Most of the time, it isn't."

## Check it works

- The file has all six headings and exactly three hooks.
- The script's word count is 87 or fewer, and the stated seconds match the count. Test the check: paste in a 120-word script. The check must fail it.
- Every shot's text position is inside the safe zone, and the shot seconds add up to 30 or less. Plant one caption at y 1700 and confirm the check flags it.
- The title has no "AI" and no "#". The disclosure line is in the description section, never in the title or script.
- The carousel has exactly five slides. No sentence in the script is a fact the brief doesn't support.
- A wrong build looks like: a 40-second script, three hooks that are one hook reworded, a shot list with text at the bottom edge, or an invented price.

## Agent work vs human work

Human steps: 3

| Human work | Agent work |
|---|---|
| Give the idea, or say "use the example" | Read the brief, write all six parts |
| Pick the hook they like and read the script aloud once | Count words, check the clock and the safe zone |
| Say send, revise or drop | Save the file, commit after a yes |

## If it goes wrong

- **The script runs long when voiced.** Seen 2026-11-21: a voice change made 60-second scripts run over, because the scripts weren't re-timed. Measure the real audio after a voice change and cut words.
- **Text sits where the app's buttons are.** Text at the top, bottom or right edge gets covered on a phone. Keep it inside the safe zone. See [lesson 21](../../lessons/21-video-render-checks-safe-zone-rgb-edges-stale-frames.md).
- **The closing line gets garbled by a transcript check.** Ending on a long phrase or an odd word did this once. End on a plain content word.
- **A dark subject disappears.** Matte dark objects read mid-grey under strong light. Look at one still frame before you shoot or render a full take.
- **The pack sounds like an ad.** Ask the owner to say the script aloud. Rewrite whatever they'd never say at the counter.
- **Facts creep in.** Strike any number or claim the owner didn't give you.

## What changed

- 2026-12-21: first version.
