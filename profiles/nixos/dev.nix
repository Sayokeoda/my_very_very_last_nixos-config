{ config, pkgs, lib, ... }:

{
  options.profiles.dev.enable =
    lib.mkEnableOption "Developer profile";

  config = lib.mkIf config.profiles.dev.enable {

    virtualisation.docker = {
      enable = true;
      enableOnBoot = false;
    };

    users.extraGroups = [ "docker" ];

    environment.systemPackages = with pkgs; [
      git
      gcc
      gnumake
      cmake

      python3
      python3Packages.pip

      nodejs
      nodePackages.npm
    ];

    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
