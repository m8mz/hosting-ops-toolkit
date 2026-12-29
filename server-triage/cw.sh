#!/bin/bash
# Author: Marcus Hancock-Gaillard

if [[ -f /etc/httpd/conf/httpd.conf ]] || [[ -f /etc/apache2/conf/httpd.conf ]]; then
	if [ $# -eq 1 ]; then
		apacheFile="/etc/httpd/conf/httpd.conf"
		if [ ! -f /etc/httpd/conf/httpd.conf ]; then
			apacheFile="/etc/apache2/conf/httpd.conf"
		fi
		dir=$(grep -B 3 -A 3 -P "Server.* $1\s?\r?" "$apacheFile"|grep Root|awk '{print $2}'|head -n1);
		if [ -d $dir ]; then
			echo "Changing directory to $dir"
			cd $dir
		else
			echo -e "Didn't find domain's document root."
		fi
	else
		echo -e "Usage: cw \$DOMAIN"
	fi
else
	echo -e "Couldn't find Apache configuration."
fi
