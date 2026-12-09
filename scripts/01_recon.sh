#!/bin/bash
# ==============================================================================
# 01_recon.sh
# Reconhecimento inicial do alvo (Metasploitable 2) dentro da rede host-only.
#
# Uso:
#   chmod +x 01_recon.sh
#   ./01_recon.sh <IP_DO_ALVO>
#
# IMPORTANTE: execute somente contra hosts que você possui/administra,
# dentro do laboratório isolado (rede host-only do VirtualBox).
# ==============================================================================

set -euo pipefail

ALVO="${1:-}"

if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP_DO_ALVO>"
  exit 1
fi

echo "[+] Descobrindo hosts ativos na rede..."
sudo nmap -sn "$(echo "$ALVO" | cut -d. -f1-3).0/24"

echo
echo "[+] Varredura de portas e serviços no alvo $ALVO..."
sudo nmap -sV -O -p- --min-rate 1000 -oN "recon_${ALVO}.txt" "$ALVO"

echo
echo "[+] Scripts NSE básicos para FTP, SMB e HTTP..."
sudo nmap -sV --script=ftp-anon,smb-os-discovery,smb-enum-users,http-title -p 21,80,139,445 "$ALVO"

echo
echo "[+] Resultado salvo em recon_${ALVO}.txt"
