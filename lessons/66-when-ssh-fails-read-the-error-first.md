# 66. When SSH fails, read the error before you assume the machine is down

**The lesson:** The exact words of an SSH error tell you whether the machine is up, so read them before you reboot, rebuild or raise an alarm.

**Why:** SSH (secure shell, the command line way to reach another computer) failures look alike and have very different causes. We lost time on false alarms: a machine that blocks ping looked dead, a locked key looked like a wrong password, and a "changed host key" warning looked like an attack. Four short rules came out of that. They are our rules of thumb, not a complete guide.

**How to apply:**
1. **A failed ping proves nothing.** Many machines block ping on purpose. Try SSH itself.
2. **"Permission denied" means the machine answered.** Only login failed. "Connection timed out" means nothing answered, so check the network and the power.
3. **A key with a passphrase needs the key agent.** If a fresh shell says permission denied even though the key is right, check whether an agent is running and has your key loaded before you change anything else.
4. **A "changed host key" warning is not always a break-in.** An address can be recycled by a new machine. Confirm the machine is the one you meant, through its provider's console, before you accept the new key. Never turn off host key checking to make the warning go away.

Keep addresses, users and passwords out of notes you share. Keep a short private inventory instead.

**Example:** `ssh -v host` prints each step. If it reaches "Authentications that can continue", the machine is up and the problem is your login.
