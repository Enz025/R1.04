#!/bin/bash

# Calcule l'espace disque occupé par l'ensemble des fichiers réguliers
# passés en paramètre.

# On initialise la variable qui contiendra le total
total=0

# On vérifie qu'on a au moins un paramètre
if [ "$#" -eq 0 ]; then
    echo "Usage: $0 <liste_de_fichiers>"
    exit 1
fi

# On parcourt tous les paramètres
for fichier in "$*"
do
    # On vérifie que c'est un fichier régulier
    if [ -f "$fichier" ]; then
        # On récupère la taille en blocs avec "du" et on extrait le nombre avec "cut"
        taille=$(du "$fichier")
        # On ajoute cette taille au total
        total=$((total + taille))
    fi
done

echo "Espace total occupé : $total blocs."
