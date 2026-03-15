#!/bin/bash

SERVICE=("8.8.8.8:53 google.com:80")

for i in $SERVICE
do
HOST=$(echo $i | cut -d':' -f1)
PORT=$(echo $i | cut -d':' -f2)
ping -c 1 $HOST >& /dev/null
if [ $? -eq 0 ]; then
echo "$HOST - access"
else
echo "$HOST - no access"
fi

ss -tuln | grep ":$PORT" >& /dev/null
if [ $? -eq 0 ]; then
echo "$PORT - open"
else
echo "$PORT - close"
fi
done
