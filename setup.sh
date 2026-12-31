#!/usr/bin/env bash
# À lancer dans le terminal Bash du Codespace avec source setup.sh votrenom
if [[ "$0" == "$BASH_SOURCE" ]]; then
    echo "Utilisez source setup.sh votrenom" >&2
    exit 1
fi

_formation_azure_setup() {
    local nom=${1-} sub region config="$HOME/.formation-azure" tmp
    if [[ $# != 1 || ! $nom =~ ^[a-z][a-z0-9]{0,14}$ ]]; then
        echo "Utilisez votre identifiant, par exemple source setup.sh raihane4821" >&2
        return 1
    fi
    if ! sub=$(az account show --query id -o tsv) || [[ -z $sub ]]; then
        echo "Connectez-vous avec az login --use-device-code puis réessayez." >&2
        return 1
    fi
    if ! region=$(az group show --subscription "$sub" -n "rg-$nom-tf" --query location -o tsv) || [[ -z $region ]]; then
        echo "Groupe rg-$nom-tf inaccessible. Vérifiez votre identifiant et votre compte Azure." >&2
        return 1
    fi
    tmp=$(mktemp "$config.XXXXXX") || return 1
    if ! printf 'export NOM=%q\nexport REGION=%q\nexport ARM_SUBSCRIPTION_ID=%q\n' "$nom" "$region" "$sub" > "$tmp" || ! mv -- "$tmp" "$config"; then
        rm -f -- "$tmp"
        return 1
    fi
    if ! grep -qxF 'source ~/.formation-azure' "$HOME/.bashrc" 2>/dev/null; then
        printf '\nsource ~/.formation-azure\n' >> "$HOME/.bashrc" || return 1
    fi
    source "$config" || return 1
    echo "Prêt pour Terraform et AKS : $NOM ($REGION)"
}

if _formation_azure_setup "$@"; then
    unset -f _formation_azure_setup
else
    unset -f _formation_azure_setup
    return 1
fi
