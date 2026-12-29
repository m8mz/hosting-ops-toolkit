<div align="center">

# 🧰 Hosting Ops Toolkit

**The scripts I wrote while learning to run Linux servers at a web hosting company.**

![Status](https://img.shields.io/badge/status-archived-orange?style=for-the-badge)
![Years](https://img.shields.io/badge/years-2017--2019-blue?style=for-the-badge)

![Bash](https://img.shields.io/badge/Bash-4EAA25?style=flat-square&logo=gnubash&logoColor=white)
![Perl](https://img.shields.io/badge/Perl-39457E?style=flat-square&logo=perl&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=flat-square&logo=linux&logoColor=black)
![WordPress](https://img.shields.io/badge/WordPress-21759B?style=flat-square&logo=wordpress&logoColor=white)

</div>

> [!WARNING]
> **🏛️ This is a museum, not a toolbox. Please don't run anything in here.**
>
> I built these early in my career and haven't touched them since 2019. They're dated, they probably have major bugs, and many depend on internal systems that you can't reach. Several delete files, suspend accounts, or change permissions as root.
>
> I keep them as an archive of where I came from.

## 👋 What is this?

I started out in hosting support and worked my way into systems administration. When I kept doing the same task by hand, I tried to script it. This repo collects those scripts from eight old repositories into one place.

You'll see a beginner's Bash turn into Perl and Python, and one-liners turn into tools with login sessions, API clients, and multi-server workflows.

## 🗺️ Find your way around

| | Folder | The problem it solved | Languages |
|:-:|---|---|---|
| 🔎 | **[account-lookup](account-lookup/)** | Look up a customer's account, billing, DNS, and tickets without leaving the terminal | Python, Perl |
| ⚖️ | **[legal-preservation](legal-preservation/)** | Collect and preserve an account's files, backups, and logs for a legal request | Python, Perl |
| 📝 | **[wordpress](wordpress/)** | Install, repair, and manage WordPress sites from the shell | Bash, Perl, Python |
| 📬 | **[email](email/)** | Clear stuck mail queues, remove duplicates, and migrate mailboxes | Bash, Perl, Python |
| 🚑 | **[server-triage](server-triage/)** | Find out quickly why a server is struggling | Bash, Perl |
| 🦠 | **[malware-scan](malware-scan/)** | Scan a server with ClamAV and contain infected accounts | Bash |
| 🏘️ | **[shared-hosting](shared-hosting/)** | Find backups and fix ownership on shared hosting | Bash, Python |
| 🐚 | **[shell-profile](shell-profile/)** | The bash profiles I carried from server to server | Bash |

## ⭐ Short on time? Start here

1. **[`legal.py`](legal-preservation/legal.py)** runs a whole preservation job across several servers: checks disk space, copies the data, collects logs, and transfers everything to a separate server.
2. **[`WebDeck.pm`](account-lookup/perl/lib/WebDeck.pm)** is an object-oriented Perl client for an internal admin panel that had no public API.
3. **[`traffic.sh`](server-triage/traffic.sh)** and **[`traffic.pl`](server-triage/traffic.pl)** are the same idea written twice, first in Bash and later in Perl.

## 📈 How it grew

```mermaid
timeline
    2017 : 📝 WordPress helpers in Bash
         : 📬 Bulk mailbox migrations
    2018 : 🚑 Server triage and malware scans
         : 🔎 Account lookup CLI in Python
    2019 : 🐪 Slow Bash tools rewritten in Perl
         : 🔎 Account lookup rebuilt as Perl modules
         : ⚖️ Legal preservation workflow in Python
```

## 🧼 What changed for this archive

- 🔒 Internal hostnames, IP addresses, usernames, tokens, and customer domains are replaced with placeholders such as `admin.example.com`.
- 🎭 Hosting brand names are made up. Any match with a real company is a coincidence.
- 🗂️ Files are grouped by purpose, with duplicates removed and some file extensions added.
- 🐛 The logic is untouched, bugs included. Each folder lists the **known rough edges** I can see in it now.

---

<div align="center">

🌱 *Everyone's first scripts look like something. These were mine.*

</div>
