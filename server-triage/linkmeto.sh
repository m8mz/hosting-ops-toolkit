#!/bin/bash
# Author: Marcus Hancock-Gaillard

if [[ ! -z $1 ]]; then
        user="$1"
else
        user='root'
fi
if [[ $user == 'root' ]]; then
        service='whostmgrd'
elif [[ $user = *'@'* ]]; then
        service='webmaild'
else
        service='cpaneld'
fi

if [[ $(hostname -i) == $(dig $(hostname) A | grep -P '\s+A\s+' | awk '{print $5}') ]]; then
        whmapi1 create_user_session user=$user service=$service
else
        whmapi1 create_user_session user=$user service=$service | sed "s,$(hostname),$(hostname -i),g"
fi
