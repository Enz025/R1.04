#!/bin/bash
set -x   # mode débogage

# Vérifier que l'utilisateur a saisi un paramètre
if [ -z "$1" ] ; then
    echo "Erreur : vous devez fournir un nom de fichier en paramètre."
    echo "Usage : ./proteger.sh <nom_du_fichier>"
    exit 1
fi

nomfichier="$1"

# Vérifier l'existence du fichier
if [ ! -e "$nomfichier" ] ; then
    echo "Le fichier $nomfichier n'existe pas"
else
    echo "Le fichier $nomfichier existe déjà"
    chmod go-rwx "$nomfichier"
    echo "Les droits ont été modifiés pour $nomfichier"
fi