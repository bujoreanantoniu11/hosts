#!/bin/bash

cat /etc/hosts | while read ip name rest
do
  case "$ip" in
    ""|\#*) continue ;;
  esac
  case "$ip" in
    *:*) continue ;;
  esac

  found=$(nslookup "$name" 8.8.8.8 2>/dev/null | awk '/^Name:/{f=1} f && /^Address:/{print $2}')

  if ! echo "$found" | grep -qxF "$ip"; then
    echo "Bogus IP for $name in /etc/hosts!"
  fi
done
exit 0
