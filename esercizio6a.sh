#!/bin/bash

echo ">num1: "
read num1
echo ">num2: "
read num2

if [ $num1 -gt $num2 ]; then
    echo "$num1 > $num2"
elif [ $num2 -gt $num1 ]; then
    echo "$num2 > $num1"
elif [ $num1 -eq $num2 ]; then
    echo "$num1 = $num2"
else
    echo "valori inseriti non validi"
fi