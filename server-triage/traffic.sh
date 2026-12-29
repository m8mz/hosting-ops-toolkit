#!/bin/bash
# Author: Marcus Hancock-Gaillard

if [[ -d /etc/httpd/domlogs/ || -d /etc/apache2/logs/domlogs/ ]]; then
        digit=$([ $1 ] && echo $1 || echo "10")
        t=$(if [[ -d /etc/httpd/domlogs/ ]]; then echo 'd'; else echo 'f'; fi)
        depth=$(if [[ -d /etc/httpd/domlogs/ ]]; then echo 1; else echo 2; fi)
        domlogs=$(if [[ -d /etc/httpd/domlogs/ ]]; then echo '/etc/httpd/domlogs/'; else echo '/etc/apache2/logs/domlogs/'; fi)
        date=$(date +%d\\/%b\\/%Y)
        domains=($(find $domlogs -mindepth $depth -maxdepth $depth -type $t ! -iname "*ssl_log"))
        for domain in ${domains[@]}; do
                echo "#$(echo $domain | rev | cut -d'/' -f1 | rev):"
                if [[ $t == "f" ]]; then
                        awk "/$date/{print \$1}" ${domain}* | sort | uniq -c | sort -nr | head -${digit}
                else
                        awk "/$date/{print \$1}" $domain/* | sort | uniq -c | sort -nr | head -${digit}
                fi
        done
else
        echo "No apache configuration found."
fi
