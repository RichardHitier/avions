# Consignes pour les IA qui travaillent sur ce dépôt

## Le projet
Encyclopédie des avions, écrite par un père et son fils, avec l'aide d'IA.
En ligne : https://avions.co-libri.org/ — code : https://github.com/RichardHitier/avions

## Règle n°1 : c'est l'IA qui écrit le code
Les humains décrivent ce qu'ils veulent, l'IA écrit et commite.
Chaque commit porte une ligne qui nomme l'IA, par exemple :

    Co-Authored-By: Codex <noreply@openai.com>

## Comment c'est fait
- Site 100 % statique : HTML + CSS + un peu de JavaScript, sans framework
  ni étape de build. Ne pas en ajouter sans l'accord de Richard.
- Tout est pour l'instant dans `index.html`.
- Le texte du site est en français ; les noms de variables, de classes CSS
  et les commentaires du code sont en anglais.

## Voir le site avant de pousser
L'aperçu de référence est GitHub Pages (voir ci-dessous). Sur un ordinateur,
on peut aussi voir le site en local :

    python3 -m http.server 8000

puis ouvrir http://localhost:8000/ et vérifier que la page s'affiche bien.

Partout, même sans ordinateur, valider le HTML, sans erreur, avant chaque push :

    npx --yes html-validate index.html

GitHub lance le même contrôle (`check`) sur chaque pull request : s'il
échoue, impossible de fusionner dans `main`.

## Les branches et la mise en ligne
- `main` = production (https://avions.co-libri.org/). Elle est protégée :
  jamais de push direct, seulement des pull requests, et `check` doit passer.
- `dev` = aperçu. GitHub Pages la publie sur
  https://richardhitier.github.io/avions/ environ une minute après chaque push.
  Le numéro de version en bas de page n'y apparaît pas : c'est normal.
- Une pull request ne met rien en ligne ; seule la fusion dans `main` le fait.

Le circuit :
- Toujours travailler sur `dev`. Ne jamais pousser sur `main`.
- Au début de chaque session : se mettre à jour depuis `origin/dev`, puis
  y fusionner `origin/main` si `main` a avancé.
- Si la session est sur une branche à elle (par exemple `claude/…`),
  pousser le travail sur `dev` ; si c'est impossible, ouvrir une pull
  request vers `dev`.
- Petits commits, un sujet à la fois. Message : une ligne en anglais,
  50 caractères maximum, plus la ligne `Co-Authored-By`.
- Après chaque push sur `dev`, donner à l'humain le lien de l'aperçu et
  lui rappeler de forcer le rechargement (Ctrl+Maj+R).
- Pour mettre en ligne : seulement quand l'humain le demande, ouvrir une
  pull request `dev` → `main`. Titre et description courts, en français,
  qui disent ce qui change pour le lecteur du site.

## Ne pas toucher sans l'accord de Richard
- `AGENTS.md`, `deploy.sh`, `.github/workflows/`, `.gitignore`,
  `.htmlvalidate.json`
- les tags de version (`v0.1.0`…) : c'est Richard qui les pose.

## Contenu
- Faits vérifiables (dates, vitesses, constructeurs) : vérifier sur une
  source sérieuse, Wikipédia au minimum.
- Images : uniquement sous licence libre (Wikimedia Commons par exemple),
  avec l'auteur et la licence indiqués sous l'image.
- Jamais de secret (clé, mot de passe, jeton) dans le dépôt.
