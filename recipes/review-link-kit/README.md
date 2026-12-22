Format: build recipe v1

# A review-link kit: your Google review link, a printable QR card and polite request texts

**For:** any small business that wants more honest Google reviews | **Time:** 20 min | **Cost:** $0 | **Needs:** no account (the owner pastes in their own review link) | **Safety:** 1 | **Status:** preview

## What you get

A folder, `customers/review-kit/`, with three things: the owner's direct Google review link, a one-page printable file with two cut-out cards (business name, one line, a QR code that opens the link), and two ready-to-send request messages, one text and one email. Nothing is sent. The owner copies a message and sends it by hand. This is not legal advice.

## How it's designed

- **The link comes from the owner.** The direct link opens Google's review form for one business listing. The owner's own Google Business Profile shows it (look for the option to ask for reviews or share a review form). Seen 2026-12-21: the address has a "place ID" in it, and that format can change, so the owner opens the link on a phone before anything is printed.
- **The messages go to every customer.** Google's review policy, as we read it on 2026-12-21, bars asking only the customers you expect to be happy, and bars offering anything in return for a review (money, discounts, free goods or services). The page showed no last-updated date, so read the current page yourself before you rely on this. In the US the FTC also has a 2024 rule on consumer reviews; read it too if it applies to you. So the texts never ask "if you were happy," never ask for stars, and never offer anything in return. Rejected: "send only to your best customers" (that is the gating Google bans), and "a coupon for a review" (an incentive).
- **Same words for everyone.** One neutral text, one neutral email. We kept them short (about 20 words for the text) so they read as a plain ask, not a pitch.
- **The QR code is made on the owner's own computer.** An agent can use a small open-source QR library, or write the code itself. Keep the library's licence file beside it if you use one. We rejected online QR sites: your agent would be sending your link, and your business name, to a stranger's service, and the site can change or vanish.
- **Only the business name and the link are used.** No customer names, no review text, no rating data. The agent never sends anything; sending is the owner's job.
- **What it does not do.** It does not pick who to ask, does not schedule messages, does not read the owner's reviews, and does not reply to any.

## Build it

1. Ask the owner for two things: the business name exactly as Google shows it, and their Google review link, pasted in. If they don't have it, tell them where to look (their Business Profile, then the share-a-review-form option) and wait. Do not guess a link.
2. Check the link looks right: it starts with `https://` and a Google address, has no spaces, and points at a Google review form. Google hands out two shapes: a long one (`https://search.google.com/local/writereview?placeid=<ID>`) and a short share link. Accept either. Refuse a link with spaces or a non-Google address and say why; for anything else unusual, warn and ask the owner to open it on a phone first.
3. Create `customers/review-kit/wording.md`. Put the fixed wording there, with `{name}` and `{link}` slots, and a note at the top: "Same message for every customer. No filtering by mood, no stars, no gifts."
4. In it write the text (under 45 words once filled in): "Hi from {name}. We ask every customer for a Google review. Here is the link: {link} Thank you!" Write the email the same way: a short subject, a thanks line, "we ask every customer to share their experience, whatever it was," the link, and a sign-off. Keep the email under 90 words.
5. Make the QR code from the link, as SVG, at error-correction level M, with a blank border of at least four squares. Put it in a single printable page, `card.html`, with two cards on one US Letter sheet. Each card has the business name large, the line "Scan to leave us a Google review," and the code. Dashed cut lines. Black on white, nothing behind the code.
6. Write the filled-in messages to `messages.md`, ready to copy.
7. Write the checks (next section) and run them. Fix before you show anything.
8. Show the owner the folder. Tell them: print one card, scan it with a phone, and confirm the review form opens for their business. Sending the messages is their job. This build asks them nothing else and sends nothing.

Demo, on made-up data: name "Sample Plumbing Co.", link built from the made-up ID `ChIJ_demo_0000000000000`. Expect a page with two cards and two messages that both mention "every customer."

## Check it works

The owner sees: two cards on one page, a phone camera that opens the review form from the printed card, and messages with their name and link filled in. Write these checks as a small script and run them:

- **QR round trip.** Decode the code back (a phone, or a short decoder you write) and confirm the text equals the link exactly. Planted failure: flip one square in the code and confirm the decode now fails. A check that never fails proves nothing.
- **Wording.** The text is under 45 words and the email under 90. Both contain "every customer." Neither contains: free, discount, gift, stars, "positive review," "in exchange." Planted failure: add the word "discount" to a copy and confirm the check stops.
- **Slots.** No `{name}` or `{link}` left over in any output.
- **Link shape.** A link with a space, a script tag or a non-Google address is refused. Both Google shapes pass.

A wrong build: a card that prints but scans to a different page, a message that says "if you enjoyed your visit," or a code with no blank border that some phones can't read.

## If it goes wrong

- **The link opens the wrong business or a search page.** The ID was copied from the wrong listing. Re-copy it from the owner's own Business Profile and scan the printed card before handing out more.
- **Phones can't scan the printed card.** Common causes: too small, or a gray tint behind the code. Print the code about 2 inches wide or more, black on white, with its border.
- **Someone wants to ask only the happy customers, or add a coupon.** Say no and point at the policy lines above. Google can remove reviews it judges were posted for an incentive.
- **Google's wording moved.** Policy pages change. Re-read the current page before each new use and update the date in your notes.
- **The agent wants to send the messages.** It must not. Lesson: [a refused permission goes to the owner](../../lessons/11-a-refused-permission-goes-to-the-owner.md) and [drafts first for anything public](../../lessons/12-drafts-first-for-anything-public.md).

## What changed

- 2026-12-21: first version.
