# 65. Fix a broken MCP connector in four steps, in this order

**The lesson:** When an MCP connector (a plug-in that lets your agent use another program, such as a browser or a database) doesn't show up, work through four checks in order before you reinstall anything.

**Why:** Most of our failed connector setups weren't broken. The config had changed and the agent hadn't been restarted, or the program wasn't installed where the agent looked. We reinstalled things that were fine. The order below finds the cause in a few minutes. As we saw it in late 2026; menu names and file locations change between versions, so re-check them against the vendor's page.

**How to apply:**
1. **Restart the agent** after any config change. It reads the connector list when it starts, not while it runs.
2. **Read the startup messages.** Run the agent in its debug mode (for Claude Code, start it with `claude --debug`) and look for the line about your connector failing to load.
3. **Check the program is installed** where the config says. For a connector built on Node.js (a common program runner), list your global packages and look for the name. If it's missing, install it from the vendor's own page.
4. **Run the connector's command by hand** in a terminal. If it errors there, the problem is the program, not the agent. If it runs, the problem is the config (a path, an argument, a missing key).

Two rules for the config itself:
- Never put a password or token in the config file. Write a reference such as `${DB_PASSWORD}` and keep the real value in your vault or environment.
- Check which file your agent version really reads (it differs by client and operating system), since a copy of the config in the wrong place does nothing.

**Example:** After step 4, `node server.js --help` printing an error means reinstall; printing help means fix the path in the config.
