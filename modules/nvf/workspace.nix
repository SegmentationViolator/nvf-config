_: {
    flake.modules.nvf.default = { pkgs, ... }: {
        config.vim = {
            autocomplete.blink-cmp = {
                enable = true;
                setupOpts = {
                    cmdline.keymap.preset = "super-tab";

                    keymap."<C-k>" = [
                        "show_signature"
                        "hide_signature"
                        "fallback"
                    ];

                    signature.enabled = true;
                };
            };

            clipboard = {
                enable = true;
                providers.wl-copy.enable = true;
            };

            diagnostics = {
                enable = true;
                config = {
                    signs = true;
                    virtual_text = true;
                };
            };

            filetree.nvimTree = {
                enable = true;
                mappings.toggle = "<leader>tt";

                setupOpts = {
                    diagnostics.enable = true;
                    disable_netrw = true;
                    hijack_cursor = true;
                };
            };

            lazy.plugins = {
                "autolist.nvim" = {
                    package = pkgs.vimPlugins.autolist-nvim;
                    setupModule = "autolist";
                    ft = "markdown";
                };

                "blink.pairs" = {
                    package = pkgs.vimPlugins.blink-pairs;
                    setupModule = "blink.pairs";
                };
            };

            lsp = {
                enable = true;
                inlayHints.enable = true;
                lightbulb.enable = true;
                lspkind.enable = true;
                presets.tailwindcss-language-server.enable = true;
            };

            statusline.lualine.enable = true;

            tabline.nvimBufferline = {
                enable = true;
                setupOpts.options.numbers = "none";
            };

            telescope = {
                enable = true;
                extensions = [
                    {
                        name = "fzf";
                        packages = [ pkgs.vimPlugins.telescope-fzf-native-nvim ];
                        setup = {
                            fzf.fuzzy = true;
                        };
                    }
                ];
            };

            terminal.toggleterm = {
                enable = true;
                setupOpts = {
                    direction = "float";
                    size = 10;
                };
            };

        };
    };
}
