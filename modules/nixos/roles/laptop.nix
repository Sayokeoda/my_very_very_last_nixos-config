{ config, pkgs, lib, ... }:

{
  options.profiles.laptop.enable =
    lib.mkEnableOption "Laptop profile (TLP, power, battery, ...)";

  config = lib.mkIf config.profiles.laptop.enable {

    services.power-profiles-daemon.enable = false;

    services.tlp = {
      enable = true;

      settings = {

        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_AC = "balance_performance";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";

        CPU_BOOST_ON_AC = 1;
        CPU_BOSST_ON_BAT = 0;

        USB_AUTOSUSPEND = 1;
        DISK_IDLE_SECS_ON_BAT = 2;

      #  START_CHARGE_THRESH_BAT0 = 75;
      #  STOP_CHARGE_THRESH_BATO = 80;
    };
  };

  services.upower.enable = true;

  services.libinput = {
    enable = true;
    touchpad = {
      tapping = true;
      naturalScrolling = true;
      disableWhileTyping = true;
      clickMethod = "clickfinger";
    };
  };

  services.fwupd.enable = true;

  environment.systemPackages = with pkgs; [
    brightnessctl
    acpi
    powertop
  ];

    powerManagement.enable = true;
  };
}
