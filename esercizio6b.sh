#!/bin/bash
if [ $# -ne 2 ]; then
    echo "inserisci 2 parametri"
fi

if [ $1 -gt $2 ]; then
    echo "$1 > $2"
elif [ $2 -gt $1 ]; then
    echo "$2 > $1"
elif [ $1 -eq $2 ]; then
    echo "$1 = $2"
else
    echo "valori inseriti non validi"
fi