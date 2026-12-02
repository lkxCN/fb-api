#!/usr/bin/env bash
set -euo pipefail

# 从 GitHub Release 下载 bifrost-http，校验后替换并重启 systemd 服务。
# 用法: bifrost-update 0.01   或   bifrost-update v0.01
#
# 可通过环境变量覆盖默认值:
#   REPO=lkxCN/fb-api APP_DIR=/opt/bifrost SERVICE=bifrost RUN_USER=bifrost \
#   HEALTH_URL=http://127.0.0.1:8080/health bifrost-update 0.01

REPO="${REPO:-lkxCN/fb-api}"
APP_DIR="${APP_DIR:-/opt/bifrost}"
SERVICE="${SERVICE:-bifrost}"
RUN_USER="${RUN_USER:-bifrost}"
HEALTH_URL="${HEALTH_URL:-http://127.0.0.1:8080/health}"

VERSION="${1:?用法: bifrost-update <版本号，例如 0.01>}"
VERSION="${VERSION#v}"
TAG="v${VERSION}"

BASE="https://github.com/${REPO}/releases/download/${TAG}"
BIN="${APP_DIR}/bifrost-http"
BACKUP="${BIN}.bak"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ "$(id -u)" -eq 0 ]; then
  SUDO=""
else
  SUDO="sudo"
fi

if ! id -u "$RUN_USER" >/dev/null 2>&1; then
  echo "错误: 运行用户 ${RUN_USER} 不存在，请先完成首次部署（创建用户和 systemd unit）" >&2
  exit 1
fi

echo "==> 下载 Bifrost ${TAG}"
curl -fL --retry 3 --retry-delay 2 --connect-timeout 10 \
  "${BASE}/bifrost-http" -o "${TMP}/bifrost-http"
curl -fL --retry 3 --retry-delay 2 --connect-timeout 10 \
  "${BASE}/bifrost-http.sha256" -o "${TMP}/bifrost-http.sha256"

echo "==> 校验 SHA256"
(cd "$TMP" && sha256sum -c bifrost-http.sha256)

echo "==> 停止服务并备份旧二进制"
$SUDO systemctl stop "$SERVICE" || true
if [ -f "$BIN" ]; then
  $SUDO cp -a "$BIN" "$BACKUP"
fi

echo "==> 安装新版本"
$SUDO install -o "$RUN_USER" -g "$RUN_USER" -m 755 "${TMP}/bifrost-http" "$BIN"
$SUDO systemctl start "$SERVICE"

echo "==> 健康检查"
ok=0
for _ in $(seq 1 20); do
  if curl -fsS "$HEALTH_URL" >/dev/null 2>&1; then
    ok=1
    break
  fi
  sleep 1
done

if [ "$ok" -ne 1 ]; then
  echo "!! 健康检查失败，尝试回滚" >&2
  $SUDO systemctl stop "$SERVICE" || true
  if [ -f "$BACKUP" ]; then
    $SUDO cp -a "$BACKUP" "$BIN"
    $SUDO systemctl start "$SERVICE"
    echo "已回滚到上一版本，请检查 journalctl -u ${SERVICE}" >&2
  else
    echo "没有可用的备份，请手动检查" >&2
  fi
  exit 1
fi

echo "==> 更新完成: ${TAG}"
