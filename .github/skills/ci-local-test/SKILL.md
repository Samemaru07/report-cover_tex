---
name: ci-local-test
description: report-cover のCI用LuaLaTeX・upLaTeX・XeLaTeXテストをローカル実行し、PDFとログを出力して結果を報告する。
---

# ローカルCIテスト

1. リポジトリルートで `bash .github/scripts/run-local-ci-tests.sh` を実行する。
2. 3エンジンすべての成否を確認し、`artifacts/local-ci-tests/run.*` に出力されたPDF・ログの保存先を報告する。
3. 失敗時は対応するTeXの `.log` とコンソールログを確認し、原因を簡潔に報告する。`dvipdfmx` の失敗はコンソールログを確認する。`ctexhook.sty` が不足している場合は `ctex` パッケージの不足として伝える。
4. PDFの生成だけではレイアウトの目視確認済みとは扱わず、確認者にPDFの確認を促す。

この手順はローカルコンパイルと成果物の生成のみを行う。ソース、CI設定の変更、パッケージのインストール、CIの再実行、コミットは行わない。
