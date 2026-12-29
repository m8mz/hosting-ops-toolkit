# 🔎 Account Lookup

[⬅️ Back to the toolkit](../README.md)

> 🏛️ Archived. It talks to an internal admin panel, so it can't run anywhere else.

**The problem:** answering one customer question meant clicking through several pages of an internal admin panel called CSFE.

**The fix:** log in once, then ask from the terminal. I built it twice.

| Version | Years | Approach |
|---|---|---|
| 🐍 [**python/**](python/) | 2018–2019 | One small command per question, parsing pages with BeautifulSoup |
| 🐪 [**perl/**](perl/) | 2019 | One command, `yo`, on top of reusable modules |

## 🐪 The Perl version: `yo`

| Flag | Shows |
|---|---|
| `yo -i` | 👤 Account information |
| `yo -d` | 🌐 DNS records and domain ownership history |
| `yo -l` | 📋 Domains on the account |
| `yo -c` | 💳 Billing contact information |
| `yo -b` | 🧾 Billing snapshot |
| `yo -v` | 🖥️ VPS details |
| `yo -t` | 🎫 Support tickets |

```console
$ yo -d example.com
History:
	- Mon Jun 04 16:16:24 2018 => myp.testuser
DNS Records:
	A          example.com                    192.0.2.10
	MX         example.com                    mail.example.com
	NS         example.com                    ns1.example.com
```

**How it fits together**

- [`lib/CSFE.pm`](perl/lib/CSFE.pm): login, cookie handling, requests, and account search
- [`lib/WebDeck.pm`](perl/lib/WebDeck.pm): an account object with methods such as `account_info`, `tickets`, and `dns_add`
- [`yo`](perl/yo): the command-line tool
- [`spfndkim`](perl/spfndkim): copies SPF and DKIM records from a customer's server into their public DNS

## 🐍 The Python version

| Command | What it does |
|---|---|
| [`acctinfo`](python/bin/acctinfo) | 👤 Name, email, plan, and creation date |
| [`billinfo`](python/bin/billinfo) | 💳 Billing contact information |
| [`billsnap`](python/bin/billsnap) | 🧾 Recent and upcoming charges |
| [`tickets`](python/bin/tickets) | 🎫 Open and resolved tickets |
| [`createticket`](python/bin/createticket) | ✍️ Opens a ticket on the account |
| [`queue`](python/bin/queue) | 📥 Lists the team's ticket queue |
| [`domhistory`](python/bin/domhistory) | 🕰️ Past owners of a domain |
| [`dnsinfo`](python/bin/dnsinfo) | 🌐 DNS records |
| [`findip`](python/bin/findip) | 📍 A server's IP address |
| [`getuser`](python/bin/getuser) | 🔁 Username from a domain or IP |
| [`container_status`](python/bin/container_status) | 📦 Live status of a customer's container |
| [`rpass`](python/bin/rpass) | 🔑 Resets a server's root password |
| [`csfepass`](python/bin/csfepass) | 🗝️ Saves a password hash to check logins against |

[`common.py`](python/common.py) holds the shared login and request code, and [`setup.sh`](python/setup.sh) installs the commands.

## 🐛 Known rough edges

- `csfepass` calls its file "encrypted", but it's an unsalted MD5 hash.
- Pages are parsed with regular expressions, so any layout change breaks them.
- `createticket` and `queue` call functions that don't exist in the current `common.py`.
- `dnsinfo` ignores its argument for the DNS query and always asks about one hardcoded test domain.
- `install.sh` saves a copy of `yo` under the name `spfndkim`.
