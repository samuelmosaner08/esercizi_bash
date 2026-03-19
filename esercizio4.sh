#!/bin/bash

num=$((RANDOM % 100 + 1))
tentativi=15
exit="s"

while [ $tentativi -ne 0 ]; do
    echo "TENTATIVI RIMASTI: $tentativi"
    echo "Indovina numero tra 1 e 100: "
    read risposta

    if (( risposta < num - 20)); then
        echo "troppo basso"
        tentativi=$((tentativi - 1))
    elif (( risposta > $num + 20)); then
        echo "troppo alto"
        tentativi=$((tentativi - 1))
    elif [ $risposta -lt $num ]; then
        echo "vicino, però ancora troppo basso"
        tentativi=$((tentativi - 1))
    elif [ $risposta -gt $num ]; then
        echo "vicino, però ancora troppo alto"
        tentativi=$((tentativi - 1))
    elif [ $risposta -eq $num ]; then
        echo "NUMERO TROVATO!!!"
        break
    else 
        echo "VALORE INSERITO NON VALIDO"
        continue
    fi
done


    


