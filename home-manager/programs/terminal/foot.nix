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
          pad = "10x10";
          dpi-aware = "yes";
        };
        colors-dark = {
          alpha = "0.9";
          foreground = "ffffff";
          background = "181818";
        };
        mouse = {
          hide-when-typing = "yes";
        };
      };
    };
  };
}
