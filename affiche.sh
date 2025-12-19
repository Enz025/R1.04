#!/bin/bash

# Script qui affiche le contenu de fichiers passés en paramètre page par page.

# 1. Vérifier qu'il y a au moins un paramètre.
if [ "$#" -eq 0 ]; then
  echo "Erreur : Vous devez fournir au moins un nom de fichier en paramètre."
  exit 1
fi

for nom_fichier in "$*"; do
  # 3. Vérifier que le fichier existe.
  if [ -e "$nom_fichier" ]; then
    # 4. Si oui, vérifier si c'est un fichier régulier.
    if [ -f "$nom_fichier" ]; then
      # Affiche le contenu page par page.
      less "$nom_fichier"
    else
      # 5. Sinon, afficher une erreur.
      echo "Erreur : '$nom_fichier' n'est pas un fichier ordinaire (c'est peut-être un dossier)."
    fi
  else
    # Si le fichier n'existe pas.
    echo "Erreur : Le fichier '$nom_fichier' n'existe pas."
  fi
done

exit 0
