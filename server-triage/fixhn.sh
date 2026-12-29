#!/bin/bash
# Author: Marcus Hancock-Gaillard

link=$(ip link | grep -v lo | awk -F: '/2: /{print $2}' | tr '\n' ' ' | sed 's, ,,g')
iplist=( $(ip a list $link | grep -v '127.0.0.1' |grep -Po "(?<=inet\s)(\d{1,3}\.){3}\d{1,3}") )

if [[ $# -gt 0 ]]; then
	dns_val=$(dig @1.1.1.1 $1 A +short)
	for ip in ${iplist[@]}; do
		if [[ $dns_val == $ip ]]; then
			whmapi1 sethostname hostname=$1
		else
			if [[ $ip == ${iplist[-1]} ]]; then
				echo "Argument provided does not resolve to this server => $1"
			fi
		fi
	done
else
	badHostRegex="(\d{1,3}-){3}\d{1,3}\.\w+\.\w+"
  	hostcheck=$(hostname --long | grep -oP "$badHostRegex")
  	if [[ ! -z $hostcheck ]]; then
		echo "**WARNING** Detected brand format hostname as the current hostname!"
	fi
	domainlist=( $(awk -F':' '{print $1}' /etc/trueuserdomains) )
	echo "Available Options:"
	for i in ${domainlist[@]}; do
		a_record=$(dig @1.1.1.1 "server.${i}" A +short)
		if [[ ! -z $a_record ]]; then
			for x in ${iplist[@]}; do
				if [[ $a_record == $x ]]; then
					echo "server.${i} => $x"
				fi
			done
		fi
	done
fi
