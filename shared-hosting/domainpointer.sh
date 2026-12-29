#!/bin/bash

domain=$1

pointer=`userdir $domain | grep Web | awk '{print $3}'`

bucket=`echo $pointer | rev | cut -d"/"  --complement -f1 | rev`

snapshots="$bucket/.snapshot"

echo "$snapshots/"

for i in {0..13};
do
  printf "nightly.$i : "
  readlink -f $snapshots/nightly.$i/$domain/
done

for i in 0 1;
do
   printf "hourly.$i : "
   readlink -f $snapshots/hourly.$i/$domain/
done
