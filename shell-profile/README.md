# 🐚 Shell Profile

[⬅️ Back to the toolkit](../README.md)

> 🏛️ Archived. Loading `adminrc` defines commands that can suspend every account on a server.

**The problem:** I worked on many different servers a day, and none of them had my tools.

**The fix:** one file to load that brings everything along.

## 📂 What's inside

| File | What it does |
|---|---|
| 🎒 [`adminrc`](adminrc) | Most of the tools in this repo as shell functions, for VPS and dedicated servers |
| 🏘️ [`shared-hosting.bashrc`](shared-hosting.bashrc) | An earlier profile for the shared hosting platform |
| ⚡ [`aliases`](aliases) | Shortcuts for logs, disk usage, connections, and mail counts |
| 🌈 [`colors`](colors) | Names for terminal colors |

## 🐛 Known rough edges

- Aliases such as `apachecon` and `topemail` use double quotes, so the shell removes `$5` before `awk` sees it.
- Functions were copied between files by hand, so versions drifted apart.
