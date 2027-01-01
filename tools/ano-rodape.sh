#!/bin/bash
# Poe o ano em curso no rodape de todas as paginas. Uso: ANO=2027 bash tools/ano-rodape.sh [pasta]
set -euo pipefail
ANO="${ANO:-$(date +%Y)}"; PASTA="${1:-public}"
[[ "$ANO" =~ ^20[0-9]{2}$ ]] || { echo "ano invalido: $ANO"; exit 1; }
export ANO
find "$PASTA" -type f \( -name '*.html' -o -name '*.js' \) -print0 | xargs -0 perl -pi -e 's/(\xc2\xa9|&copy;|\\u00a9)( ?)20\d\d( Trading News Terminal)/$1$2$ENV{ANO}$3/g'
VELHOS=$(find "$PASTA" -type f \( -name '*.html' -o -name '*.js' \) -print0 | xargs -0 perl -ne 'while(/(?:\xc2\xa9|&copy;|\\u00a9) ?(20\d\d)/g){print "$ARGV: $1\n" if $1 ne $ENV{ANO}}')
if [ -n "$VELHOS" ]; then echo "$VELHOS"; echo "rodape com outro ano"; exit 1; fi
echo "Rodape em $ANO."
