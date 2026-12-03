#!/bin/bash

# check_ip NUME IP SERVER_DNS
# Verifica daca SERVER_DNS asociaza NUME cu IP. Intoarce 0 daca da, 1 daca nu.
check_ip() {
  local name="$1"
  local ip="$2"
  local dns="$3"
  local found

  found=$(nslookup "$name" "$dns" 2>/dev/null | awk '/^Name:/{f=1} f && /^Address:/{print $2}')

  if echo "$found" | grep -qxF "$ip"; then
    return 0
  else
    return 1
  fi
}

DNS_SERVER="8.8.8.8"

cat /etc/hosts | while read ip name rest
do
  case "$ip" in
    ""|\#*) continue ;;
  esac
  case "$ip" in
    *:*) continue ;;
  esac

  if ! check_ip "$name" "$ip" "$DNS_SERVER"; then
    echo "Bogus IP for $name in /etc/hosts!"
  fi
done
echo "Script modificat de Iza"
exit 0
