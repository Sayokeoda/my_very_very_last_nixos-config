{ config, lib, ... }:

{
  options.my-modules.niri.enable =
    lib.mkEnableOption "Enable niri config";

  config = lib.mkIf config.my-modules.niri.enable {

    xdg.configFile."niri/config.kdl".source = ../../config/niri/config.kdl;
  };
}
