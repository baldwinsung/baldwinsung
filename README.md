<p align="center">
  <img src="images/banner.png" alt="Baldwin Sung: small, single-purpose tools, mostly built with Claude Code" width="100%">
</p>

<p align="center">
  <a href="#-macos-menu-bar-apps">🍎 Menu bar apps</a> ·
  <a href="#-terminal-tools">⌨️ Terminal tools</a> ·
  <a href="#-mac-scripts">🧹 Mac scripts</a> ·
  <a href="#-mcp-servers">🔌 MCP servers</a> ·
  <a href="#%EF%B8%8F-infrastructure">🛠️ Infrastructure</a> ·
  <a href="#-other">🧰 Other</a>
</p>

Small, single-purpose tools, mostly built with [Claude Code](https://claude.com/claude-code).

## 🔌 MCP servers

| Server | Tools | Screenshot |
|---|---|---|
| [online-presence](https://github.com/baldwinsung/online-presence) | Domain registration, hosting provider, TLS certificate, IP holder + abuse contacts (`ip_info`) | <img src="images/online-presence-mcp.png" width="320" alt=""> |
| [mcp-servers](https://github.com/baldwinsung/mcp-servers) | Weather, cloud-app outage status, internet-exchange status | <img src="images/mcp-servers.png" width="320" alt=""> |

## ⌨️ Terminal tools

| Tool | What it does | Screenshot |
|---|---|---|
| [cisco-tui](https://github.com/baldwinsung/cisco-tui) | Terminal UI to apply/remove interface ACLs and save config on Cisco IOS | <img src="images/cisco-tui.png" width="320" alt=""> |
| [claude-statusline](https://github.com/baldwinsung/claude-statusline) | Two-line Claude Code status line: git repo and branch, context window, 5-hour and weekly usage with reset countdowns and pace | <img src="images/claude-statusline.png" width="320" alt=""> |
| [oask](https://github.com/baldwinsung/oask) | Ask your local Ollama model from the terminal: pipe files in, test and benchmark the server | <img src="images/oask.png" width="320" alt=""> |
| [online-presence](https://github.com/baldwinsung/online-presence) | `onlinepresence example.com`: registration, hosting and TLS certificate for a domain; `onlinepresence 8.8.8.8`: IP holder and abuse contacts | <img src="images/online-presence.png" width="320" alt=""> |

## 🧹 Mac scripts

One file each, no Homebrew. mac-info and mac-wut only read.

| Script | What it does | Screenshot |
|---|---|---|
| [mac-info](https://github.com/baldwinsung/mac-info) | About This Mac in the terminal: model, chip, memory, storage, macOS, every display, AppleCare status for the Mac and AirPods, network ports with IP and MAC addresses, and serial numbers last so the rest copies clean | <img src="images/mac-info.png" width="320" alt=""> |
| [mac-wut](https://github.com/baldwinsung/mac-wut) | Wut is using your Mac? Biggest folders, apps, startup items, memory, and suggestions for what to remove, in the terminal and as a light/dark web page | <img src="images/mac-wut.png" width="320" alt=""> |
| [mac-ollama-setup](https://github.com/baldwinsung/mac-ollama-setup) | Local AI on your Mac as a service: pinned and verified Ollama that starts at boot, with models that fit your memory | <img src="images/mac-ollama-setup.png" width="320" alt=""> |

Run on any Mac:

```bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/mac-info/main/mac-info.sh | bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/mac-wut/main/mac-wut.sh | bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/mac-ollama-setup/main/mac-ollama-setup.sh | sh
```

## 🍎 macOS menu bar apps

| App | What it does | Screenshot |
|---|---|---|
| [claudeproxymenubar](https://github.com/baldwinsung/claudeproxymenubar) | Kill switch for Claude Code: block or allow it at your squid proxies with one click | <img src="images/claudeproxymenubar.png" width="320" alt=""> |
| [security-menubar](https://github.com/baldwinsung/security-menubar) | Is my Mac safe on this network? Router or hotspot, public IP, what's listening, who's connected, firewall, plus a read-only security check | <img src="images/security-menubar.png" width="320" alt=""> |
| [proxy-menubar](https://github.com/baldwinsung/proxy-menubar) | Current proxy and egress IP, plus diagnostics: PAC fetch and evaluation, proxy reachability, egress check | <img src="images/proxy-menubar.png" width="320" alt=""> |
| [storage-menubar](https://github.com/baldwinsung/storage-menubar) | How full is the disk? Green, yellow, red, then a flashing siren from 95% | <img src="images/storage-menubar.png" width="320" alt=""> |
| [toner-menubar](https://github.com/baldwinsung/toner-menubar) | Discovers network printers; toner, trays and page counts via SNMP | <img src="images/toner-menubar.png" width="320" alt=""> |
| [windowlayout-menubar](https://github.com/baldwinsung/windowlayout-menubar) | Saves where every window is, on every Desktop, and puts them back when you log in | <img src="images/windowlayout-menubar.png" width="320" alt=""> |

Install or upgrade all of them except claudeproxymenubar. They open at login:

```bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/baldwinsung/main/install-menubar-apps.sh | bash
```

Remove them, keeping their settings:

```bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/baldwinsung/main/uninstall-menubar-apps.sh | bash
```

Add options after `bash -s --`, for example `| bash -s -- proxy storage`:

| Option | What it does |
|---|---|
| `proxy` `windowlayout` `toner` `security` `storage` | only these apps |
| `--no-login` | install: don't touch Open at Login |
| `--dry-run` | uninstall: show what would be removed, change nothing |
| `--purge` | uninstall: also remove settings, saved window layouts, caches and permissions |

Each app's repo also has its own `install.sh` and `uninstall.sh`. claudeproxymenubar needs your proxy servers:

```bash
curl -fsSL https://raw.githubusercontent.com/baldwinsung/claudeproxymenubar/main/install.sh | sh -s -- <node1> <node2>
```

## 🛠️ Infrastructure

| Repo | What it does |
|---|---|
| [esxi67-ne1000-nicwatch](https://github.com/baldwinsung/esxi67-ne1000-nicwatch) | Self-healing watchdog for ESXi 6.7 hosts whose Intel I219-LM (`ne1000`) gets stuck with "hardware TX hang detected" after a cable move: resets the NIC, then shuts the VMs down cleanly and reboots the host |

Install (on the ESXi host, as root):

```sh
wget -qO- https://raw.githubusercontent.com/baldwinsung/esxi67-ne1000-nicwatch/main/install.sh | sh
```

## 🧰 Other

| Repo | What it does | Screenshot |
|---|---|---|
| [chatgpt-cleaner](https://github.com/baldwinsung/chatgpt-cleaner) | One-click bookmarklet to filter, pick and bulk-delete chatgpt.com chats | <img src="images/chatgpt-cleaner.png" width="320" alt=""> |
| [nyc-pied-tax](https://github.com/baldwinsung/nyc-pied-tax) | Search index over NYC's public supplemental market value roll | <img src="images/nyc-pied-tax.png" width="320" alt=""> |
