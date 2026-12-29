#!/bin/bash
# Fix Ownership for Shared Accts
# Created by Marcus

echo "## Ownership n Group ##"

test_one=$(pwd -P | cut -d'/' -f5)
user_one=$(grep -oP "^([\w]{2,3}\.\w+)$" <<< "$test_one")

test_two=$(pwd -P | cut -d'/' -f6)
user_two=$(grep -oP "^([\w]{2,3}\.\w+)$" <<< "$test_two")

if [[ $user_one != ' ' ]]
then
	path=$(pwd -P | cut -d '/' -f1,2,3,4,5)
	chown -R ${user_one}:www ${path}/
elif [[ $user_two != ' ' ]]
then
	path=$(pwd -P | cut -d '/' -f1,2,3,4,5,6)
	chown -R ${user_two}:www ${path}/
else
	echo -n "enter username: "
	read user_three
	path=$(cdweb $user_three && pwd)
	echo "Path: ${path}"
	if [[ -d $path ]]
	then
		chown -R ${user_two}:www ${path}/
	else
		echo "error."
		echo "path doesn't exist.."
		echo "Path: ${path}"
	fi
fi
