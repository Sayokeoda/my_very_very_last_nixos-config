{ config, pkgs, ... }:

{
  imports = [
 #   ./desktop
    ./programs
  ];

  my-modules = {
    foot.enable = true;
  #  niri.enable = true;
  };

  home.username = "Sayokeoda";
  home.homeDirectory = "/home/Sayokeoda";

  programs.home-manager.enable = true;
  home.stateVersion = "25.11";
}
