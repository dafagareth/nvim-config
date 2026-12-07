# nvim-config

Minimal, single-file Neovim 0.12 configuration (`init.lua`) using native `vim.pack`, native `vim.lsp.config`, and a neutral soft-black UI palette (`#191919` editor, `#141414` sidebar).

## Requirements

- Neovim >= 0.12
- `git`, `ripgrep` (`rg`), `fd`, `make` (for `telescope-fzf-native.nvim`)
- Clipboard tool (`wl-copy` / `wl-paste` on Wayland)
- Optional LSP binaries (`clangd`, `gopls`, `pyright-langserver`, `ruff`, `rust-analyzer`, `typescript-language-server`, `lua-language-server`, `marksman`, `texlab`, `lemminx`)

## Install

```sh
git clone https://github.com/dafagareth/nvim-config.git ~/.config/nvim
nvim
```

Plugins defined in `init.lua` and pinned in `nvim-pack-lock.json` are installed automatically on first launch via `vim.pack.add`.

## Plugins

- `nvim-tree.lua` (locked to workspace root)
- `nvim-autopairs` (`<M-e>` fast wrap)
- `blink.cmp` (`1.*` completion with auto-documentation & signature help)
- `telescope.nvim` + `plenary.nvim` + `telescope-fzf-native.nvim`
- `grug-far.nvim` (project-wide find & replace)

## Keymaps (`<leader>` = `Space`)

| Mode | Key | Action |
| --- | --- | --- |
| `n` | `<leader>e` | Toggle file explorer |
| `n` | `<leader><Tab>` / `<F6>` | Switch Editor <-> Explorer / open explorer |
| `n` | `<leader>f` | Find files (Telescope) |
| `n` | `<leader>g` | Live grep in workspace (Telescope) |
| `n` / `x` | `<leader>H` | Replace word / selection in current file |
| `n` / `x` | `<leader>R` | Find & Replace in workspace (`grug-far`) |
| `n` | `<leader>w` / `<leader>q` / `<leader>x` | Save / Quit / Close tab |
| `n` | `<Tab>` / `<S-Tab>` | Next / Previous buffer tab |
| `n` / `i` / `x` | `<A-j>` / `<A-k>` | Move line or visual block down / up |
| `x` | `<C-c>` / `<C-S-c>` | Copy to system clipboard |
| `n` / `i` / `x` | `<C-v>` / `<C-S-v>` | Paste from system clipboard |
| `n` / `x` | `<C-x>` | Cut current line / visual selection |
| `n` | `gd` / `<leader>d` | LSP Definition (when LSP attached) |
| `n` | `<leader>h` / `<leader>r` / `<leader>a` / `<leader>c` / `<leader>i` | Hover / Rename / Code action / Format / Diagnostics |
