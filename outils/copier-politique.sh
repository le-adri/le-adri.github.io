#!/bin/bash
# Recopie la politique de confidentialité du jeu dans ce site.
# La source est dans le dépôt du jeu : galaxy-idle/docs/politique-de-confidentialite.html.
# Ce fichier-là n'a ni <!DOCTYPE>, ni <head>, ni <body> (il est fait pour la page
# Claude) : ce script les ajoute autour, pour que GitHub Pages serve une vraie page.
#
# Utilisation : bash outils/copier-politique.sh ../galaxy-idle/docs/politique-de-confidentialite.html
set -e
SOURCE="${1:?Donne le chemin de docs/politique-de-confidentialite.html du jeu}"
CIBLE="$(dirname "$0")/../politique-de-confidentialite.html"
{
  echo '<!DOCTYPE html>'
  echo '<html lang="fr">'
  echo '<head>'
  echo '<meta charset="utf-8">'
  echo '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">'
  echo '<link rel="icon" href="logo.webp">'
  # La ligne <title> et le <style> viennent de la source ; la balise propre à Claude est retirée
  sed -n '1,/<\/style>/p' "$SOURCE" | grep -v 'name="claude:'
  echo '</head>'
  echo '<body style="margin: 0">'
  sed '1,/<\/style>/d' "$SOURCE"
  echo '</body>'
  echo '</html>'
} > "$CIBLE"
echo "Politique recopiée dans $CIBLE"
