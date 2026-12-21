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

declare -a Memory
declare -a LoopStack
Pointer=0
ProgrammPointer=0
Programm=()

# TODO: make a map for loops

op_right() {
    ((Pointer += 1))
    if ((Pointer >= ${#Memory[@]})); then
        Memory[Pointer]=0
    fi
}
op_left() {
    ((Pointer -= 1))
    if ((Pointer <= 0)); then
        echo "pointer underflow" >&2
        exit 1
    fi
}

op_plus() {
    ((Memory[Pointer] += 1))
}
op_minus() {
    ((Memory[Pointer] -= 1))
}
op_loop_start() {
    if [[${Memory[Pointer]}]]; do {
        LoopStack+=("$ProgrammPointer")
    }
}
op_loop_end() {
    ProgrammPointer=${LoopStack[-1]}
    unset 'LoopStack[-1]'
    echo "loop end"
}
op_write() {
    echo ${Memory[Pointer]}
}
op_read() {
    echo "read"
}
op() {
    echo "$1"
    case "$1" in
    '>') op_right ;;
    '<') op_left ;;
    '+') op_plus ;;
    '-') op_minus ;;
    '[') op_loop_start ;;
    ']') op_loop_end ;;
    '.') op_write ;;
    ',') op_read ;;
    esac
}

# filter the programm
while IFS= read -r line; do
    #echo "$line"
    for ((i = 0; i < ${#line}; i++)); do
        Char="${line:$i:1}"

        case "$Char" in
        '#') break ;;
        '>' | '<' | '+' | '-' | '[' | ']' | '.' | ',')
            Programm+=($Char)
            #echo $Char
            ;;
        esac
    done
done <"$1"

echo "Programm:"
printf '%s' "${Programm[@]}"
echo

while ((ProgrammPointer < ${#Programm[@]})); do
    op ${Programm[i]}
    ((ProgrammPointer++))
done
