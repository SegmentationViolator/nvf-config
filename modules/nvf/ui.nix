_: {
    flake.modules.nvf.default = _: {
        config.vim.ui = {
            colorful-menu-nvim.enable = true;

            colorizer = {
                enable = true;
                setupOpts.filetypes."*" = {
                    RGB = true;
                    RRGGBB = true;
                    RRGGBBAA = true;
                };
            };

            fastaction.enable = true;
        };
    };
}
