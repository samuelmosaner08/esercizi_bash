#!/bin/bash


if [ $# -ne 2 ]; then
    echo "Usage: ./esercizio1.sh <nome> <cognome>"
else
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
        4) echo "hai scelto di uscire" ;;
        *)
            exit 0
            ;;
    esac
fi