#!/usr/bin/env bash
# Exécuté une fois, à la création du codespace : affiche les versions installées
for c in "az version --query '\"azure-cli\"' -o tsv" "terraform version" "dotnet --version" "kubectl version --client" "helm version --short"; do
  printf '%-10s ' "${c%% *}"
  eval "$c" 2>/dev/null | head -1
done
echo
echo "Prêt. Connexion à Azure : az login --use-device-code"
