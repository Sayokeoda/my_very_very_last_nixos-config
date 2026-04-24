{ config, pkgs, lib, ... }:

{
  options.modules.greetd = {
    enable = lib.mkEnableOption "greetd display manager";

    user = lib.mkOption {
      type = lib.types.str;
      default = "greeter";
      description = "greeter runs greetd";
};

    sessionCommand = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "execute compositor session";
    };
  };

  config = lib.mkIf config.modules.greetd.enable {
    services.greetd = {
      enable = true;

      settings.default_session = {
        command = config.modules.greetd.sessionCommand;
        user = config.modules.greetd.user;
      };
    };
  };
}
