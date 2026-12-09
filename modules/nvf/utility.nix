_: {
    flake.modules.nvf.default = { lib, pkgs, ... }: {
        config.vim.utility = {
            images.image-nvim = {
                enable = true;
                setupOpts = {
                    backend = "kitty";
                    processor = "magick_rock";
                };
            };

            leetcode-nvim = {
                enable = true;
                setupOpts = {
                    image_support = true;
                    lang = "rust";
                };
            };

            multicursors.enable = true;

            vim-wakatime = {
                enable = true;
                setupOpts.cli_path = lib.getExe pkgs.wakatime-cli;
            };
        };
    };
}
