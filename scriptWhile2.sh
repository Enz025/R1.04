#!/bin/bash

rep=""

while true
do
    echo "Voulez-vous quitter le script ? (oui / non)"
    read rep

    if [ "$rep" = "oui" ]; then
        echo "Fin du script"
        exit 0
    fi

    if [ "$rep" = "non" ]; then
        sleep 5
    else
        echo "Réponse invalide"
    fi
done