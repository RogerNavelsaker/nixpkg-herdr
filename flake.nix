{
  description = "Pinned Nix re-export of Herdr";

  nixConfig = {
    extra-substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
      "https://rogernavelsaker.cachix.org"
      "https://nacosolutions.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "rogernavelsaker.cachix.org-1:n1DtzMNhA9Rz4Kg3xlXOi/KceULu8VrMbs9WXyMFQNQ="
      "nacosolutions.cachix.org-1:JzCiW2CLcuLXtwOVAg3SlSK/kpqWbfSFEVenyKVUlug="
    ];
  };

  inputs.herdr.url = "github:herdrdev/herdr?rev=3e31b84e2a057b574f0a5fa95f36c33d65941123";
  inputs.herdr.inputs.nixpkgs.follows = "nixpkgs";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { herdr, ... }:
    let
      pinnedRev = "3e31b84e2a057b574f0a5fa95f36c33d65941123";
      packages = builtins.mapAttrs (_system: systemPackages:
        let
          patched = systemPackages.default.overrideAttrs (old: {
            patches = (old.patches or [ ]) ++ [ ./patches/nushell-ssh-probes.patch ];
          });
        in
        systemPackages // {
          default = patched;
          herdr = patched;
        }
      ) herdr.packages;
    in
    { inherit packages; };
}
