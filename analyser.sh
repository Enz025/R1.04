#!/bin/bash
echo "Entrez un nom de fichier"
read fichier
if [ -f "$fichier" ] ; then
    echo "Fichier exécutable "
    "$fichier"
else
    echo "ce n'est pas un fichier régulier exécutable"
fi
#pas sur celui la 

    case nature "$fichier" in
        *.sh) echo "C'est un fichier shell ";;
        *.py) echo "C'est un fichier python";;
        *.java) echo "C'est un fichier java";;
        *.txt) echo "C'est un fichier texte";;
        *.js) echo "C'est un fichier java scrip";;
        *) echo "Tout autre extension" 
    esac

