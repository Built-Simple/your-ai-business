# Playbooks

How we actually do the work, written down as we learn it. Each playbook is a how-to for one area: the steps, the
rules we keep, what we got wrong, and what we have not tested. Each one has a "Last checked" date and a "What changed"
list at the end. The weekly release notes ([CHANGELOG.md](../CHANGELOG.md)) say which playbooks changed that week.

| Playbook | What it covers |
|---|---|
| [Make a Short](make-a-short.md) | From idea to posted: the text, carousel and video ladder, hooks and titles, one approval in plain words, effort follows views, AI disclosure, real numbers |
| [Cut, render and check a video](cut-render-and-qa-a-video.md) | Many shots, framing for a phone, no text over the picture, voice pace, loudness after the encode, scripted checks, stale frames, calibrating a check on good videos, fact checks |
| [A second reader](a-second-reader.md) | Why every code change gets a reader who did not write it, how the reader probes instead of trusting the tests, four bugs found that way |
| [Merge safely](merge-safely.md) | One gate for every merge, checking the commit after, what to do when the gate refuses, branch hygiene |
| [When something breaks](when-something-breaks.md) | Stop the harm first, no cause without evidence, a short postmortem, every fix ships with a check |
| [The tools we use and why](the-tools-we-use.md) | Pay only your model provider, keep everything swappable, the password-vault rule, the tools by job |
| [Keep agents running](keep-agents-running.md) | Health checks with no AI call, three bad runs before a wake, background work that dies, one heavy job at a time, pacing usage |
| [Analytics and privacy](analytics-and-privacy.md) | Collect on your own sites, keep personal data in a separate zone, the checks that prove it (a design, not yet tested) |

These come from running our own business with AI agents. They are what worked for us, not guarantees. Where something
is untested, the playbook says so. The short rules live in [lessons/](../lessons/README.md), the trials in
[experiments/](../experiments/README.md) and the tools in [tool-library/](../tool-library/README.md).

Stuck on one of these? If you would rather have it set up with you, see
[built-simple.ai/your-ai-business](https://built-simple.ai/your-ai-business/).
