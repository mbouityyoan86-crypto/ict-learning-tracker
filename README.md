# ICT Learning Tracker

Application web personnelle avec connexion e-mail/mot de passe et sauvegarde cloud via Supabase.

## Ce qu'il faut préparer
- Un compte GitHub
- Un compte Vercel
- Un compte Supabase (offre gratuite disponible)

## 1. Créer la base Supabase
1. Ouvre https://supabase.com et crée un projet.
2. Dans le projet, ouvre **SQL Editor** puis **New query**.
3. Copie tout le contenu de `supabase.sql`, colle-le dans l'éditeur et clique **Run**.
4. Dans **Project Settings > API**, copie le **Project URL** et la clé **anon / publishable** (ne copie jamais la clé `service_role`).

## 2. Configurer l'application
1. Ouvre `config.js`.
2. Remplace `COLLE_ICI_URL_SUPABASE` par ton Project URL.
3. Remplace `COLLE_ICI_CLE_ANON_SUPABASE` par la clé anon/publishable.
4. Enregistre le fichier.

## 3. Publier sur GitHub
1. Crée un nouveau dépôt GitHub nommé `ict-learning-tracker`.
2. Choisis **Add file > Upload files**.
3. Envoie les fichiers de ce dossier (index.html, style.css, app.js, config.js, supabase.sql).
4. Clique **Commit changes**.

## 4. Déployer sur Vercel
1. Dans Vercel, clique **Add New > Project**.
2. Importe le dépôt `ict-learning-tracker`.
3. Garde les paramètres par défaut et clique **Deploy**.
4. Vercel fournit une adresse `....vercel.app`.

## 5. Important : confirmer les e-mails
Dans Supabase > Authentication > URL Configuration, ajoute l'adresse Vercel comme **Site URL** et dans **Redirect URLs** (par ex. `https://ton-site.vercel.app/**`). Pour un premier test, crée ton compte depuis le site et confirme l'e-mail si Supabase le demande.

## Utilisation
- Crée un compte depuis la page d'accueil.
- Ajoute tes vidéos YouTube et coche celles terminées.
- Mets à jour les statuts des concepts.
- Enregistre tes exercices et tes notes.
- Tes données sont liées à ton compte et se synchronisent entre appareils.

## Sécurité
La clé anon/publishable est destinée à être utilisée dans le navigateur. Ne mets jamais une clé `service_role`, un mot de passe Supabase ou un secret privé dans `config.js`. La sécurité des lignes est appliquée par les politiques RLS du script SQL.
