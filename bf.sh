#!/bin/bash

# check if the user provided a file
if [ -z "$1" ]; then
    echo "please provide a .bf file"
    exit 1
else
    if [ ! -e "$1" ]; then
        echo "this file doesnt exist"
        exit 1
    fi
fi

while IFS= read -r line; do
    echo "$line"
done <"$1"
