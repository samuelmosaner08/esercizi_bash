#!/bin/bash

# Controlla se sono stati passati esattamente 2 parametri
if [ $# -ne 2 ]; then
    echo "Usage: ./calcolatrice.sh <numero1> <numero2>"
    exit 1
fi

num1=$1
num2=$2
contatore=0
risposta="s"

while [ $risposta = 's' ]; do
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
    contatore=$((contatore+1))
    echo "Vuoi fare un altro calcolo?(s/n): "
    read risposta
done

echo "Numero di operazioni eseguite: $contatore"