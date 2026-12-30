#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
install_dir="$HOME/.local/bin"

mkdir -p "$install_dir"
install -m 755 "$repo_dir/bin/captura" "$install_dir/captura"

printf 'Se instaló captura en %s\n' "$install_dir"
printf 'Necesita Claude Code instalado y con sesión iniciada.\n'

case ":${PATH}:" in
    *":${install_dir}:"*)
        printf 'Ya puedes ejecutar captura desde el terminal.\n'
        ;;
    *)
        printf 'Añade esta línea a ~/.bashrc y abre un terminal nuevo:\n'
        printf 'export PATH="$HOME/.local/bin:$PATH"\n'
        ;;
esac
