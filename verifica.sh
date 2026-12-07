#!/bin/bash

verifica() {
    # $1 = nume host, $2 = adresa IP, $3 = server DNS
    rezultat=$(dig +short @"$3" "$1" | head -1)
    if [ "$rezultat" = "$2" ]; then
        echo "$1 $2 - OK"
    else
        echo "$1 $2 - GRESIT"
    fi
}

while read -r ip nume rest; do
    case "$ip" in
        ""|\#*) continue ;;
    esac
    verifica "$nume" "$ip" 8.8.8.8
done < /etc/hosts

echo "Modificare realizata de Alexandru Bianca"
