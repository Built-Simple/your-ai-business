# wrangler

- **Verdict: KEEP**
- **Kind:** cli-agents
- **Date we tried it:** 2026-11-26
- **Home page:** not recorded in our files; search the project's name.
- **Licence:** MIT/Apache-2.0.

## What it does

Cloudflare Pages and Workers deploys from the command line.

## What we learned

- Version 4.168.0 (run through npx) confirmed 2026-11-26. Give it its token through a secret runner so it never appears in a command line.
- **Routes need a trailing `*` if the URL can carry a query string (confirmed 2026-12-09).** As we saw it (check Cloudflare's route docs), a Worker route pattern without a trailing `*` didn't match a URL that has a query string. Our login-callback path answered correctly with no query string, but the same path with a query string returned a 522 "no route" error that looked like an outage. Other paths under the same wildcard still reached the Worker. Give any route that can receive a query string (login callbacks, webhooks with parameters) a trailing `*`, and test it with a real query string, not only the bare path.

## Sample output

sample: none on file

If you try it, tell us what you made: open an issue.
