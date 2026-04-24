{ config, pkgs, lib, ... }:

{
  options.profiles.laptop.enable =
    lib.mkEnableOption "Laptop profile (TLP, battery, touchpad, ...)";

  config = lib.mkIf config.profiles.laptop.enable {

    services.power-profiles-daemon.enable = false;
    services.tlp {
      enable = true;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_AC = "balance_performance";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";

        CPU_BOOST_ON_AC = 1;
        CPU_BOOST_ON_BAT = 0;

        USB_AUTOSUSPEND = 1;
        DISK_IDLE_SECS_ON_BAT = 2;
      };
    };

    services.libinput = {
      enable = true;
      touchpad = {
        tapping = true;
        naturalScrolling = true;
        disableWhileTyping = true;
        clickMethod = "clickfinger";
      };
    };

    services.upower.enable = true;

    services.fwupd.enable = true;
    environment.systemPackages = with pkgs; [
      brightnessctrl
      acpi
      powertop
    ];
  };
}
