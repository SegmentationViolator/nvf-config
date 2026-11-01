{
    description = "nvf configuration";

    inputs = {
        flake-parts.url = "github:hercules-ci/flake-parts";
        import-tree.url = "github:vic/import-tree";
        nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

        nvf = {
            url = "github:notashelf/nvf";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        systems.url = "github:nix-systems/default";
    };

    outputs = { flake-parts, import-tree, ... } @ inputs:
        flake-parts.lib.mkFlake { inherit inputs; } (import-tree ./modules);
}
