{ self, inputs, ... }: {
    perSystem = { pkgs, ... }: {
        packages.default = (inputs.nvf.lib.neovimConfiguration {
            inherit pkgs;
            modules = [ self.modules.nvf.default ];
        }).neovim.overrideAttrs (old: {
            meta = (old.meta or {}) // {
                license = pkgs.lib.licenses.agpl3Plus;
                description = "SegV's Neovim configuration";
                homepage = "https://github.com/SegmentationViolator/nvf-config";
                mainProgram = "nvim";
            };
        });
    };
}
