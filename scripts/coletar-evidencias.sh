#!/usr/bin/env bash
# Coleta local e somente leitura de evidências SSH.
# Execute apenas em sistema sob sua administração/autorização.
# Não altera configurações, bloqueia IPs ou envia dados pela rede.

set -u
umask 077

OUT_DIR="${1:-./evidencias-ssh-$(date -u +%Y%m%dT%H%M%SZ)}"
mkdir -p "$OUT_DIR" || { echo "Falha ao criar diretório." >&2; exit 1; }

{
  echo "Coleta UTC: $(date -u --iso-8601=seconds 2>/dev/null || date -u)"
  echo "Hostname: $(hostname 2>/dev/null || echo indisponível)"
  echo "Kernel: $(uname -a 2>/dev/null || echo indisponível)"
  echo "Coleta pontual; cobertura depende de permissões e retenção."
} > "$OUT_DIR/contexto.txt"

copy_if_readable() {
  local source="$1"
  local destination="$2"
  if [ -r "$source" ]; then
    cp --preserve=mode,timestamps "$source" "$destination"
  else
    echo "Indisponível ou sem permissão: $source" >> "$OUT_DIR/itens-indisponiveis.txt"
  fi
}

copy_if_readable /var/log/auth.log "$OUT_DIR/auth.log"
copy_if_readable /var/log/secure "$OUT_DIR/secure"

if command -v systemctl >/dev/null 2>&1; then
  systemctl status ssh --no-pager > "$OUT_DIR/status-ssh.txt" 2>&1 || true
  systemctl status sshd --no-pager > "$OUT_DIR/status-sshd.txt" 2>&1 || true
fi

if command -v journalctl >/dev/null 2>&1; then
  journalctl -u ssh --no-pager > "$OUT_DIR/journal-ssh.txt" 2>&1 || true
  journalctl -u sshd --no-pager > "$OUT_DIR/journal-sshd.txt" 2>&1 || true
fi

if [ -r /etc/ssh/sshd_config ]; then
  cp --preserve=mode,timestamps /etc/ssh/sshd_config "$OUT_DIR/sshd_config.txt"
fi

if command -v sha256sum >/dev/null 2>&1; then
  (cd "$OUT_DIR" && find . -maxdepth 1 -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 -r sha256sum > SHA256SUMS)
fi

echo "Coleta concluída em: $OUT_DIR"
echo "Revise os arquivos antes de compartilhar: podem conter usuários e endereços IP."
