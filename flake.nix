{
  description = "Nix flake packaging for cockpit-machines (Cockpit UI plugin for libvirt VMs)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    systems = [
      "x86_64-linux"
      "aarch64-linux"
    ];

    forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f system);

    mkPkgs = system:
      import nixpkgs {
        inherit system;
        overlays = [self.overlays.default];
      };
  in {
    overlays.default = final: prev: {
      cockpit-machines = final.callPackage ./pkgs/cockpit-machines {};
    };

    packages = forAllSystems (system: {
      default = (mkPkgs system).cockpit-machines;
      cockpit-machines = (mkPkgs system).cockpit-machines;
    });
  };
}
