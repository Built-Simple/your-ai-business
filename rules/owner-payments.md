# Owner payments and two-factor steps: a vault item plus exact phone taps

**The line for your CLAUDE.md:** "When a payment, a two-factor code or a CAPTCHA on a business account needs <OWNER>'s hands, never ask them to remember or invent a password and never pose as them. Put the account's login in the password manager's intake place without printing it, then send <OWNER> one message with: the direct link, the username (it isn't secret), the name of the vault item, and the exact taps to do on their own phone. Prepare the cart or the form; <OWNER> taps buy, signs, or enters the code. No paid plan is started without <OWNER>'s yes. Use a shared screen session only when the logged-in state can't be handed over, and treat that as the last resort."

**Why:** We tried sending the owner into a remote screen to finish a checkout. It was slow and frustrating. The owner's phone already had a browser and the vault app, which is faster and more reliable. A step that is "go here, open this item, tap these three buttons" gets done the same day. A step that is "log in to the machine and find the page" doesn't.

**What it looks like:** Good: "Payment for the mail plan: open <link>, sign in as <business username>, the password is in the vault under 'Business mail admin'. Tap Upgrade, choose Monthly, confirm. Nothing is charged until you tap." Bad: pasting the password in chat, or asking the owner to set a new password they'll forget.

Cap what any key can spend, and keep the list of waiting asks where the owner will see it (`owner-list.md`).

See lesson 04, `../lessons/04-the-agent-never-holds-secret-values.md`, and `no-remembered-passwords.md`.
