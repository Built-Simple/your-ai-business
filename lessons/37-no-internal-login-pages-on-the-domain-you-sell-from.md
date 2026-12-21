# 37. No internal login pages on the domain you sell from

**The lesson:** Keep remote-access and internal tool logins off your business domain. Reach them over a private route.

**Why:** In December 2026 Google's Search Console showed a "Deceptive pages" issue on our main business domain, with no example pages named. The most likely cause, not proven, was a remote-desktop login page we had put on a new subdomain for a test machine. To a safety scanner a login page can look like a credential trap. A flag lands on the whole domain, and a similar flag earlier in 2026 had cut our search impressions to near zero until it was reviewed. We removed the route and filed a review, and Google cleared it about half a day later. We then also deleted the DNS record and the access-app entry that we'd left behind the first time.

**How to apply:**
- Put internal tools behind a private network route (a VPN-style client), not a public hostname.
- If you must test one publicly, use a throwaway domain you don't sell from.
- When you take a route down, remove its DNS record and its access-app entry too.
- Check Search Console's security page after adding any new subdomain.

**Example:** Instead of tools.yourshop.example with a login page, connect your laptop to the private network and open the machine's address directly.
