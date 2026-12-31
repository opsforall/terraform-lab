# Terraform Lab

Environnement Azure et Terraform prêt à l'emploi dans GitHub Codespaces, pour les TP et formations.

Contenu : Azure CLI, Terraform, .NET 10, kubectl, Helm, GitHub CLI. Le dossier `app` contient la page .NET déployée pendant les labs.

## Démarrer

1. Cliquer sur **Use this template** → **Create a new repository**. Choisir **Private** : ce dépôt décrira votre infrastructure.
2. Dans votre dépôt : **Code** → **Codespaces** → **Create codespace on main** (machine 2 cœurs).
3. Attendre le message `Prêt.` (quelques minutes la première fois), puis se connecter :

```bash
az login --use-device-code
```

4. À la racine du dépôt, remplacez `raihane4821` par votre identifiant de formation. Le groupe `rg-<nom>-tf` doit déjà exister.

```bash
source setup.sh raihane4821
mkdir -p infra
cd infra
```

## Ce qui ne va jamais dans Git

Le state de Terraform (`*.tfstate`), les plans et les mots de passe. Le `.gitignore` exclut le state, les plans et `secrets.tfvars`. `terraform.tfvars` est envoyé dans Git : n'y mettez jamais de mot de passe.

## Quota

Votre compte GitHub gratuit donne 120 heures-cœur par mois, soit 60 h sur une machine 2 cœurs.
Arrêtez le codespace à la fin de chaque séance et supprimez ceux que vous n'utilisez plus.
