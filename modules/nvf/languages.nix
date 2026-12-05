_: {
    flake.modules.nvf.default = _: {
        config.vim = {
            languages = {
                enableExtraDiagnostics = true;
                enableFormat = true;
                enableTreesitter = true;

                assembly.enable = true;

                clang.enable = true;

                csharp = {
                    enable = true;
                    format.type = [ "csharpier" ];
                    lsp.servers = [ "roslyn-ls" ];
                    extensions.roslyn-nvim.enable = true;
                };

                css.enable = true;
                html.enable = true;

                json = {
                    enable = true;
                    lsp.enable = false;
                };

                markdown = {
                    enable = true;
                    extensions.markview-nvim.enable = true;
                    lsp.enable = false;
                };

                nix = {
                    enable = true;
                    lsp.servers = [ "nixd" ];
                };

                python = {
                    enable = true;
                    format.type = [ "ruff" "ruff-fix" ];
                    lsp.servers = [ "basedpyright" "ruff" ];
                };

                rust = {
                    enable = true;
                    extensions.crates-nvim.enable = true;
                    extensions.ferris-nvim.enable = true;
                };

                typescript.enable = true;

                typst = {
                    enable = true;
                    extensions.typst-preview-nvim.enable = true;
                };

                wgsl = {
                    enable = true;
                    lsp.enable = false;
                };
            };
        };
    };
}
