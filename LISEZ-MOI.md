# Le site de Galaxy Idle

Ce dépôt est servi par GitHub Pages à l'adresse https://le-adri.github.io/ (dépôt **public** : il ne contient que ces pages, pas le code du jeu, qui reste dans le dépôt privé `galaxy-idle`).

Il existe pour l'écran de consentement de Google Cloud (Google Auth Platform → Branding), qui demande une page d'accueil et une politique de confidentialité sur un domaine qui appartient au développeur (décembre 2026, version 1.25 et ses classements Google Play Jeux).

- `index.html` : la page d'accueil (français et anglais), avec le lien vers le Play Store.
- `politique-de-confidentialite.html` : une **copie** de `galaxy-idle/docs/politique-de-confidentialite.html`. Quand la politique change dans le jeu, la recopier : `bash outils/copier-politique.sh <chemin vers galaxy-idle>/docs/politique-de-confidentialite.html`, puis pousser.
- `suppression-des-donnees.html` : comment supprimer ses données (la partie sur le téléphone, les classements chez Google Play Jeux), en français et en anglais ; c'est l'« URL de suppression des données » du formulaire « Sécurité des données » de la Play Console (10 décembre 2026).
- `logo.webp` : le logo du jeu (copie de `galaxy-idle/www/logo.webp`).
- `.nojekyll` : GitHub Pages sert les fichiers tels quels.
- `app-ads.txt` (20 décembre 2026, version 1.35 et ses publicités) : la ligne donnée par Google AdMob (Applications → « Configurez un fichier app-ads.txt »), qui dit que seul le compte AdMob de l'auteur vend des pubs dans Galaxy Idle. AdMob la lit à la racine du site indiqué dans la fiche du Play Store (`https://le-adri.github.io/`) : ne pas la déplacer ni la renommer. L'identifiant `pub-…` n'est pas un secret, il est public par nature.
- Le fichier de vérification de Google Search Console (`google….html`), s'il est là, ne doit pas être supprimé : il prouve à Google que le domaine `le-adri.github.io` appartient à l'auteur.
