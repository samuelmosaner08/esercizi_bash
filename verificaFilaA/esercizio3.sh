#!/bin/bash

if [[ "$file" == *.txt ]]; then
    echo "Il file non è un .txt"
else
    echo "Inserisci il titolo del file"
    read titolo

    echo "Inserisci nome nuova cartella: "
    read nomeCartella

    mkdir $nomeCartella
    echo "creata cartella $nomeCartella"

    chmod 666 $nomeCartella
    echo "$(ls -ld $nomeCartella)"

    touch ciccio.txt
    echo "Creato file ciccio.txt"

    cp $1 ciccio.txt
    echo "copiato valori di $1 in ciccio.txt"

    echo "Righe in ciccio.txt: $(wc -l < ciccio.txt)"

    cp esercizio3.sh ciccio.sh
    echo "Comandi di esercizio3.sh copiati in ciccio.sh"

    chmod 777 ciccio.sh
    echo "Permessi ciccio.sh:"
    echo "$(ls -l ciccio.sh)"



    
fi

