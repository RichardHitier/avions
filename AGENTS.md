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

    python3 -m http.server 8000

puis ouvrir http://localhost:8000/ et vérifier que la page s'affiche bien.

Puis valider le HTML, sans erreur, avant chaque push :

    npx --yes html-validate index.html

GitHub lance le même contrôle : s'il échoue, rien n'est mis en ligne.

## Pousser = mettre en ligne
Un push sur `main` est en ligne moins d'une minute après
(`.github/workflows/deploy.yml`). Donc :
- vérifier en local avant chaque push ;
- petits commits, un sujet à la fois ;
- message de commit : une ligne en anglais, 50 caractères maximum,
  plus la ligne `Co-Authored-By`.

## Ne pas toucher sans l'accord de Richard
- `deploy.sh`, `.github/workflows/`, `.gitignore`, `.htmlvalidate.json`
- les tags de version (`v0.1.0`…) : c'est Richard qui les pose.

## Contenu
- Faits vérifiables (dates, vitesses, constructeurs) : vérifier sur une
  source sérieuse, Wikipédia au minimum.
- Images : uniquement sous licence libre (Wikimedia Commons par exemple),
  avec l'auteur et la licence indiqués sous l'image.
- Jamais de secret (clé, mot de passe, jeton) dans le dépôt.
