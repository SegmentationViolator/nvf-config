_: {
    flake.modules.nvf.default = { pkgs, ... }: {
        config.vim = {
            clipboard = {
                enable = true;
                providers.wl-copy.enable = true;
            };

            comments.comment-nvim.enable = true;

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

                "diagram.nvim" = {
                    package = pkgs.vimPlugins.diagram-nvim;
                    setupModule = "diagram.nvim";
                    ft = "markdown";
                };
            };

            utility.multicursors.enable = true;
        };
    };
}
