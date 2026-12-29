## 0. はじめに

このドキュメントは、$\TeX$を初めて使う人向けの入門ガイドです。
**ゴールは、表紙付きのレポートを1枚コンパイルして出力すること**です。

## 1. $\TeX$とは

$\TeX$は、文書の内容と書式を**テキストで書いて、コンパイルしてPDFにする**仕組みです。

Wordとの違いは次のとおりです。

|                |          Word          |                $\TeX$                |
| :------------: | :--------------------: | :----------------------------------: |
|      編集      |   見たままを編集する   |     ソースを書いてコンパイルする     |
|      数式      |   数式エディタで入力   |              記法で書く              |
| 図・表・式番号 | 番号と参照を手動で管理 | 番号が自動で振られ、参照も自動で追従 |
|   レイアウト   |    編集で崩れやすい    |       内容を変えても崩れにくい       |

実験レポートでは、数式や図表が多くなるため、$\TeX$の利点が出やすくなります。

ここで、重要キーワードを抑えておきましょう。

- **ドキュメントクラス**：「どんな種類の文書を作るか」を決めるための設計図。
  実験レポートなら、基本的に `ltjsarticle` （節・項・目）で十分かと。
- **コマンド**：$\LaTeX$ が「今、何を書いている状態か」を区別する内部ルールのこと。
  例：節の見出しは `section`コマンド（`\section{<節名>}`）
- **プリアンブル**：本文を書く前の余白等の設定を記述するブロックを、**プリアンブル** と呼びます。
- **パッケージ**：$\LaTeX$ に標準では入っていない機能・コマンドを追加するための拡張部品のこと。
  プリアンブルに、`\usepackage{<パッケージ名>}` と記述する。
- **○○環境**：$\TeX$ では、地の文と「図」や「表」・「数式」をそれぞれブロックに分けて記述します。
  その区切りのことを、**<コマンド名>環境** と呼びます。
  例：文書全体は **document環境**・図のブロックは **figure 環境** などなど。

## 2. 執筆環境を選ぶ

**最初はOverleafを使うことをおすすめします。**
ブラウザ上で動き、インストールが不要なので、環境構築でつまずくことがありません。

|                          |      Overleaf      |           ローカル環境            |
| :----------------------: | :----------------: | :-------------------------------: |
|           準備           | アカウント登録のみ | $\TeX$ Live とエディタのインストール |
| コマンド補完（説明表示） |        不可        |       可（VSCode・Neovim）        |

