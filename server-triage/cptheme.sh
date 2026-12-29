#!/bin/bash
# Author: Marcus Hancock-Gaillard
	
if [[ -d /var/cpanel/users ]]; then
	users=( $(find /var/cpanel/users -maxdepth 1 -type f ! -name system) )
	case "$1" in
		-a)
			for i in ${users[@]}; do
				sed -i "s/RS=\w\+/RS=paper_lantern/" $i
        echo "Updated $i to paper lantern"
			done
			echo "Updated all cPanel user's to paper lantern." 
			;;
		*)
			for i in ${users[@]}; do
				grep -H "RS=" $i
			done
			;;
	esac
else
	echo "Didn't find '/var/cpanel/users'."
fi
