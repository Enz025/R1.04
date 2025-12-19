#!/bin/bash

echo "Entrez un nom de fichier"
read fichier
# «N’existe pas» si aucun fichier de ce nom existe
if [ ! -e "$fichier" ] ; then
    echo "N'existe pas"

elif [ -f "$fichier" ] && [ -x "$fichier" ] ; then
    echo "Fichier exécutable "
    "$fichier"
#«Fichier vide» si le paramètre est un fichier vide
elif [ -f "$fichier" ] && [ ! -s "$fichier" ] ; then
    echo "Fichier vide"
#affiche le contenu si le paramètre est un fichier ordinaire non vide
elif [ -f "$fichier" ] ; then
    echo "Contenu du fichier :"
    cat "$fichier"
#liste les éléments contenus s’il s’agit d’un répertoire 
elif [ -d "$fichier" ] ; then
    echo "Contenu du répertoire :"
    ls "$fichier"

else
    echo "Autre type"
fi