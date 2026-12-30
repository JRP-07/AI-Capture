#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
install_dir="$HOME/.local/bin"

mkdir -p "$install_dir"
install -m 755 "$repo_dir/bin/captura-api" "$install_dir/captura-api"

printf 'Se instaló captura-api en %s\n' "$install_dir"
printf 'Necesita una clave de Gemini en ~/.config/captura/gemini_key.\n'

case ":${PATH}:" in
    *":${install_dir}:"*)
        printf 'Ya puedes ejecutar captura-api desde el terminal.\n'
        ;;
    *)
        printf 'Añade esta línea a ~/.bashrc y abre un terminal nuevo:\n'
        printf 'export PATH="$HOME/.local/bin:$PATH"\n'
        ;;
esac
