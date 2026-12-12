#!/usr/bin/env bash
# 把飞书文档导出为干净的 Markdown。
# 用法: ./scripts/export-feishu.sh <doc_token_or_url> <output.md>
set -euo pipefail

if [ $# -ne 2 ]; then
  echo "usage: $0 <doc_token_or_url> <output.md>" >&2
  exit 1
fi

DOC="$1"
OUT="$2"
TMP="$(mktemp -t feishu-export.XXXXXX)"

lark-cli docs +fetch --api-version v2 --doc "$DOC" --doc-format markdown \
  --jq '.data.document.content' > "$TMP"

python3 - "$TMP" "$OUT" <<'PY'
import re
import sys
from pathlib import Path

src = Path(sys.argv[1]).read_text(encoding="utf-8")
out = Path(sys.argv[2])


def callout_to_quote(match: re.Match) -> str:
    body = match.group(1).strip("\n")
    return "\n".join("> " + line if line.strip() else ">" for line in body.split("\n"))


src = re.sub(r"<title>(.*?)</title>", lambda m: "# " + m.group(1), src, flags=re.S)
src = re.sub(r"<callout[^>]*>\s*(.*?)\s*</callout>", callout_to_quote, src, flags=re.S)
src = re.sub(r"</?grid[^>]*>\s*", "", src)
src = re.sub(r"<column[^>]*>\s*", "", src)
src = re.sub(r"</column>\s*", "\n\n", src)
src = re.sub(r"\n{3,}", "\n\n", src).strip() + "\n"

out.write_text(src, encoding="utf-8")
print(f"wrote {out} ({len(src)} chars)")
PY

rm -f "$TMP"
