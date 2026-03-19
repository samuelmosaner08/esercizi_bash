#!/bin/bash
parola=$1
if [ $1 = "INFORMATICA" ] || [ $1 = "informatica" ]; then
    echo "hai digitato ${parola,,}"
elif [ $1 = "SISTEMI" ] || [ $1 = "sistemi" ]; then
    echo "hai digitato ${parola,,}"
elif [ $# -gt 1 ]; then
    echo "Errore. Devi passare un parametro. Digita sistemi o informatica"
elif [ $1 != "SISTEMI" ] || [ $1 != "INFORMATICA" ]; then
    echo "Errore: digita sistemi o informatica"
fi
