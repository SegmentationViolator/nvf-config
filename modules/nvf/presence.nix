_: {
    flake.modules.nvf.default = _: {
        config.vim.presence = {
            cord-nvim = {
                enable = true;
                setupOpts = {
                    advanced.discord.reconnect.enabled = true;
                };
            };
        };
    };
}
