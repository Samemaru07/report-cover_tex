## 0. はじめに

各コマンドの引数の説明を、補完候補に表示できます。
定義ファイルは、`.vscode/report-cover.code-snippets` で、[Releases](https://github.com/Samemaru07/report-cover_tex/releases/latest) の zip にも同梱しています。
なお、この補完定義は Overleaf では利用できません。

## 1. VS Code（$\LaTeX$ Workshop）

`.vscode` ディレクトリを、VS Code で開くディレクトリの直下に置いてください。
すでに `.vscode` がある場合は、中の `report-cover.code-snippets` をそこに追加してください。

$\text{Lua}\LaTeX$ でコンパイルに失敗する場合は、`.vscode/settings.json` に次を追加してください。

```json
{
    "latex-workshop.latex.recipe.default": "latexmk (lualatex)"
}
```

## 2. Neovim（LuaSnip）

LuaSnip の設定に次を追加してください（パスは配置先に合わせて変更します）。

```lua
require("luasnip.loaders.from_vscode").load_standalone({
    path = vim.fn.expand("~/path/to/.vscode/report-cover.code-snippets"),
})
```

![nvim-cmp](../assets/nvim-cmp.png)
