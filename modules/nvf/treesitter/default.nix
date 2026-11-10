_: {
    flake.modules.nvf.default = _: {
        config.vim = {
            treesitter.queries = [{
                type = "indents";
                filetypes = ["c_sharp"];
                loadtype = "overwrite";
                query = builtins.readFile ./queries/c_sharp/indents.scm;
            }];
        };
    };
}
