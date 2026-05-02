{ config, pkgs, lib, ... }:

{
  options.modules.niri.enable =
    lib.mkEnableOption "niri compositor";

  config = lib.mkIf config.modules.niri.enable {
    programs.niri.enable = true;
    programs.ydotool.enable = true;

    modules.greetd = {
      enable = true;
      sessionCommand = "${pkgs.tuigreet}/bin/tuigreet --time --cmd niri-session";
    };
  };
}
