#!/bin/bash

exit="s"
while [ $exit = 's' ]; do
    echo "--- REPORT SISTEMA ---"
    echo "[1] Nome utente e home directory"
    echo "[2] Directory corrente"
    echo "[3] Data e ora attuale"
    echo "[4] Versione del kernel"
    echo "[5] Elenco ricorsivo delle sottocartelle della home directory"

    read scelta

    case $scelta in
        1) echo "Utente: $USER — Home: $HOME" ;;
        2) echo "$(pwd)" ;;
        3) echo "$(date)" ;;
        4) echo "$(uname -r)" ;;
        5) echo "$(find ~ -type d)" ;;
        *)
            echo "valore inserito non valido"
            continue
            ;;
    esac

    echo "vuoi continuare?(s/n): "
    read exit
done