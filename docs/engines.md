## 0. はじめに

このスタイルファイルは、LuaLaTeX・upLaTeX・XeLaTeX の3つのエンジンに対応しています。
このドキュメントでは、エンジンごとのコンパイル方法と注意点をまとめます。

> [!IMPORTANT]
> **upLaTeX, XeLaTeX は、普段はLuaLaTeXを使っている環境で、エンジンを切り替えて動作確認をしています。**
> 記述している警告が出るかもしれないし、出ないかもしれないです。また、このドキュメントにない警告が出るかもしれないし、出ないかもしれないです。

## 1. 対応エンジン一覧

| エンジン |       対応するクラス        | `nomag` |        動作確認        |
| :------: | :-------------------------: | :-----: | :--------------------: |
| LuaLaTeX | `ltjsarticle`・`ltjsreport` |  不要   | Overleaf・CI・私の環境 |
| upLaTeX  |   `jsarticle`・`jsreport`   |  必要   |           CI           |
| XeLaTeX  | `bxjsarticle`・`bxjsreport` |  必要   |      Overleaf・CI      |

> nomag オプションとは、JS クラス系で、文字サイズ変更時に「10pt基準の組版全体を倍率（`\mag`）で拡大・縮小する仕組み」を無効化し、指定サイズそのままの寸法で計算させるオプションのこと。
> LuaLaTeX 用の `ltjsarticle`・`ltjsreport` は、もともと `\mag` を使わないため、指定は不要です。

## 2. エンジンの選び方

|              状況              |   推奨   |
| :----------------------------: | :------: |
| 特にこだわりがない・初めて使う | LuaLaTeX |
|  すでに upLaTeX の環境がある   | upLaTeX  |
|  すでに XeLaTeX の環境がある   | XeLaTeX  |

## 3. LuaLaTeX

### プリアンブル

```tex
\documentclass[a4paper, 11pt]{ltjsarticle}
\usepackage{report-cover}

\geometry{top=25mm, bottom=25mm, left=25mm, right=25mm}
```

### コンパイル

```bash
lualatex main.tex
```

- `\ref` などの参照を反映するため、通常は複数回のコンパイルが必要です。
  `latexmk -lualatex main.tex` を使うと、必要な回数を自動で実行します。

### 備考

- Overleafでは、Menu から Compiler を LuaLaTeX に設定します。

## 4. upLaTeX

### プリアンブル

```tex
\documentclass[a4paper, 11pt, nomag]{jsreport}
\usepackage{report-cover}

\geometry{top=25mm, bottom=25mm, left=25mm, right=25mm}
```

> [!IMPORTANT]
> js 系クラス（`jsarticle`・`jsreport` 等）では、`nomag` オプションが必要です。

### コンパイル

upLaTeXは DVI ファイルを出力するため、PDF にするには `dvipdfmx` の実行が必要です。

```bash
uplatex main.tex
dvipdfmx main.dvi
```

### 出力される警告

`jsarticle.cls` 内部処理に起因する、以下の警告が出ます。
出力への影響はありません。

```
LaTeX Font Warning: Font shape `OT1/cmr/m/n' in size <9.59998> not available size <10> substituted
LaTeX Font Warning: Size substitutions with differences up to 0.40002pt have occurred.
```

### 備考

- Overleaf の Compiler の選択肢に upLaTeX はありません。
  Overleaf で使う場合は、`latexmkrc` による追加設定が必要です。
  設定方法は、[Overleaf の公式ヘルプ](https://www.overleaf.com/learn/latex/Japanese#The_pTeX_engine)を参照してください。

## 5. XeLaTeX

### プリアンブル

```tex
\documentclass[xelatex, a4paper, 11pt, nomag, ja=standard]{bxjsreport}
\usepackage{report-cover}

\geometry{reset, top=25mm, bottom=25mm, left=25mm, right=25mm}
```

> [!IMPORTANT]
> bxjs 系クラス（`bxjsarticle`・`bxjsreport` 等）では、以下の3つが必要です。
>
> - `nomag` オプション
> - `ja=standard` オプション（ないと日本語が表示されません）
> - `\geometry` の `reset` オプション

### コンパイル

```bash
xelatex main.tex
```

### 出力される警告

以下の警告が出ます。

```
Package xeCJK Warning: Unknown CJK family `\CJKttdefault' is being ignored. Try to use `\setCJKmonofont[<...>]{<...>}' to define it.
```

等幅フォント用の日本語フォントが未設定であることを示す警告です。
日本語を等幅フォント（`\texttt` や `verbatim` 環境）で使う場合に影響する可能性があります。

### 備考

- Overleaf では、Menu から Compiler を XeLaTeX に設定します。
- 上のプリアンブルは、Overleaf でコンパイルできることを確認したものです。

## 6. フォントについて

表紙は、どのエンジンでも IPAex 明朝で出力されます。
IPAex フォントは $\TeX$ Live に含まれているため、通常は追加のインストールは不要です。

表紙のフォントは本文の設定には影響しません。
本文のフォントは、自由に変更できます。
