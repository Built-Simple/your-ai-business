# Agent work vs human work (template)

Put one section like this near the top of every workflow doc. It shows at a glance what the owner must do and what runs without them.

## How to fill it in

1. **Count the human steps and say the number first.** One line above the table: `Human steps: N (of which sign-ins: N).` If a change cut steps, give both: `Human steps: 5, down from 14.`
2. **A human step is anything only a person can do:** create an account, pay, sign in, type a password or code, click Allow on a system prompt, say yes to spending or sending, plug something in, open a terminal and paste. One act is one step. Waiting is not a step.
3. **Everything else is agent work.** Mark each line **S** if a plain script does it (the same every time) or **C** if the model does it (it can vary). If a step is C today but could be S, say so in a note. That is the next thing to make firmer.
4. **Accounts you make once** go in their own list above the table, outside the count. They happen once per person, not once per run.
5. **Write in the order things happen,** in two columns. Put a dash where only one side works. Write the human column in plain words a non-coder can follow.
6. **Date it and say what was tested.** Mark `[unchecked]` on anything you haven't seen run for real, and say where it ran (a test folder or a real machine).
7. **One table per variant** when the human steps differ, such as a laptop and a server.

## Skeleton

Copy this section and fill it in:

## Agent work vs human work

Human steps: N (of which sign-ins: N). Accounts, once: <list>. Tested: <where, date>.

Key: S = script, C = model.

| # | Human work | Agent work |
|---|---|---|
| H1 | <what the person does> | - |
| | - | S: <what the script does> |
| | - | C: <what the model does> |
| H2 | <next human act> | S: <what runs right after> |

## Don't shorten these

Steps that spend money, send something in the owner's name or can't be undone stay human steps, even when an agent could press the button.
