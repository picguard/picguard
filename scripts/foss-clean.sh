#!/usr/bin/env bash
# foss-clean.sh — 移除应用内购买相关代码，生成用于 F-Droid 的 FOSS 构建源码。
#
# 清理规则（标记识别与文件类型无关；YAML / XML / Dart 的行标记与块标记均支持）：
#   1) 行标记：删除行尾为 FOSS_REMOVE 的整行，例如：
#        import 'package:in_app_purchase/...'; // FOSS_REMOVE        (Dart 行)
#        in_app_purchase: ^3.3.1 # FOSS_REMOVE                      (YAML 行)
#        <uses-permission ... /> <!-- FOSS_REMOVE -->                (XML 行)
#   2) 块标记：删除 FOSS_REMOVE START 到 FOSS_REMOVE END 之间的全部内容（含标记行本身），例如：
#        /// FOSS_REMOVE START   ...   /// FOSS_REMOVE END             (Dart 块)
#        # FOSS_REMOVE START     ...   # FOSS_REMOVE END               (YAML 块)
#        <!-- FOSS_REMOVE START --> ... <!-- FOSS_REMOVE END -->       (XML 块)
#   3) 删除 FILES_TO_REMOVE 列表中列出的文件（可配置多个，见脚本下方配置区）。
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

# ---- 配置区：需要整体删除的文件列表（相对项目根目录，每行一个）----
# 空行与以 # 开头的行会被忽略；文件路径中含空格也可正常处理。
FILES_TO_REMOVE="
lib/pages/donate_page.dart
"

SCRIPT_NAME=$(basename "$0")
DRY_RUN=0
PROJECT_ROOT=""

for arg in "$@"; do
  case "$arg" in
    --dry-run)
      DRY_RUN=1
      ;;
    -h|--help)
      sed -n '2,/^$/p' "$0"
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
  # 标记后允许可选的注释闭合符（XML 的 -->、Dart/YAML 无闭合符），再允许尾部空白。
  # 正则只认标记本身，不关心前缀是 //、# 还是 <!--，因此三种语言的行/块标记通用。
  # 被测形式：Dart 行/块、YAML 行/块、XML 行/块，共 6 种。
  awk '
    /FOSS_REMOVE[[:space:]]+START([[:space:]]*-->)?[[:space:]]*$/ { in_block=1; next }
    /FOSS_REMOVE[[:space:]]+END([[:space:]]*-->)?[[:space:]]*$/   { in_block=0; next }
    in_block                                                      { next }
    /FOSS_REMOVE([[:space:]]*-->)?[[:space:]]*$/                  { next }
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

# 规则 3：删除 FILES_TO_REMOVE 列表中的所有文件（逐行读取，兼容 sh/dash）。
remove_list=$(mktemp)
# 过滤掉空行和 # 注释行；printf 的末尾换行保证最后一行也会被 read 到。
printf '%s\n' "$FILES_TO_REMOVE" \
  | sed '/^[[:space:]]*$/d; /^[[:space:]]*#/d' \
  > "$remove_list"

while IFS= read -r rel; do
  [ -z "$rel" ] && continue
  # 支持相对路径（相对项目根目录）与绝对路径（以 / 开头）。
  case "$rel" in
    /*) target="$rel" ;;
    *)  target="$PROJECT_ROOT/$rel" ;;
  esac
  if [ -e "$target" ]; then
    echo "  [删除] $target"
    if [ "$DRY_RUN" -eq 0 ]; then
      rm -f "$target"
    fi
    changed=$((changed + 1))
  fi
done < "$remove_list"
rm -f "$remove_list"

echo ""
echo "共处理 $changed 处改动。"
if [ "$DRY_RUN" -eq 0 ]; then
  echo "请运行 git diff 复核，并确认代码中没有残留对已删除文件的引用。"
fi
