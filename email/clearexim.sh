#!/bin/bash
# Author: Marcus Hancock-Gaillard


/etc/init.d/exim stop
sleep 5;
killall -9 exim eximd
sleep 5;
echo "Clearing EXIM message queue..."
find /var/spool/exim -mindepth 2 -type f -exec rm -rf {} \;
if [ -d /var/lib/mysql/eximstats ]; then
  echo "Clearing EXIM database..."
  find /var/spool/exim/db -type f -exec rm -rf {} \;
  mysql --database=eximstats -e "truncate table sends;"
  mysql --database=eximstats -e "truncate table defers;"
  mysql --database=eximstats -e "truncate table failures;"
  mysql --database=eximstats -e "truncate table smtp;"
fi
echo "Clearing out EXIM message log.."
rm -rf /var/spool/exim/msglog/*
/etc/init.d/exim start
