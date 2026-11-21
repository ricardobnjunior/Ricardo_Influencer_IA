#!/bin/sh
# Destrava este repositório num PC novo (o "git-crypt unlock" 0.7.0 falha no Windows com pastas acentuadas).
# Uso, no Git Bash, dentro da pasta clonada:   sh destravar.sh /c/caminho/influencer-ia.key
set -e
[ -f "$1" ] || { echo "Informe o caminho do arquivo .key"; exit 1; }
if ! head -c 9 CLAUDE.md | grep -q GITCRYPT; then echo "Já está destravado."; exit 0; fi
git-crypt unlock "$1" 2>/dev/null || true     # instala a chave e os filtros (o checkout dele pode falhar)
[ -f .git/git-crypt/keys/default ] || { echo "Falha ao instalar a chave"; exit 1; }
git ls-files -z | xargs -0 rm -f              # repo recém-clonado: só arquivos cifrados
git checkout -f HEAD -- .                     # o próprio git decifra (aceita acentos)
head -1 CLAUDE.md && echo "OK — destravado."
