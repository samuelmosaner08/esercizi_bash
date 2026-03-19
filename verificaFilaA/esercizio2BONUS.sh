#!/bin/bash

sommaDispari=0
prodotto=1
countDispari=0

echo "Inserisci soglia: "
read soglia

for (( i = 1; i < $# + 1; i++ )); do
    parametro=${!i}
    if (( $parametro % 2 != 0 )); then
        sommaDispari=$(( sommaDispari + parametro ))
        countDispari=$(( countDispari + 1))
    fi
done

for (( i = 1; i < $# + 1; i++ )); do
    parametro=${!i}
    if [ $parametro -gt $soglia ]; then
        prodotto=$(( prodotto * parametro ))
    fi
done

echo "Numeri inferiori a $soglia:"
for (( i = 1; i < $# + 1; i++ )); do
    parametro=${!i}
    if [ $parametro -lt $soglia ]; then
        echo "$parametro"
    fi
done


echo "Somma parametri dispari: $sommaDispari"
echo "Prodotto parametri sopra $soglia: $prodotto"
echo "Numero parametri dispari: $countDispari"
