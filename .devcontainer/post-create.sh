#!/usr/bin/env bash
# Exécuté une fois, à la création du codespace : affiche les versions installées
manque=0
for c in "az version --query '\"azure-cli\"' -o tsv" "terraform version" "dotnet --version" "kubectl version --client" "helm version --short"; do
  printf '%-10s ' "${c%% *}"
  v=$(eval "$c" 2>/dev/null | sed -n 1p)
  echo "${v:-MANQUANT}"
  [ -n "$v" ] || manque=1
done
echo
[ "$manque" -eq 0 ] || { echo "Un outil manque : relancez avec Rebuild Container"; exit 1; }
echo "Prêt. Connexion à Azure : az login --use-device-code"
