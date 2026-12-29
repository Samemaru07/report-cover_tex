<h1 align="center"> 電子情報工学実験 レポートの $\TeX$ 版表紙</h1>

<h3 align="center"><strong>電子情報工学実験のレポート表紙の $\TeX$ 版スタイルファイルが遂に実装</strong></h3>

<div align="center">

[![Release](https://img.shields.io/github/v/release/Samemaru07/report-cover_tex)](https://github.com/Samemaru07/report-cover_tex/releases/latest)
[![CI](https://github.com/Samemaru07/report-cover_tex/actions/workflows/ci.yml/badge.svg)](https://github.com/Samemaru07/report-cover_tex/actions/workflows/ci.yml)
[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/License-CC%20BY--NC--SA%204.0-lightgrey.svg)](./LICENSE)\
![LuaLaTeX](https://img.shields.io/badge/LuaLaTeX-supported-blue?logo=latex)
![upLaTeX](https://img.shields.io/badge/upLaTeX-supported-blue?logo=latex)
![XeLaTeX](https://img.shields.io/badge/XeLaTeX-supported-blue?logo=latex)

</div>

<div align="center">
コマンドに引数を渡すだけで、指定書式に準拠した美しい表紙を生成できます。
</div>

---

## 使い方

1. [Releases](https://github.com/Samemaru07/report-cover_tex/releases) ページから最新の `report-cover.zip` をダウンロードして展開し、`report-cover.sty` を `.tex` ファイルと同じ階層に置く。
    > [!IMPORTANT]
    > スタイルファイル冒頭の、ドメイン名の変数を書き換えてください。
    > 詳しくは[導入ガイド](./docs/installation.md#4-導入後に必ずやることemailドメインの書き換え)を参照。
2. プリアンブルに `\usepackage{report-cover}` コマンドを記入し、スタイルファイルを読み込む。
3. [コマンド一覧](#コマンド一覧)セクションより、`document` 環境内でコマンドに各値を与える。
4. `\makecover` コマンドを用いて表紙を出力。

> [!NOTE]
> 本スタイルファイルは、更新が行われる可能性があります。
> お手数ですが、定期的にこのリポジトリを確認してください。

### ドキュメント

|                ドキュメント                |                                内容                                 |
| :----------------------------------------: | :-----------------------------------------------------------------: |
| [はじめてのTeX](./docs/getting-started.md) |      $\TeX$ が初めての方向け。Overleaf で最初の表紙を出すまで       |
|    [導入ガイド](./docs/installation.md)    |   `.sty` の配置方法・ドメイン名の書き換え・更新・アンインストール   |
|  [エンジン別の注意点](./docs/engines.md)   | $\text{Lua}\LaTeX$・$\text{up}\LaTeX$・$\text{Xe}\LaTeX$ ごとのクラス・オプション・コンパイル方法 |
|    [コマンド補完](./docs/completion.md)    |       VS Code・Neovim で、引数の説明を補完候補に表示する設定        |

### コマンド一覧

未入力の場合は空欄として出力されます。
以下のコマンドは、`\makecover` より前に書いてください。

|          項目          |               コマンド               |                                                    引数                                                    | 備考                                                                                                                                                                                                                                               |
| :--------------------: | :----------------------------------: | :--------------------------------------------------------------------------------------------------------: | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
|      実験題目番号      |          `\exnumber{番号}`           |                                            番号を数字のみで入力                                            |                                                                                                                                                                                                                                                    |
|       実験題目名       |          `\extitle{題目名}`          |                                                 題目を入力                                                 | `\\` を入力することで、題目内改行が可能。                                                                                                                                                                                                          |
|     実験担当教員名     |  `\teachers{教員名1, 教員名2, ...}`  |                        実験担当教員名をカンマ区切りで指定する。複数人の指定が可能。                        | 姓名間の空白も反映されます。                                                                                                                                                                                                                       |
|       提出締切日       |      `\deadlinedate{YYYYMMDD}`       |                                              西暦8ケタで入力                                               | 1ケタ台の月日な場合、自動で十の位の0が抜けます。                                                                                                                                                                                                   |
|         提出日         |       `\submitdate{YYYYMMDD}`        |                                              西暦8ケタで入力                                               | 未入力の場合、自動でコンパイル日が入力されます。1ケタ台の月日な場合、自動で十の位の0が抜けます。                                                                                                                                                   |
|        再提出日        |      `\resubmitdate{YYYYMMDD}`       |                                              西暦8ケタで入力                                               |                                                                                                                                                                                                                                                    |
|       実験実施日       |    `\exdates{YYYYMMDD/温度/湿度}`    | 西暦8ケタ, 温度, 湿度のセットをスラッシュ区切りにし、複数回分をカンマ区切りで指定する。最大8回分まで対応。 | 入力したケタ数で表示されます。有効数字の補正はありません。温度・湿度が未入力の場合は警告が出ますが、コンパイルは通ります(意図的な未計測は `YYYYMMDD//湿度` のように空スラッシュで指定可能)。日付形式が不正な場合はその回のみ無視され警告が出ます。 |
| 報告者の学年・番号・班 |     `\reporterclass{年}{番}{班}`     |                                            学年, 番号, 班を指定                                            |                                                                                                                                                                                                                                                    |
|  報告者の Email・氏名  |   `\reportername{ユーザ名}{氏名}`    |                           第1引数にメールアドレスのユーザ名, 第2引数に氏名を入力                           | ドメイン名は不要です。姓名間の空白も反映されます。                                                                                                                                                                                                 |
|     共同実験者氏名     | `\partnernames{氏名1, 氏名2, 氏名3}` |                        共同実験者の氏名をカンマ区切りで指定する。最大3名まで対応。                         | 姓名間の空白も反映されます。                                                                                                                                                                                                                       |

### 表紙の出力

表紙は、`\makecover` コマンドで出力します（引数なし）
上のコマンドで各値を与えた後に書いてください。
出力後は、表紙の次のページが1ページ目になります。

### 最小構成の例

```tex
% LuaLaTeX です
\documentclass[a4paper,12pt]{ltjsreport}
\usepackage{report-cover}

% 表紙以降のスタイル
\geometry{top=25mm, bottom=25mm, left=25mm, right=25mm}

\begin{document}

% 表紙の各値
\exnumber{1}
\extitle{サンプルです}
\teachers{石川 太郎, 山田 花子}
\deadlinedate{20260515}
\submitdate{20260514}
\resubmitdate{}
\exdates{20260501/24.5/50, 20260508/25.2/48}
\reporterclass{4}{1}{2}
\reportername{p123456}{石川 一郎}
\partnernames{鈴木 誠, 石川 高専}

% 表紙の出力
\makecover

% ここから本文
% 自動でページカウンタがリセットされます

\end{document}

```

---

> [最小構成の例](#最小構成の例)セクションでコンパイルしたサンプル PDF: [sample.pdf](./assets/sample.pdf)

![表紙サンプル](./assets/sample.png)

---

## 特徴

### コマンドだけで、表紙が完成

情報をコマンドの引数に入力し、`\makecover` を1行書くだけで、指定書式に沿った表紙が出力されます。
レイアウトを自分で組む必要はありません。

### 年月日が漢字で縦に揃う

某 Office ソフトでは、年月日を入力したら、レイアウトが崩れて直すのが大変ですよね。
「年」「月」「日」の漢字を基準に列が揃うため、1桁の月・日でも表示が崩れません。

### 担当教員名が複数人でも対応

`\teachers{}` にカンマ区切りで複数の教員名を入力でき、「教員」の文字を基準に縦揃えで整形されます。

### 実験題目名が長くても自動でフォントサイズを調整

実験題目名が長い場合、指定の枠から文字がはみ出さないよう、自動的にフォントサイズが縮小されます。
文字数に応じて3段階 (通常・14pt・11pt) に切り替わり、$\text{Lua}\LaTeX$・$\text{up}\LaTeX$・$\text{Xe}\LaTeX$の3エンジンで常に同じ表示になります。

### 本文と表紙が完全に独立

表紙内のフォント・余白設定は、本文側の設定に干渉しません。
逆に、本文側で設定したフォントや余白も、表紙には影響しないように設計されています。

### 提出日は未入力なら自動補完

`\submitdate{}` が未入力なら、コンパイル日が自動で入力されます。

### 入力ミスを自動で検知

`\exdates` の温度・湿度の抜けや、日付・数値の形式の誤りを、コンパイル時の警告で通知します。
意図的に未計測の回にも対応しています。

### エディタの補完で引数の説明を表示

VS Code や Neovim では、補完候補に各コマンドの引数の説明が表示されます。
導入方法は[コマンド補完](./docs/completion.md)を参照してください。

### $\text{Lua}\LaTeX$ / $\text{up}\LaTeX$ / $\text{Xe}\LaTeX$ に対応

主要な日本語 $\TeX$ エンジン3種に対応しています。

その他技術的なこだわりは、以下のZennにて解説しています！

[Zenn-パチモンのTeX製実験レポート表紙を作ったら、公式に採用されて本物になった話【スタイルファイル】](https://zenn.dev/samemaru07/articles/report-cover-tex)

## ライセンス・連絡先

[CC BY-NC-SA 4.0](./LICENSE) © 2026 中山 将吾

不具合・改善要望は Teams または Issue でお知らせください。
