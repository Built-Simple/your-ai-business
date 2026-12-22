# 60. A subscription app needs payment-event webhooks, and card fees live outside your books

**The lesson:** If your app grants or removes access based on Stripe (a card-payment service) subscriptions, check that its webhook endpoint is switched on and subscribed to the invoice events, not only the subscription ones. And don't expect Stripe's own fees to show up in your bookkeeping tool.

**Why:** A webhook is a message Stripe sends to your app when something happens. In one small app, the endpoint was registered for checkout and subscription-change events only, with no invoice events, and Stripe had disabled it. As we saw it in 2026-11 (Stripe's dashboard may differ; re-check), the app only changed access when a "past due" or "canceled" message arrived, and nothing restored access on a renewal. Renewing customers got locked out for weeks. A code fix shipped, but did nothing until Stripe was actually sending the events. Separately, a profit report built only from the bank-linked bookkeeping tool missed Stripe's fees, because Stripe takes them before paying out.

**How to apply:**
- In the Stripe dashboard, confirm the endpoint is enabled and lists the paid, payment-succeeded and payment-failed invoice events.
- Write a reconcile script that compares Stripe's active subscribers with your app's list. Make it report only unless you pass an apply flag, and never let it write to Stripe.
- Keep a monthly "Stripe fees" row in your expense log and compare it to Stripe's closed-month report.

**Example:** `reconcile --apply` is off by default, so the first run only prints who is out of sync.
