# Mes heures : mise en ligne (GitHub + Supabase + Netlify)

Fichiers du projet : `index.html`, `config.js`, `supabase.sql`, `LISEZMOI.md`. Aucun zip, aucune installation.
Les intitulés des menus Supabase, GitHub et Netlify peuvent varier légèrement.

## 1. Supabase (la base de données)

1. Créez un projet sur supabase.com (ou réutilisez celui de vos autres applis).
2. Menu **SQL Editor** > nouvelle requête > collez le contenu de `supabase.sql` > **Run**.
3. Menu **Authentication > Users** > **Add user** : saisissez votre e-mail et un mot de passe, en cochant la confirmation automatique de l’e-mail. C’est avec eux que vous vous connecterez à l’appli.
4. Dans les réglages d’authentification, **désactivez les inscriptions libres** (« Allow new users to sign up »), pour que personne d’autre ne puisse créer de compte.
5. Menu **Project Settings > API** : notez l’**URL du projet** et la clé **anon / publishable**.

## 2. Compléter `config.js`

Remplacez les deux valeurs par l’URL et la clé notées à l’étape 1. Vous pouvez le faire directement sur GitHub (étape 3) avec le crayon d’édition du fichier.

## 3. GitHub

1. Créez un dépôt (privé possible), par exemple `mes-heures`.
2. **Add file > Upload files** : glissez les 4 fichiers ensemble, puis **Commit changes**.

## 4. Netlify

1. Allez sur netlify.com, créez un compte avec **Sign up with GitHub** et autorisez la connexion.
2. **Add new site > Import an existing project > Deploy with GitHub**.
3. Si votre dépôt n'apparaît pas : cliquez sur **Configure the Netlify app on GitHub**, donnez accès à votre dépôt (« Only select repositories »), puis revenez et rechargez.
4. Choisissez le dépôt. Laissez vide la commande de build. Pour le dossier à publier (*Publish directory*), laissez vide, ou mettez un point `.` si Netlify l'exige.
5. **Deploy**. Netlify donne une adresse du type `nom.netlify.app` : mettez-la en favori ou sur l'écran d'accueil du téléphone.

Chaque modification d'un fichier dans GitHub redéploie le site automatiquement.

## 5. Récupérer vos anciennes données

1. Dans l’ancienne version : « Sauvegarde / restauration » > **Copier**.
2. Sur le nouveau site, connectez-vous, ouvrez « Exporter / importer une sauvegarde », collez le texte dans la zone, puis **Importer** et **Confirmer**.

L’import ajoute ou met à jour les entrées, il ne supprime rien. Il peut être refait sans créer de doublons.

## À savoir

- Les données sont dans Supabase : elles se retrouvent sur tous vos appareils et ne dépendent plus du navigateur.
- Il faut une connexion internet pour ajouter ou consulter des heures (pas de mode hors ligne).
- Avec l’offre gratuite de Supabase, un projet peut être mis en pause après une période sans utilisation : il se réactive depuis le tableau de bord.
- Pensez à faire une copie de secours de temps en temps avec le bouton **Copier**.
