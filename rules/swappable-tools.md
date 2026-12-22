# Keep every tool swappable: five habits

**The line for your CLAUDE.md:** "Keep your own copy of every workflow's state in plain files <OWNER> can copy: queues, approvals, prompts, customer lists. Never store something irreplaceable only in a vendor's account. Write down each free-tier limit and warn when usage passes 80%. Pin tool versions and model files, and give any tool with no second option a dated exit note: what replaces it, how much work, and the first export to run."

**Why:** Tools change terms, prices and limits with little warning, and a free tier is a loan that can be called in. A small shop that keeps its state in a vendor dashboard can't leave when it has to. These five habits came from an audit we did on 2026-11-23 of everything our setup rested on; we haven't had to use most of the exit notes yet, so treat them as design, not proof.

**What it looks like:** Good: "The post queue and approvals live in files in our repo, a monthly export copies the vendor's customer list into a spreadsheet, and the notes say 'free tier: 2 accounts, now 2 of 2; swap: another poster, one day of work.'" Bad: "Our approvals only exist in the vendor's dashboard, and we found the free limit when posting stopped."

The five habits, in short:
1. **Exportable data.** State lives in files you can copy. Anything a vendor holds gets a monthly export.
2. **A free tier is a loan.** Record its limit and the swap, and alert near 80%. One you can't replace is a paid dependency.
3. **No lock-in by accumulation.** Don't let sessions, memory or history pile up only in a vendor's account. Keep a mirror.
4. **Pin and hash.** Pin tool versions, and check a model file's checksum, and have the file on hand before you depend on it.
5. **Two options or an exit plan.** One tool with no second option needs a dated exit note.

Check every claim about a vendor against its own page before you write it down. A rumor that a service bans agents, or limits accounts, is not a reason to switch, and no source means drop the claim.
