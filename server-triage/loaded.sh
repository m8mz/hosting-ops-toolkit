#!/bin/bash
# Author: Marcus Hancock-Gaillard

if [ -z "$1" ];then
        proc=$(nproc)
        value=$(awk -vp=$proc -vm=1.5 'BEGIN{printf "%.2f" , p * m}');
        echo "$proc cores found, checking load above $value";
else
        value=$1;
fi
for x in $(find /var/log/sa/ -regextype egrep -regex "/var/log/sa/sa[0-9]+"|sort -h); do
        echo $x &&
        sar -q -f $x|awk "\$3 ~ /^[0-9]+/ && \$5 >= $value {print \$x}";
done
