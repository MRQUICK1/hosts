#!/bin/bash

cat /etc/hosts | while read ip nume etc
do
        if [ -z "$ip" ]; then
                continue
        fi
        if [ "$ip" == "#" ]; then
                break
        fi
        rez=$(nslookup "$nume" 2>/dev/null | awk '/Address: / {ip=$2} END {print ip}')
        if [ -n "$rez" ] && [ "$rez"  != "$ip"  ]; then
                echo "Bogus IP for $nume in /etc/hosts!"
        fi
done
