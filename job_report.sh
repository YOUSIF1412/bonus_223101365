#!/bin/bash
file="$1"
if [ -f "$file" ] && [ -r "$file" ]; then
    mkdir -p ~/bonus/report/
    touch ~/bonus/report/successful_users.txt
    cat "$file" | grep "OK" | awk '{print $1}' | sort | uniq > ~/bonus/report/successful_users.txt
    first=$(cat ~/bonus/report/successful_users.txt | wc -l)
    echo "Successful users: $first"
else
  echo "input file required."
fi
