## 0. はじめに

このドキュメントでは、導入方法について詳しく解説しています。
以下の3つの方法から選んでください。
**個人的おすすめは2のtexmfです。**

|                   状況                    |                          推奨                          |
| :---------------------------------------: | :----------------------------------------------------: |
| 1つのレポートだけ書く・初めて$\TeX$を使う | [1. 同じディレクトリに置く](#1-同じディレクトリに置く) |
|   実験ごとにフォルダを分けて何度も使う    |            [2. texmfに置く](#2-texmfに置く)            |
|            環境構築なしで試す             |               [3. Overleaf](#3-overleaf)               |

どの方法でも、導入後に[4. Emailドメインの書き換え](#4-導入後に必ずやることemailドメインの書き換え)が必要です。

## 1. 同じディレクトリに置く

`.tex`ファイルと同じ階層に置く方法です。
つまり、階層はこうなればいいです。

```bash
./
├ report.tex
└ report-cover.sty
```

`\usepackage{report-cover}`を書くだけで、カレントディレクトリにあるスタイルファイルが読み込まれます。

### 注意点

- 実験ごとに`.sty`のコピーが増える。
- 更新時は全部の差し替えが必要となる。

## 2. texmfに置く

> TEXMFとは？\
> $\TeX$ / $\LaTeX$で使うパッケージやフォント・ドキュメントなどを種類ごとに整理して保管するための専用フォルダ・ルールです。

**おすすめの方法です。** 一度置けば、どのプロジェクトからでも`\usepackage{report-cover}`だけで読み込めます。

### 手順

1. 以下のコマンドで、`TEXMFHOME`のパスを確認します。

    ```bash
    kpsewhich -var-value TEXMFHOME
    ```

    > `kpsewhich`コマンドは、$\TeX$ Liveに付属しています。

    コマンドの出力が`TEXMFHOME`のパスです。以降、このパスを`<TEXMFHOME>`と表記します。

2. `<TEXMFHOME>`の中に、`tex/latex/report-cover`というディレクトリを作成します。
   すでにある場合は、そのまま使います。

3. ダウンロードした`report-cover.zip`を展開し、中の`report-cover.sty`を、作成したディレクトリに移動します。
   最終的に、以下の場所にファイルがあれば完了です。

    ```
    <TEXMFHOME>/tex/latex/report-cover/report-cover.sty
    ```

### 注意点

- 同じディレクトリに`report-cover.sty`があれば、そちらが優先されます。

## 3. Overleaf

1. プロジェクトを作成し、`report-cover.zip`を展開して取り出した`report-cover.sty`をアップロードする
2. コンパイラを $\text{Lua}\LaTeX$ に設定する（Menu → Settings → Compiler）
3. 最小構成の例を`main.tex`に貼ってコンパイルする

動作確認状況は以下のとおりです。

| エンジン |                                          状況                                           |
| :------: | :-------------------------------------------------------------------------------------: |
| $\text{Lua}\LaTeX$ |                                   Overleaf で確認済み                                   |
| $\text{up}\LaTeX$  | CI で確認済み（Overleaf では追加設定が必要。詳細は [engines.md](./engines.md#4-uplatex) |
| $\text{Xe}\LaTeX$  |  Overleaf で確認済み（`bxjsreport`を使用。詳細は[engines.md](./engines.md#5-xelatex)）  |

![overleaf](../assets/overleaf-demo.png)

## 4. 導入後に必ずやること（Emailドメインの書き換え）

リポジトリ版はドメインがプレースホルダー（`@example.ac.jp`）ですので、**必ずドメイン名を正しいものに書き換えてください**。
ファイル先頭にあります。

```tex
% ==========================================
% 変更してください
% ==========================================
% 報告者の Email ドメイン名 (@ より後ろの部分)
\def\RCemailDomain{example.ac.jp}
```

方法2（texmf）の場合は、配置した`<TEXMFHOME>/tex/latex/report-cover/report-cover.sty`を編集してください。

> [!NOTE]
> 他校・他学科の方は、ドメイン以外の部分も書き換えが必要です。
> お手数ですが、文字検索機能で「石川高専」や「電子情報工学実験」の部分を検索して書き換えをしてください。

## 5. 動作確認

1. 方法2（texmf）：以下のコマンドでパスが返るか確認する

    ```bash
    kpsewhich report-cover.sty
    ```

    パスが返らない場合は、`mktexlsr`コマンドを実行してから、もう一度確認してください。

2. 共通：最小構成の例でコンパイルして、表紙が出れば成功です

## 6. アップデート方法

新しい`report-cover.zip`を展開し、中の`report-cover.sty`で差し替えるだけです。

> [!WARNING]
> 差し替えると、第4章で書き換えたドメイン名も初期値（`example.ac.jp`）に戻ります。
> 更新後に、もう一度書き換えてください。

現在のバージョンは、プリアンブルに`\listfiles`を書いてコンパイルすると確認できます。

```tex
\documentclass[a4paper,12pt]{ltjsreport}
\listfiles
\usepackage{report-cover}
```

コンパイル後、`.log`ファイル末尾の`*File List*`に次のような行が表示されます（表示例）。

```
report-cover.sty 2026/09/13 v1.4.0 report cover style
```

## 7. アンインストール

- 方法1：プロジェクト内の`report-cover.sty`を削除
- 方法2：`<TEXMFHOME>/tex/latex/report-cover/`ディレクトリを削除
