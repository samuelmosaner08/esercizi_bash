#!/bin/bash
exit="s"
while [ $exit = 's' ]; do

    echo "num 1: "
    read num1
    echo "num 2: "
    read num2
    echo "[1] Addizione"
    echo "[2] Sottrazione"
    echo "[3] Moltiplicazione"
    echo "[4] Divisione"
    echo "[5] MOD"
    echo "[6] Potenza"
    read scelta

    if [ $scelta -eq 1 ]; then
        risultato=$((num1+num2))
    elif [ $scelta -eq 2 ]; then
        risultato=$((num1-num2))
    elif [ $scelta -eq 3 ]; then
        risultato=$((num1*num2))
    elif [ $scelta -eq 4 ]; then
        risultato=$((num1/num2))
    elif [ $scelta -eq 5 ]; then
        risultato=$((num1%num2))
    elif [ $scelta -eq 6 ]; then
        risultato=$((num1**num2))
    else
        echo "Valore inserito non valido"
        continue
    fi
    
    echo "Risultato: $risultato"
    echo "Vuoi fare un altro calcolo?(s/n): "
    read exit
done