_: {
    flake.modules.nvf.default = _: {
        config.vim = {
            presence.cord-nvim.enable = true;
            ui.fastaction.enable = true;

            terminal.toggleterm = {
                enable = true;
                setupOpts = {
                    direction = "float";
                    size = 10;
                };
            };

            utility.direnv.enable = true;
        };
    };
}
