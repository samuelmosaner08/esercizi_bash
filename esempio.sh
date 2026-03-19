#!/bin/bash

#stampa base
echo "PRIMO SCRIPT IN BASH"
#ATTENZIONE!!! quando utilizzate un comando in una stampa
#è necessario utilizzare i doppi apici.
#Se si usano i singoli apici, il testo dell'echo non viene
#interpretato e viene scritto così com'è
echo "giornata di oggi $(date)"
#Esempio sbagliato
echo 'giornata di oggi $(date)'

#dichiarazione base delle variabili
#per eseguire un comando di linux in uno script in bash 
#va racchiuso tra parentesi tonde e va messo prima il $
#ATTENZIONE!!! NON VANNO MESSI SPAZI ATTORNO ALL'UGUALE
#NON scrivete ad esempio username = $(whoami)
username=$(whoami)
dir_corrente=$(pwd)

#stampa delle variabili
#per stampare il valore delle variabili va scritto il nome della 
#variabile con il $ davanti
echo "Utente connesso: $username"
echo "cartella corrente: $dir_corrente" 

#presa di un valore in input dall'utente

echo "Inserisci il tuo nome: "
#legge da input quello che scrive l'utente e lo salva nella variabile
#nome che viene creata al momento

read nome
echo "Benvenuto $nome!"

#operazioni aritmetiche di base

numero1=10
numero2=10

#$(()) viene usato per le operazioni aritmetiche
somma=$((numero1+numero2))
sottrazione=$((numero1-numero2))
moltiplicazione=$((numero1*numero2))
divisione=$((numero1/numero2))

echo "Somma tra $numero1 e $numero2: $somma"
echo "Sottrazione tra $numero1 e $numero2: $sottrazione"
echo "Moltiplicazione tra $numero1 e $numero2: $moltiplicazione"
echo "Divisione tra $numero1 e $numero2: $divisione"

#ATTENZIONE!!! TRA LE PARENTESI QUADRE E L'OPERAZIONE/I DI CONFRONTO
#VANNO MESSI DEGLI SPAZI. E' IMPORTANTE L'IDENTAZIONE
#Per i numeri non si usano i soliti simboli < > = .... ma si usano i seguenti operatori:
# -eq --> uguale
# -ne --> diverso
# -lt --> minore di
# -gt --> maggiore di
# -le --> minore o uguale
# -ge --> maggiore o uguale

#Per le stringhe si usano i seguenti operatori: 
# =  --> confronto normale
# == --> stessa cosa di =
# != --> diverso
# \< --> minore in ordine alfabetico
# \> --> maggiore in ordine alfabetico
# -z --> stringa vuota
# -n --> stringa non vuota

# [ ] non sono delle vere e proprie parentesi, ma sono un comando. Si possono usare anche senza dover
#fare un if
if [ $numero1 -lt $numero2 ]; then
    echo "Il primo numero e' minore del secondo"
elif [ $numero1 -gt $numero2 ]; then
    echo "Il primo numero e' maggiore del secondo"
else
    echo "I due numeri sono uguali"
fi

#operatori per il controllo di un file
# -f controlla se esiste un file
# -d controlla se esiste una directory
# -e controlla se esiste qualsiasi tipo di file/directory
# -r controlla se il file è leggibile
# -w controlla se il file è scrivibile
# -x controlla se il file è eseguibile

#il -e dopo echo serve per far interprentare i caratteri speciali (\n, \t ...)
#al posto di farli stampare così come sono
echo -e "\n--- ESEMPIO IF CON CONTROLLO FILE ---"
if [ -f "/etc/passwd" ]; then
    echo "Il file /etc/passwd esiste"
    if [ -r "/etc/passwd" ]; then
        echo "ed è leggibile"
    else 
        echo "ma non è leggibile"
    fi
else
    echo "Il file /etc/passwd non esiste"
fi

#ESEMPIO IF CON OPERATORI LOGICI
# && --> AND
# || --> OR 
# ! -->  NOT 

echo -e "\n--- ESEMPIO IF CON OPERATORI LOGICI ---"
#il -p consente di inserire un "prompt prima della lettura del dato da input"
#se non lo avessi messo avrei dovuto prima fare un echo inserendo il messaggio
#e successivamente fare read eta
read -p "Inserisci la tua età: " eta
read -p "Hai la patente? (s/n): " patente

#ATTENZIONE!!! per confrontare stringhe si usano le virgolette intorno alla variabile
if [ "$patente" = "s" ] && [ $eta -ge 18 ]; then
    echo "Puoi guidare l'auto"
elif [ "$patente" = "s" ] && [ $eta -lt 18 ]; then
    echo "Hai la patente ma non sei maggiorenne?"
