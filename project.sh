#!/bin/bash
attempts=3
ips=$(grep "Failed" auth.log | awk '{print $6}'|sort|uniq)
for i in $ips; do
user=$(grep "Failed password" auth.log|grep "$i" |awk '{print $4}'| sort |uniq |wc -l)
if  [ "$user" -gt "$attempts" ]; then
    echo "---------------------------"
    echo "$i is a potential credential stuffing attack"
    echo "Unique usernames targeted: $user"
fi
done
