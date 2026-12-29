#!/bin/bash
# Author: Marcus Hancock-Gaillard

echo "Users Sending Mail:"
results=$(grep "cwd=/home" /var/log/exim_mainlog | awk '{print $3}' |sort | uniq -c | sort -n)
if [ -z $results ]; then
  echo -e "\tNo results."
else
  echo $results
fi

echo -e "Frozen Mail Queue: $(exiqgrep -zc)"

echo "# of Spool Messages: $(grep -c 'cwd=/var/spool/exim' /var/log/exim_mainlog)"

echo "Size of eximstats:"

if [ -f /var/cpanel/eximstats_db.sqlite3 ]; then
  du -h /var/cpanel/eximstats_db.sqlite3
else
  du -sh /var/lib/mysql/eximstats
fi
