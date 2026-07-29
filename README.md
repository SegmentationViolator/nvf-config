# Usage

This flake exposes a package named `default`, which wraps neovim

## Example configuration

add the following to your flake inputs,

```nix
    nvf-config = {
        url = "github:SegmentationViolator/nvf-config";
        inputs.nixpkgs.follows = "nixpkgs";
    };
```

then somewhere in your configuration

```nix
    programs.neovim = {
        enable = true;
        package = inputs.nvf-config.packages.${system}.default;
    };
```
