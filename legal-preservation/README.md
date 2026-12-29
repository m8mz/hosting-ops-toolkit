# ⚖️ Legal Preservation

[⬅️ Back to the toolkit](../README.md)

> 🏛️ Archived. It depends on internal APIs and servers that aren't reachable.

**The problem:** a legal request meant preserving everything tied to a hosting account: its files, databases, backups, and months of logs, spread across a live server.

**The fix:** give one command a domain name and let it do the rest.

**The result:** ⏱️ hours of hands-on work per request became **20–30 minutes**.

```mermaid
flowchart LR
    A[🌐 Domain] --> B[🔎 Find account<br/>and server]
    B --> C[💾 Check<br/>disk space]
    C --> D[📦 Copy files<br/>and backups]
    C --> E[📜 Collect logs]
    D --> F[🔐 Fix ownership]
    E --> F
    F --> G[🚚 Transfer to<br/>legal server]
    G --> H[🧹 Clean up]
```

## 📂 What's inside

| File | What it does |
|---|---|
| 🎬 [`legal.py`](legal.py) | Runs the whole job, start to finish |
| 🕵️ [`Agent.py`](Agent.py) | Handles logins, the internal API, remote commands, and database lookups |
| 📜 [`grablogs.pl`](grablogs.pl) | Pulls web, mail, FTP, and cPanel log entries for a list of domains, and records checksums |
| 📜 [`grablogs_graystone.pl`](grablogs_graystone.pl) | The same tool for a second server platform with different log paths |
| 📦 [`pkgacct.pl`](pkgacct.pl) | The Perl version of the packaging step |
| 🧾 [`SecBinLog.pm`](SecBinLog.pm) | Records who ran an admin script, and when |

## 💡 Worth a look

- **Backups take less space:** `rsync --link-dest` hard-links unchanged files, so daily, weekly, and monthly copies don't store the same data repeatedly.
- **Long jobs survive timeouts:** the API cut off slow commands, so they run in the background while the script checks for them.
- **Logs have checksums:** each extracted log gets an MD5 checksum.

## 🐛 Known rough edges

- Shell commands and SQL are built by inserting values straight into strings, with no escaping.
- The check for whether `grablogs` is installed always passes, because the text `"False"` counts as true in Python.
- One disk-size command is missing its closing quote.
- If a server lacks space for the full job, the script stops. Splitting the work up was still a TODO.
