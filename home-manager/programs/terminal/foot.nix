{ config, lib, pkgs, ... }:

{
  options.my-modules.foot.enable =
    lib.mkEnableOption "Activate foot";

  config = lib.mkIf config.my-modules.foot.enable {
    programs.foot = {
      enable = true;
      settings = {
        main = {
          font = "JetBrainsMono Nerd Font:size=12";
          dpi-aware = "yes";
        };
        colors-dark = {
          alpha = "0.9";
          background = "181818";
        };
      };
    };
  };
}
