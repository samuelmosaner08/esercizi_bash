#!/bin/bash
num=0
exit="n"
while [ $exit != 'q' ]; do
    while [ $num -lt 1 ] || [ $num -gt 10 ]; do
        echo "Inserisci numero compreso tra 1 e 10:"
        read num
        if [ $num -lt 1 ] || [ $num -gt 10 ]; then
            echo "Valore non valido"
        else
            echo "Valore valido"
        fi
    done
    risultato=$((num*2))
    echo "Risultato: $risultato"
    num=0
    echo "Premi un tasto per continuare, 'q' per uscire:"
    read exit
    exit=${exit:-n}
done

