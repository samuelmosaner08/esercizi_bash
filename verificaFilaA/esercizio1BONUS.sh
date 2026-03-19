#!/bin/bash


if [ $# -ne 2 ]; then
    echo "Usage: ./esercizio1.sh <nome> <cognome>"
else
    scelta="n"
    while [ $scelta != 's' ]; do
        echo "Esercizio 1: Benvenuto $1 $2, cosa vui fare: "
        echo "1)Visualizzare la cartella corrente"
        echo "2)Visualizzare i file (anche quelli nascosti) della directory corrente"
        echo "3)Creare una cartella vuota con nome a scelta nella directory corrente"
        read scelta

        case $scelta in
            1) echo "$(pwd)" ;;
            2) echo "$(ls -a)" ;;
            3) echo "nome cartella: "
            read nCartella
            mkdir $nCartella ;;
            *)
                echo "valore inserito non valido"
                ;;
        esac

        echo "Vuoi uscire(s/n): "
        read scelta
    done
fi