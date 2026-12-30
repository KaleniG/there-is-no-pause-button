{
  description = "There Is No Pause Button!, an Android game, on a PC with keyboard, mouse or gamepad";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = rec {
        there-is-no-pause-button = pkgs.callPackage ./package.nix { };
        default = there-is-no-pause-button;
      };

      overlays.default = final: _prev: {
        there-is-no-pause-button = final.callPackage ./package.nix { };
      };

      # programs.there-is-no-pause-button.enable = true;
      nixosModules.default = import ./nix/module.nix [ "environment" "systemPackages" ];
      homeManagerModules.default = import ./nix/module.nix [ "home" "packages" ];

      checks.${system} = {
        build = self.packages.${system}.default;
        shellcheck = pkgs.runCommand "shellcheck" { } ''
          ${pkgs.shellcheck}/bin/shellcheck ${./there-is-no-pause-button} ${./make-zip} ${./android/build.sh}
          touch $out
        '';
      };
    };
}
