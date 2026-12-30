# The same module for NixOS and Home Manager; they only differ in where packages go.
packagesPath:
{ config, lib, pkgs, ... }:

let
  cfg = config.programs.there-is-no-pause-button;
in
{
  options.programs.there-is-no-pause-button = {
    enable = lib.mkEnableOption "There Is No Pause Button!, an Android game, in a small Android machine. The game itself is installed afterwards, with `there-is-no-pause-button install`";

    gameFolder = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "$HOME/Games/ThereIsNoPauseButton";
      description = "The folder the game and its progress are kept in. null means ~/.local/share/there-is-no-pause-button.";
    };

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.callPackage ../package.nix { inherit (cfg) gameFolder; };
      defaultText = lib.literalExpression "pkgs.callPackage ./package.nix { inherit (config.programs.there-is-no-pause-button) gameFolder; }";
      description = "The package with the launcher, the app menu entry and the icon.";
    };
  };

  config = lib.mkIf cfg.enable (lib.setAttrByPath packagesPath [ cfg.package ]);
}
