# Analytics and privacy

Last checked: 2026-12-22. This is a design we wrote on 2026-12-16 and had only begun to build. It is not legal advice. Privacy law differs by place; check the rules where you and your visitors live.

**The short version:** collect on your own sites, keep personal data apart, and put the privacy policy first.

## The two zones

- **Metrics zone:** counts, aggregates and anonymous events. No names, emails, IPs or money.
- **People zone:** people's contact details, what they told you, and how they behaved on your own site after they identified themselves. Its own file, permissions limited to one account, outside git, backups and cloud sync. One tool opens it, and the general query tool refuses it by path and by content.

Only counts flow from the people zone to the metrics zone.

## Collect it yourself

1. A small script on your own domain receives events. No third-party analytics, ad pixels or session replay.
2. A visitor gets a random anonymous id in a cookie you set. It links to a person only when they submit a form, buy or reply.
3. Drop precise location, keep country and region, reduce the browser string to a device type, and never store the raw IP.
4. If the browser sends the Global Privacy Control signal, or consent is missing where the law needs it, count the visit and store no id.

## Rules to settle before anything identifying goes live

- A privacy policy that lists what you collect, why, who sees it, how long you keep it, and how to ask for deletion. Diff the policy against your event list.
- Answer opt-out and deletion requests promptly (we planned 30 days).
- Email tracking and outreach follow CAN-SPAM, with click tracking disclosed.
- Retention: delete unidentified ids after 90 days, and raw identified events after about 13 months.
- Health data stays aggregate-only until there is a separate policy and explicit consent.
- Client sites get no collector without the client's written OK, and that data is theirs.
- Never sell, license or share profiles. Don't buy enrichment data or build dossiers on people from scraped data.

## Checks

- A test that the query tool refuses the people store, even a copy with its marker row removed.
- An hourly alarm for IPs, emails or phone numbers in metrics columns. The alarm names the column and row only.
- A request with the opt-out signal produces no visitor id.

## What changed

- 2026-12-22: first version.
