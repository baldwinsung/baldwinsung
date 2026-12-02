# Baldwin Sung

Small, single-purpose tools, mostly built with [Claude Code](https://claude.com/claude-code).

## MCP servers

| Server | Tools |
|---|---|
| [online-presence](https://github.com/baldwinsung/online-presence) | Domain registration, hosting provider, TLS certificate, IP holder + abuse contacts (`ip_info`) |
| [mcp-servers](https://github.com/baldwinsung/mcp-servers) | Weather, cloud-app outage status, internet-exchange status |

Hosted at `https://mcp.baldwinsung.com`, for example:

```bash
claude mcp add --transport http onlinepresence https://mcp.baldwinsung.com/onlinepresence
```

## Terminal tools

| Tool | What it does | Screenshot |
|---|---|---|
| [cisco-tui](https://github.com/baldwinsung/cisco-tui) | Terminal UI to apply/remove interface ACLs and save config on Cisco IOS | <img src="images/cisco-tui.png" width="320" alt=""> |
| [claude-statusline](https://github.com/baldwinsung/claude-statusline) | Two-line Claude Code status line: git repo and branch, context window, 5-hour and weekly usage with reset countdowns and pace | <img src="images/claude-statusline.png" width="320" alt=""> |
| [online-presence](https://github.com/baldwinsung/online-presence) | `onlinepresence example.com`: registration, hosting and TLS certificate for a domain; `onlinepresence 8.8.8.8`: IP holder and abuse contacts | <img src="images/online-presence.png" width="320" alt=""> |

## macOS menu bar apps

| App | What it does | Screenshot |
|---|---|---|
| [proxy-menubar](https://github.com/baldwinsung/proxy-menubar) | Current proxy and egress IP, plus diagnostics: PAC fetch and evaluation, proxy reachability, egress check | <img src="images/proxy-menubar.png" width="320" alt=""> |
| [toner-menubar](https://github.com/baldwinsung/toner-menubar) | Discovers network printers; toner, trays and page counts via SNMP | |
| [windowlayout-menubar](https://github.com/baldwinsung/windowlayout-menubar) | Saves where every window is, on every Desktop, and puts them back when you log in | |

Install:

```bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/proxy-menubar/main/install.sh | bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/windowlayout-menubar/main/install.sh | bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/toner-menubar/main/install.sh | bash
```

## Other

| Repo | What it does |
|---|---|
| [chatgpt-cleaner](https://github.com/baldwinsung/chatgpt-cleaner) | Browser console script to bulk-delete chatgpt.com history |
| [nyc-pied-tax](https://github.com/baldwinsung/nyc-pied-tax) | Search index over NYC's public supplemental market value roll |
