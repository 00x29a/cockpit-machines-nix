## cockpit-machines-nix

> **Warning**: This project is a work in progress. Features, configuration, or usage details may change significantly and are not yet stabilized.


Nix flake that packages [`cockpit-machines`](https://github.com/cockpit-project/cockpit-machines) so it can be used with NixOS `services.cockpit.plugins`.

### Use from a host flake

In your host flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    cockpit-machines-nix.url = "github:00x29a/cockpit-machines-nix";
    # Or for local development:
    # cockpit-machines-nix.url = "path:/path/to/cockpit-machines-nix";
  };

  outputs = { self, nixpkgs, cockpit-machines-nix, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ cockpit-machines-nix.overlays.default ];
      };
    in {
      nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ({ ... }: {
            services.cockpit.enable = true;
            services.cockpit.openFirewall = true;
            services.cockpit.plugins = [ pkgs.cockpit-machines ];
          })
        ];
      };
    };
}
```

Then rebuild: `nixos-rebuild switch`.




