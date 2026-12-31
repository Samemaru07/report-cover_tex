#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
output_root="$repo_root/artifacts/local-ci-tests"

for command_name in lualatex uplatex dvipdfmx xelatex; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        printf '必要なコマンドが見つかりません: %s\n' "$command_name" >&2
        exit 127
    fi
done

mkdir -p "$output_root"
output_dir="$(mktemp -d "$output_root/run.XXXXXX")"

run() {
    local name="$1"
    local console_log="$2"
    shift 2

    printf '実行中: %s\n' "$name"
    if "$@" >"$console_log" 2>&1; then
        printf '成功: %s\n' "$name"
    else
        local status=$?
        printf '失敗: %s (終了コード %s)\n' "$name" "$status" >&2
        tail -n 40 "$console_log" >&2
        printf 'ログ: %s\n' "$console_log" >&2
        return "$status"
    fi
}

cd "$repo_root"

run "LuaLaTeX" "$output_dir/lualatex-console.log" \
    lualatex "-output-directory=$output_dir" -interaction=nonstopmode -halt-on-error .github/test_lualatex.tex
run "upLaTeX" "$output_dir/uplatex-console.log" \
    uplatex "-output-directory=$output_dir" -interaction=nonstopmode -halt-on-error .github/test_uplatex.tex
run "dvipdfmx" "$output_dir/dvipdfmx-console.log" \
    dvipdfmx -o "$output_dir/test_uplatex.pdf" "$output_dir/test_uplatex.dvi"
run "XeLaTeX" "$output_dir/xelatex-console.log" \
    xelatex "-output-directory=$output_dir" -interaction=nonstopmode -halt-on-error .github/test_xelatex.tex

for pdf_name in test_lualatex.pdf test_uplatex.pdf test_xelatex.pdf; do
    pdf_path="$output_dir/$pdf_name"
    if [[ ! -s "$pdf_path" ]]; then
        printf 'PDFが生成されないか空です: %s\n' "$pdf_path" >&2
        exit 1
    fi
    printf 'PDF: %s\n' "$pdf_path"
done

printf 'ログとPDFの出力先: %s\n' "$output_dir"
