_: {
    flake.modules.nvf.default = { lib, ... }: {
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
                setupOpts = 
                    let
                        defaultLang = "rust";
                    in
                    {
                        image_support = true;
                        lang = defaultLang;
                        storage.home =
                            lib.generators.mkLuaInline ''
                                (function()
                                    local lang = vim.env.LEETCODE_LANG or "${defaultLang}"
                                    local home = vim.fn.stdpath("data") .. "/leetcode"

                                    local paths = {
                                        rust = home .. "/rust/src/bin",
                                    }

                                    local path = paths[lang] or home .. "/" .. lang

                                    vim.fn.mkdir(path, "p")

                                    return path
                                end)()
                            '';
                    };
            };

            vim-wakatime.enable = true;
        };
    };
}
