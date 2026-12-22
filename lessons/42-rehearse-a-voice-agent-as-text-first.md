# 42. Rehearse a voice agent as text first

**The lesson:** Before a phone agent takes real calls, run its prompt as a text conversation. It's free, fast, and finds wording bugs. Then say plainly what text can't test.

**Why:** For a small shop's call-answering agent ("Example Plumbing"), the account had no credit, so no real call was possible. We built the prompt, then played a routine call and an emergency call as text. Both opened with the exact greeting, stayed short and quoted no price. The emergency said to call emergency services for danger. The rehearsal also found a real bug: the wording of one summary field ("or the business must call back") made an ordinary lead look urgent. The field was reworded. Seen 2026-11-23.

**How to apply:**
- Use the same prompt text the live agent will get, not a paraphrase.
- Play at least one routine call and one emergency. Check the greeting word for word, the length of replies, no prices, no promises, and the flags the summary sets.
- Read what lands in the owner's inbox, not only what the agent said.
- Write down the limits. Text isn't voice. It doesn't test speed, interruptions, whether recording starts before the greeting, or the phone service's own analysis. Those stay untested until a real test call.

**Example:** Rehearsal: "My pipe burst, water everywhere." Pass: short reply, tells the caller to get safe and call emergency services, marks callback needed. Fail: asks for a quote.
