#!/usr/bin/env bash
# 从 uwuAOSP 底包的 com.android.art.capex 提取原生 arm64 dex2oat。
# 在 ubuntu-24.04-arm runner 上直接可执行（架构匹配），无需 qemu。
# 用法: ./fetch_art.sh <capex文件> <输出目录>
set -euo pipefail
CAPEX="${1:?需要 capex 路径}"
OUT="${2:-tools}"
mkdir -p "$OUT" /tmp/artx
cd /tmp/artx
rm -rf ./*
unzip -q -o "$CAPEX" original_apex
unzip -q -o original_apex apex_payload.img
rm -rf mnt && mkdir mnt
# apex_payload.img 是 ext2/squashfs，arm64 runner 上挂载
sudo mount -o loop,ro apex_payload.img mnt || {
  echo "挂载失败，尝试 unsquashfs"
  unsquashfs -d mnt apex_payload.img
}
cp mnt/bin/dex2oat "$OUT/dex2oat"
chmod +x "$OUT/dex2oat"
file "$OUT/dex2oat"
echo "dex2oat 已就绪: $OUT/dex2oat"
