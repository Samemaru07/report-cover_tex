---
name: ci-review
description: report-cover の CI（LuaLaTeX・upLaTeX・XeLaTeX）のコンパイルログをレビューする。CI の結果確認や失敗調査で使う。
---

# CI レビュー

1. `git rev-parse HEAD` で現在のコミットを確認する。
2. `gh run list --workflow ci.yml --commit <SHA> --limit 1 --json databaseId,status,conclusion` で実行を取得する。実行がないか、完了していなければ、その旨を伝えて終了する。
3. `gh run download <ID> -D artifacts/<ID>` でアーティファクトを取得する。取得済みなら再取得しない。
4. `artifacts/<ID>` 内のすべての `.log` を読む。成功した実行でも確認する。
    - エラー（`!` で始まる行）と前後の文脈
    - `Warning`、`Overfull`、`Underfull`、`Missing character`
5. `.log` がないジョブは `gh run view <ID> --log-failed` で調べる。
6. `report-cover.sty` と `.github/test_*.tex` を照らし合わせ、エンジンごとの問題、根本原因、修正案を日本語で簡潔に報告する。テストで意図的に出している警告は、問題と区別する。問題がなければ「問題なし」と報告する。

ファイルの変更、コミット、CI の再実行はしない。
