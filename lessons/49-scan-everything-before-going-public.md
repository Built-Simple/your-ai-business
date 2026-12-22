# 49. Scan every ref, identity and log before a repo goes public

**The lesson:** Going public publishes far more than the main branch. Scan every branch, commit author, trailer, pull request, comment and build log first.

**Why:** In late 2026 a project was made public after only its main branch was checked. Within the hour the owner saw that commit authors and trailers carried the real name of an internal machine. The team had known about the name and called it a footnote. Pull request refs can't be rewritten, so the only fix was to retire that repo and publish a fresh one with a single clean commit.

**How to apply:** Before the switch, list what a visitor can see: all branches and tags, author and committer names and emails, commit trailers, pull request titles and text, comments, and workflow logs. Search all of it for machine names, addresses, internal paths and keys. Plant a control string somewhere in each place and confirm your scan finds it; a scan that can't hit a known target proves nothing. If anything is dirty, publish a new repo with one commit under a business identity, keep the old one private, and remove the old remote from every local clone so one push can't bring the history back. Your agent can run this scan, but the owner approves the switch.

**Example:** Scan result: "control string found in 4 of 4 places; 0 machine names in 212 commits, 9 pull requests, 31 logs." Only then flip the repo to public.

**See also:** [39. A pattern scan is a help, not the gate](39-scan-is-a-help-not-the-gate.md).