慣れてきたら、[5. ローカル環境に移行する](#5-ローカル環境に移行する)に進んでください。

## 3. Overleafで最初の表紙を出す

### 手順

1. [Overleaf](https://www.overleaf.com/)でアカウントを作成し、新しいプロジェクト（New project → Blank project）を作成する。
2. [Releases](https://github.com/Samemaru07/report-cover_tex/releases/latest)から `report-cover.zip` をダウンロードして展開し、中の `report-cover.sty` をプロジェクトにアップロードする（`+` → Upload）。
3. アップロードした `report-cover.sty` を開き、冒頭のドメイン名を書き換える。
   （詳しくは[installation.md](./installation.md#4-導入後に必ずやることemailドメインの書き換え)を参照）
4. コンパイラを$\text{Lua}\LaTeX$に設定する（File → Settings → Compiler → Compilerを$\text{Lua}\LaTeX$に変更）。
    > [!IMPORTANT]
    > 既定のコンパイラのままでは、下のサンプルはエラーになります。必ず変更してください。
5. `main.tex` の中身を、以下のコードに置き換える。
6. 保存する（デフォルトでは `Ctrl + s`）。
   デフォルトでは、自動でRecompileされます。
    > 初回は時間がかかり、Timeoutと表示されることがあります。その場合は、もう一度Recompileしてください。

### 最初のコード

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

\end{document}
```

プレビューに、表紙が表示されれば成功です。

### 自分の情報に書き換える

`\exnumber` から `\partnernames` までの値を自分の情報に書き換えてください。
各コマンドの書き方は、[README](../README.md#コマンド一覧)のコマンド一覧を参照してください。

## 4. 本文を書き始める

本文は、`\makecover` より後ろ、`\end{document}` より前に書きます。
表紙の次のページが1ページ目になります。

以下は、レポートでよく使うものをまとめた例です。

```tex
\makecover

\chapter{目的}
本実験の目的は、オームの法則を確認することである。

\chapter{原理}
\section{オームの法則}
電圧$V$、電流$I$、抵抗$R$の間には、式\ref{eq:ohm}の関係がある。

\begin{equation}
    V = IR
    \label{eq:ohm}
\end{equation}

\chapter{方法}
実験装置の構成を図\ref{fig:setup}に示す。

\begin{figure}[htbp]
    \centering
    \includegraphics[width=0.7\linewidth]{fig1.png}
    \caption{実験装置の構成}
    \label{fig:setup}
\end{figure}

\chapter{結果}
測定結果を表\ref{tab:result}に示す。

\begin{table}[htbp]
    \centering
    \caption{測定結果}
    \label{tab:result}
    \begin{tabular}{|c|c|c|}
        \hline
        電圧 [V] & 電流 [mA] & 抵抗 [$\Omega$] \\ \hline
        1.0 & 10.0 & 100 \\ \hline
        2.0 & 20.0 & 100 \\ \hline
    \end{tabular}
\end{table}

\chapter{考察}
結果は、文献\cite{ohm}の記述と一致した。

\begin{thebibliography}{9}
    \bibitem{ohm} 著者名，書名，出版社，発行年．
\end{thebibliography}

\end{document}
```

> [!NOTE]
> `fig1.png` は例です。自分の画像をアップロードしてファイル名を合わせるか、`figure` 環境ごと削除してください。

![overleaf-demo](../assets/overleaf-demo.png)

### 各要素の説明

|   やりたいこと   |                     書き方                     |
| :--------------: | :--------------------------------------------: |
|    章・節・項    |  `\chapter{}`、`\section{}`、`\subsection{}`   |
|    文中の数式    |                   `$V = IR$`                   |
|   独立した数式   |                `equation` 環境                 |
|     図の挿入     |      `figure` 環境と `\includegraphics{}`      |
|        表        |         `table` 環境と `tabular` 環境          |
| 図・表・式の参照 |    `\label{}` を付けて、`\ref{}` で呼び出す    |
|     参考文献     | `thebibliography` 環境と `\bibitem`・`\cite{}` |

- `\label{}` と `\ref{}` を使えば、図表の順序を入れ替えても番号が自動で更新されます。
- `report` 系のクラスでは、図表の番号は章番号つき（図1.1・表4.1など）になります。
- 図は、Overleafの「Upload」でプロジェクトに画像を追加すると、`\includegraphics{}` で読み込めます。
- 慣れてきたら、保存とフォーマット・コンパイルを自動化したり、[bibcite.nvim](https://github.com/aidavdw/bibcite.nvim) を導入して、参考文献の管理を別ファイルで設定するプラグインを追加すると、レポート書くのが楽しくなりますよ。

## 5. ローカル環境に移行する

> [!WARNING]
> この章は、LinuxとNeovimを前提とした、やや思想強い人向けの内容です。
> Neovim自体の導入方法は扱いません。

オフラインでも書きたくなったら、ローカル環境に移行できます。
おすすめは、**$\TeX$ Live + Neovim + vimtex** の組み合わせです。
マウスを触らずにレポート書けるので、最高です。

1. [TeX Live](https://tug.org/texlive/) をインストールする
   （コンパイルに使う `latexmk` は通常 $\TeX$ Live に含まれています）
2. [Zathura](https://texwiki.texjp.org/?zathura) をインストールする
   （PDFビューアです。Vimのキーバインドで操作でき、PDFが更新されると自動で再読み込みされます）
3. プラグインマネージャ[lazy.nvim](https://github.com/folke/lazy.nvim)を導入する。
   `~/.config/nvim/init.lua` を、以下のようにする。

    ```lua
    -- Leader キー（プラグインの読み込みより前に設定する）
    vim.g.mapleader = " "
    vim.g.maplocalleader = " "

    -- lazy.nvim が未インストールなら、自動で clone する
    local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
    if not (vim.uv or vim.loop).fs_stat(lazypath) then
        vim.fn.system({
            "git", "clone", "--filter=blob:none", "--branch=stable",
            "https://github.com/folke/lazy.nvim.git", lazypath,
        })
    end
    vim.opt.rtp:prepend(lazypath)

    require("lazy").setup({
        spec = {
            { import = "plugins" },
        },
    })
    ```

4. [vimtex](https://github.com/lervag/vimtex) を導入する。
   `~/.config/nvim/lua/plugins/vimtex.lua` を作成し、以下を書く。

    ```lua
    return {
        "lervag/vimtex",
        lazy = false, -- 起動時に読み込む
        init = function()
            -- PDFビューアにZathuraを使用
            vim.g.vimtex_view_method = "zathura"
            -- LuaLaTeXをデフォルトのエンジンに指定
            vim.g.vimtex_compiler_latexmk_engines = { _ = "-lualatex" }
        end,
    }
    ```

    > [!NOTE]
    > この設定は、すべての `.tex` ファイルを $\text{Lua}\LaTeX$ でコンパイルします。
    > $\text{up}\LaTeX$ や $\text{Xe}\LaTeX$ を使う場合は、[engines.md](./engines.md)を参照してください。

5. `report-cover.sty` を配置する（配置方法は[installation.md](./installation.md)を参照）
6. `.tex` ファイルを開き、`:VimtexCompile` もしくは `<localleader>ll` でコンパイルする。

![nvim-demo](../assets/nvim-demo.png)

### コンパイルのコマンド

上の設定では、`<localleader>` はスペースキーです。

|     コマンド      |                          動作                           |
| :---------------: | :-----------------------------------------------------: |
| `<localleader>ll` |  保存のたびに自動で再コンパイルする（連続コンパイル）   |
| `<localleader>lv` | PDFビューアを開き、カーソル位置に対応する箇所を表示する |
| `<localleader>lo` |               コンパイラのログを表示する                |

コンパイルに失敗した場合は、まず `<localleader>lo` でログを確認してください。

### コマンド補完

Neovim では、各コマンドの引数の説明が補完候補に表示されます。
導入方法は [completion.md](./completion.md#2-neovimluasnip) にあります。
