#!/bin/bash
# 0 paramètre → afficher contenu répertoire courant
if [ $# -eq 0 ]; then
    echo -e "\t Le contenu du répertoire courant"
    ls -l
    exit 0
fi

# Plus de 2 paramètres → erreur
if [ $# -gt 2 ]; then
    echo -e "\tErreur il y trop de paramètres (Max = 2)"
    exit 1
fi

# 1 paramètre
if [ $# -eq 1 ]; then
    if [ -f "$1" ]; then
        echo -e "\t Le contenu du fichier $1"
        cat "$1"
    elif [ -d "$1" ]; then
        echo -e "\t Le contenu du répertoire $1"
        ls -l "$1"
    else
        echo -e "\t Erreur $1 n existe pas"
    fi
    exit 0
fi

# 2 paramètres
if [ $# -eq 2 ]; then

    # 1er doit être fichier
    if [ ! -f "$1" ]; then
        echo -e "\t Erreur : $1 doit être un fichier"
        exit 1
    fi

    # 2ème ne doit PAS être un fichier existant
    if [ -f "$2" ]; then
        echo -e "\t Erreur : $2 ne doit pas être un fichier"
        exit 1
    fi

    # Cas où le 2ème est un répertoire → copie dedans
    if [ -d "$2" ]; then
        cp "$1" "$2"
        echo -e "\t Le fichier $1 est copier dans $2"
        exit 0
    fi

    # Cas normal : fichier n'existe pas → copier
    if [ ! -e "$2" ]; then
        cp "$1" "$2"
        echo -e "\t Le fichier $1 est copier dans $2"
        exit 0
    fi
fi

