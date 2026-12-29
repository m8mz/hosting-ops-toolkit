# 📝 WordPress

[⬅️ Back to the toolkit](../README.md)

> 🏛️ Archived. Please use [WP-CLI](https://wp-cli.org/) instead. It does all of this properly.

**The problem:** customers got locked out, moved domains, or broke their sites, and there wasn't always a working dashboard to fix it from.

**The fix:** small commands that read `wp-config.php` in the current folder and go straight to the database.

## 📂 What's inside

| Script | What it does |
|---|---|
| 🏗️ [`wpinstall.sh`](wpinstall.sh) | Downloads WordPress, creates the database and user, and writes the config |
| 🏗️ [`wpinstall.py`](wpinstall.py) | An earlier installer for the shared hosting platform |
| 🗄️ [`wpdb.sh`](wpdb.sh) | Imports, exports, or resets the database |
| 👥 [`wpuser.sh`](wpuser.sh) | Lists, finds, creates, and deletes users, and resets passwords |
| 🔗 [`wpurl.sh`](wpurl.sh) | Shows or changes the site and home URLs |
| 🔗 [`wpurl.pl`](wpurl.pl) | The Perl rewrite of `wpurl`, using prepared statements |
| 🔍 [`wpinfo.sh`](wpinfo.sh) | Shows database details, table prefix, and version |
| 🔍 [`wpinfo.pl`](wpinfo.pl) | A smaller Perl version of `wpinfo` |
| ✏️ [`wpup.sh`](wpup.sh) | Updates database settings in `wp-config.php` |
| ✏️ [`wpcfg.sh`](wpcfg.sh) | Generates new database settings after a migration |
| 🐞 [`wpdebug.sh`](wpdebug.sh) | Turns debug mode on or off |
| 🔀 [`wpht.sh`](wpht.sh) | Rebuilds the `.htaccess` rewrite rules |

```console
$ wpurl
HOME   : http://www.example.com
SITEURL: http://www.example.com
```

## 🐛 Known rough edges

- The Bash versions put database passwords on the command line, where other users on the server could see them.
- Values go into the SQL in the Bash scripts without escaping. The Perl `wpurl` fixed that.
- `wpup` has mismatched quotes in its patterns, so it can report a change that it never made.
- `wpcfg` never reads the old settings that it tries to replace.
- `wpdb` relies on a `today` variable that it never sets, so export filenames have no date.
