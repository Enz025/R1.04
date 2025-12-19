#!/bin/bash
set -x

echo "Entrez votre note de CC1 (sur 10) :"
read cc1
echo "La note cc1 vaut $cc1"

echo "Entrez votre note de CC2 (sur 10) :"
read cc2
echo "La note cc2 vaut $cc2"

((moyenne = (cc1 + cc2) / 2))
echo "La moyenne provisoire est : $moyenne"