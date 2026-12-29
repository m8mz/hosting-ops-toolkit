# 📬 Email

[⬅️ Back to the toolkit](../README.md)

> 🏛️ Archived. Several of these delete mail. Please don't run them.

**The problem:** a hacked account could leave more than a million spam messages in a server's queue, and customers' mailboxes filled up with duplicates.

**The fix:** tools to clear, inspect, repair, and move mail.

## 🧹 Queues and duplicates

| Script | What it does |
|---|---|
| [`clearexim.sh`](clearexim.sh) | Stops the Exim mail server, empties its queue, and restarts it |
| [`clearexim.pl`](clearexim.pl) | The Perl rewrite, which deletes files directly instead of starting a process for each one |
| [`mailinfo.sh`](mailinfo.sh) | Shows who is sending mail and how much is stuck |
| [`dupchk.sh`](dupchk.sh) | Counts or deletes duplicate messages in a mailbox |
| [`dup_email_fix.pl`](dup_email_fix.pl) | The Perl rewrite, covering every mailbox on an account |

```console
# perl clearexim.pl
Killed exim processes.
Clearing Exim queue... this may take some time.
Deleted 1566390 file(s)
Exim cleared!
```

## 📮 Mailboxes and migrations

| Script | What it does |
|---|---|
| [`migimap.sh`](migimap.sh) | Migrates a pasted list of mailboxes with `imapsync`, then prints a results summary |
| [`synkboxes.py`](synkboxes.py) | Merges stray mail folders back into the right mailbox |
| [`mbcheck.pl`](mbcheck.pl) | Shows a mailbox's size in each daily snapshot, to find when mail disappeared |
| [`gsuiteuser.pl`](gsuiteuser.pl) | Looks up G Suite licenses and drafts the SQL for an escalation ticket |

## 🐛 Known rough edges

- `dup_email_fix.pl` uses a Perl feature that was later removed, so it won't start on Perl 5.24 or newer.
- `migimap.sh` puts mailbox passwords on the command line, and always reports that it's migrating one account.
- `synkboxes.py` needs Python 2.
