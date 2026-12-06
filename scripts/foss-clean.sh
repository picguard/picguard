#!/usr/bin/env bash
# foss-clean.sh — 移除应用内购买相关代码，生成用于 F-Droid 的 FOSS 构建源码。
#
# 清理规则（按顺序执行）：
#   1) 删除"行尾为 FOSS_REMOVE"的整行，例如：
#        import 'package:in_app_purchase/...'; // FOSS_REMOVE
#        in_app_purchase: ^3.3.1 # FOSS_REMOVE
#   2) 删除"行尾为 FOSS_REMOVE START"到"行尾为 FOSS_REMOVE END"之间的全部内容，
#      包含这两行标记行本身。
#   3) 删除 lib/pages/donate_page.dart 文件。
#
# 用法：
#   ./scripts/foss-clean.sh [项目根目录] [--dry-run]
#
#   - 项目根目录默认为本脚本所在目录的上级目录。
#   - --dry-run 只打印将要修改的文件，不写入任何改动。
#
# 注意：本脚本会就地修改源码，请务必在 Git 工作区干净（或已提交）的状态下运行，
#       以便用 git diff 复核清理结果。

set -eu

SCRIPT_NAME=$(basename "$0")
DRY_RUN=0
PROJECT_ROOT=""

for arg in "$@"; do
  case "$arg" in
    --dry-run)
      DRY_RUN=1
      ;;
    -h|--help)
      sed -n '2,19p' "$0"
      exit 0
      ;;
    *)
      PROJECT_ROOT="$arg"
      ;;
  esac
done

if [ -z "$PROJECT_ROOT" ]; then
  PROJECT_ROOT=$(cd "$(dirname "$0")/.." && pwd)
fi

if [ ! -d "$PROJECT_ROOT" ]; then
  echo "错误：项目根目录不存在：$PROJECT_ROOT" >&2
  exit 1
fi

echo "项目根目录：$PROJECT_ROOT"
if [ "$DRY_RUN" -eq 1 ]; then
  echo "模式：预览（dry-run），不会修改任何文件"
fi
echo ""

changed=0

# 规则 1 + 2：仅扫描含 FOSS_REMOVE 标记的文本文件，跳过构建产物与 IDE 目录。
# 用 awk 而非 sed，保证在 macOS(BSD) 与 Linux(GNU) 上行为一致。
# 先把文件列表写入临时文件再 while 读取，避免 bash 进程替换，兼容 sh/dash。
file_list=$(mktemp)
grep -rlI 'FOSS_REMOVE' "$PROJECT_ROOT" \
  --exclude="$SCRIPT_NAME" \
  --exclude-dir=.git \
  --exclude-dir=build \
  --exclude-dir=.dart_tool \
  --exclude-dir=.fvm \
  --exclude-dir=.idea \
  --exclude-dir=.vscode \
  --exclude-dir=.run \
  --exclude-dir=node_modules \
  > "$file_list" || true

while IFS= read -r file; do
  [ -z "$file" ] && continue

  tmp=$(mktemp)
  awk '
    /FOSS_REMOVE[[:space:]]+START[[:space:]]*$/ { in_block=1; next }
    /FOSS_REMOVE[[:space:]]+END[[:space:]]*$/   { in_block=0; next }
    in_block                                    { next }
    /FOSS_REMOVE[[:space:]]*$/                  { next }
    { print }
  ' "$file" > "$tmp"

  if cmp -s "$file" "$tmp"; then
    rm -f "$tmp"
  else
    echo "  [清理] $file"
    # 用重定向写回以保留原文件权限与 inode，避免替换文件属性。
    if [ "$DRY_RUN" -eq 0 ]; then
      cat "$tmp" > "$file"
    fi
    rm -f "$tmp"
    changed=$((changed + 1))
  fi
done < "$file_list"
rm -f "$file_list"

# 规则 3：删除捐赠页面文件。
donate_file="$PROJECT_ROOT/lib/pages/donate_page.dart"
if [ -f "$donate_file" ]; then
  echo "  [删除] $donate_file"
  if [ "$DRY_RUN" -eq 0 ]; then
    rm -f "$donate_file"
  fi
  changed=$((changed + 1))
fi

echo ""
echo "共处理 $changed 处改动。"
if [ "$DRY_RUN" -eq 0 ]; then
  echo "请运行 git diff 复核，并检查 lib/pages/pages.dart 中是否残留对 donate_page.dart 的 export。"
fi
