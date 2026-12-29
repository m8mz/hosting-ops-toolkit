# 🚑 Server Triage

[⬅️ Back to the toolkit](../README.md)

> 🏛️ Archived. Written for cPanel servers of the time.

**The problem:** "my server is slow" could mean almost anything, and each minute spent looking was a minute of downtime.

**The fix:** quick answers to the first questions I'd ask on any server.

## 📂 What's inside

| Script | The question it answers |
|---|---|
| 📊 [`traffic.sh`](traffic.sh) | Which IP addresses are hitting each site today? |
| 📊 [`traffic.pl`](traffic.pl) | The Perl rewrite: which IPs, pages, referrers, and browsers? |
| 🎯 [`topreq.sh`](topreq.sh) | What are the most requested pages today? |
| 🔥 [`loaded.sh`](loaded.sh) | When was the load too high for the number of CPU cores? |
| 📁 [`cw.sh`](cw.sh) | Where does this domain's website live? |
| 🏷️ [`fixhn.sh`](fixhn.sh) | Which hostname can this server use, and does it resolve here? |
| 🚪 [`linkmeto.sh`](linkmeto.sh) | Can I get a one-time login link for this account? |
| 🎨 [`cptheme.sh`](cptheme.sh) | Which cPanel theme is each account on? |
| 🎨 [`cptheme.pl`](cptheme.pl) | The Perl rewrite, which updates only the accounts that need it |

```console
# perl traffic.pl
EXAMPLE.COM
	Top 10 IP Addresses:
	       2: 192.0.2.16
	       1: 192.0.2.30

	Num. of Request Types:
	       4: GET

	Top 10 Resources:
	       2: /robots.txt
	       2: /
```

## 🐛 Known rough edges

- `traffic.pl` skips sites with no SSL log, and its "Top 10" lists stop at nine.
- `topreq.sh` accepts a result count, then ignores it.
- `cw.sh` only works when sourced, because a script can't change its parent shell's folder.
