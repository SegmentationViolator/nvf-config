# nvf-config

My personal Neovim configuration, built with [nvf](https://github.com/notashelf/nvf) and packaged as a Nix flake.

## Usage

With Nix flakes enabled, run the configured Neovim instance directly:

```sh
nix run github:SegmentationViolator/nvf-config
```

### NixOS

Add the following to your flake inputs:

```nix
nvf-config = {
    url = "github:SegmentationViolator/nvf-config";
    inputs.nixpkgs.follows = "nixpkgs";
};
```

Then, in a NixOS module with access to `inputs` and `pkgs`:

```nix
programs.neovim = {
    enable = true;
    package = inputs.nvf-config.packages.${pkgs.stdenv.hostPlatform.system}.default;
};
```

### Local development

From the repository root, run or build the configuration:

```sh
nix run .
nix build .
```

The built executable is available at `./result/bin/nvim`.

## Features

- **Editor:** Tokyo Night theme, four-space indentation, absolute line numbers and Helix-style WhichKey menus.
- **Language tooling:** LSP, Tree-sitter, formatting, additional diagnostics, inlay hints, signature help and code actions.
- **Completion and navigation:** Blink CMP, Blink Pairs, Telescope with native FZF and NvimTree.
- **Interface:** Lualine, Bufferline, Fidget, indent guides, file icons, colour previews and a floating terminal.
- **Utilities:** Multiple cursors, inline images, LeetCode (Rust by default), WakaTime and Discord Rich Presence.
- **Customisations:** C# Tree-sitter indentation queries and a command for saving files as root.

### Language support

| Language | Explicit configuration |
| --- | --- |
| Assembly | Enabled |
| C / C++ | Enabled |
| C# | Roslyn, roslyn.nvim, CSharpier, custom indentation queries |
| CSS | Enabled |
| HTML | Enabled |
| JSON | LSP disabled |
| Markdown | Markview, Autolist; LSP disabled |
| Nix | nixd |
| Python | BasedPyright, Ruff, Ruff formatting and fixes |
| Rust | crates.nvim, ferris.nvim |
| TypeScript | Enabled |
| Typst | typst-preview.nvim |
| WGSL | LSP disabled |

The Tailwind CSS language server is also enabled. Languages without explicit overrides use nvf's defaults.

### Commands and keybindings

| Command / keybinding | Action |
| --- | --- |
| `:W [file]` | Write the current buffer as root |
| `<leader>tt` | Toggle the file tree |
| `<C-k>` | Show or hide signature help in the Blink completion keymap |

`:W` uses the first available privilege escalation tool in the following order: `run0`, `doas`, `sudo`.

## Repository structure

```text
.
├── flake.nix
├── flake.lock
└── modules/
    ├── flake-parts.nix
    ├── package.nix
    └── nvf/
        ├── key-bindings/   # WhichKey and custom Lua commands
        ├── treesitter/     # Custom Tree-sitter queries
        ├── languages.nix  # Language-specific tooling
        ├── options.nix    # Editor options and theme
        ├── presence.nix   # Discord Rich Presence
        ├── ui.nix         # UI enhancements
        ├── utility.nix    # Utility plugins
        ├── visuals.nix    # Visual indicators and icons
        └── workspace.nix  # Completion, navigation, LSP and terminal
```

The flake exports the wrapped Neovim package as `packages.<system>.default` and the underlying nvf module as `modules.nvf.default`.

## Environment notes

- Clipboard integration uses `wl-copy` and requires a compatible Wayland session.
- Inline images use the Kitty graphics protocol and the `magick_rock` processor. A compatible terminal is required for image display.
- Saving files as root requires one of `run0`, `doas` or `sudo` on the host.
