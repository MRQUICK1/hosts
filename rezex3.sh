#!/bin/bash

verifica_ip() {
    host=$1
    ip=$2
    dns=$3

    nslookup "$host" "$dns" | grep -Fxq "Address: $ip"
}

dns=$1

while read -r ip nume
do
    if [ -z "$ip" ] || [[ "$ip" == \#* ]]
    then
        continue
    fi

    if ! verifica_ip "$nume" "$ip" "$dns"
    then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done < /etc/hosts
