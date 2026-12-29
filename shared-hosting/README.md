# 🏘️ Shared Hosting

[⬅️ Back to the toolkit](../README.md)

> 🏛️ Archived. These rely on the folder layout and tools of one specific platform.

**The problem:** on shared hosting, thousands of accounts live side by side, and a customer's backup could be in any of several places.

**The fix:** scripts that know where to look.

## 📂 What's inside

| Script | What it does |
|---|---|
| 🪦 [`duid.py`](duid.py) | Checks whether a deleted account's files, databases, and mail can still be recovered |
| 🕰️ [`domainpointer.sh`](domainpointer.sh) | Shows which folder a domain pointed to in each nightly and hourly snapshot |
| 🐭 [`mousedump.sh`](mousedump.sh) | Finds the backups of a customer's database and archives the one you choose |
| 🔧 [`fixo.sh`](fixo.sh) | Repairs file ownership, working out the account from the current folder |

## 🐛 Known rough edges

- `fixo.sh` checks for a space where it should check for an empty value, so it can change ownership even when it hasn't found the account.
- `mousedump.sh` and the scripts in [wordpress](../wordpress/) each keep their own copy of a long list of hosting brands.
- `duid.py` needs Python 2.
