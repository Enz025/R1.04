#!/bin/bash
set -x #permet le débogage 
echo "Entrez un nom de fichier"
read nomfichier
if [ ! -e "$nomfichier" ] ; then
  echo "Le fichier $nomfichier n'esxiste pas "
else
  echo "Le fichier $nomfichier existe déjà"
  chmod go-rwx $nomfichier
  echo "Les droits ont été modifiés pour $nomfichier"
fi