elif [ "$patente" = "n" ] || [ $eta -lt 18 ]; then
    echo "Non puoi guidare"
else
    echo "Risposta non riconosciuta"
fi


#Ciclo for
#Il ciclo for itera su una lista di elementi
#Ogni elemento viene assegnato alla variabile temporanea (che in questo caso è frutto)

echo -e "\n--- ESEMPIO 1 DI FOR (lista di valori) ---"
echo "Lista della frutta:"

for frutto in mela banana arancia fragola kiwi; do
    echo "Frutto: $frutto"
done

#Ciclo for con i numeri

echo -e "\n--- ESEMPIO 2 DI FOR (range numerico) ---"
echo "Conto alla rovescia:"
#sintassi simile a python
#la sintassi dentro le { } è la seguente: {inizio..fine..incremento/decremento}
for i in {10..1}; do
    echo "$i..."
done
echo "CONTO ALLA ROVESCIA COMPLETATO!"

for i in {1..10..2}; do
    echo "$i..."
done
echo "FINE DELLA STAMPA DEI NUMERI DISPARI"
for ((i=1; i<=10;i+=2)); do
    echo "$i..."
done

echo "FINE DELLA STAMPA DEI NUMERI DISPARI CON SINTASSI 'NORMALE'n"

#Ciclo for per elaborare i file
echo -e "\n--- ESEMPIO BONUS FOR (elaborazione file) ---"
echo "Elencando i file nella directory corrente:"
#per ogni file nella directory corrente
for file in *; do
#se il file esiste
    if [ -f "$file" ]; then
    #stampa il file
        echo "- File: $file"
    #se è una directory
    elif [ -d "$file" ]; then
    #stampa la directory
        echo "- Directory: $file/"
    fi
done

#Ciclo while con i numeri

echo -e "\n--- ESEMPIO 1 DI WHILE (contatore) ---"
contatore=1
echo "Conto da 1 a 5:"
while [ $contatore -le 5 ]; do
    echo "Numero: $contatore"
    #incrementa il contatore di 1
    contatore=$((contatore + 1))  
done

#Ciclo while con input dell'utente
#Questo ciclo continua finché l'utente non inserisce "quit"

echo -e "\n--- ESEMPIO 2 DI WHILE (input utente) ---"
echo "Inserisci nomi (scrivi 'quit' per uscire):"
input=""
while [ "$input" != "quit" ]; do
    read -p "> " input
    if [ "$input" != "quit" ]; then
        echo "Hai inserito: $input"
    fi
done
echo "Uscita dal ciclo while"

#Quando si esegue uno script, si possono passare dei parametri:
# ./esempio.sh param1 param2 param3
# Questi parametri sono accessibili tramite variabili speciali:
# $0 --> nome dello script
# $1 --> primo parametro
# $2 --> secondo parametro
# $3 --> terzo parametro
# ...
# $# --> numero di parametri passati
# $@ --> tutti i parametri come lista separata
# $* --> tutti i parametri come singola stringa

echo -e "\n--- PARAMETRI PASSATI ALLO SCRIPT ---"
echo "Nome dello script: $0"
echo "Numero di parametri passati: $#"

#Controlla se sono stati passati parametri
if [ $# -eq 0 ]; then
    echo "Nessun parametro passato allo script"
    echo "Esempio di utilizzo: $0 nome file1 file2"
elif [ $# -eq 1 ]; then
    echo "Passato 1 parametro:"
    echo "Parametro 1: $1"
elif [ $# -eq 2 ]; then
    echo "Passati 2 parametri:"
    echo "Parametro 1: $1"
    echo "Parametro 2: $2"
else
    echo "Passati $# parametri:"
    
   
    #Posso utilizzare un ciclo for per processare tutti i parametri
    echo "Elenco di tutti i parametri:"
    i=1
    for param in "$@"; do
        echo "  Parametro $i: $param"
        i=$((i + 1))
    done
fi

#ESEMPIO PRATICO: VERIFICA ESISTENZA FILE PASSATI COME PARAMETRI
echo -e "\n--- VERIFICA FILE PASSATI COME PARAMETRI ---"
if [ $# -gt 0 ]; then
    for fileparam in "$@"; do
        if [ -e "$fileparam" ]; then
            if [ -f "$fileparam" ]; then
                echo "$fileparam è un file"
            elif [ -d "$fileparam" ]; then
                echo " $fileparam è una directory"
            else
                echo " $fileparam esiste (ma non è file/dir normale)"
            fi
        else
            echo "$fileparam NON esiste"
        fi
    done
fi

echo -e "\n--- SCRIPT TERMINATO ---"
echo "Script eseguito con successo!"
exit 0  #codice di uscita 0 significa "successo"