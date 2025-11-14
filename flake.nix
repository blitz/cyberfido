{
  description = "FIDO Device Onboarding";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: {

    packages.x86_64-linux = let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      fido-device-onboard-rs = pkgs.callPackage ./fido-device-onboard-rs.nix { };
    };
  };
}
