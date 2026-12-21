#!/bin/bash

# check if the user provided a file
if [[ -z "$1" ]]; then
    echo "please provide a .bf file"
    exit 1
else
    if [[ ! -e "$1" ]]; then
        echo "this file doesnt exist"
        exit 1
    fi
fi

# main loop
while IFS= read -r line; do
    #echo "$line"
    for ((i = 0; i < ${#line}; i++)); do
        Char="${line:$i:1}"

        case "$Char" in
        '#' | '>' | '<' | '+' | '-' | '[' | ']' | '.' | ',') printf "$Char" ;;
        esac
    done
done <"$1"
