{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    ripgrep
    fd
  ];

  xdg.configFile."nvim" = {
    source = ./init.lua;
  };
}
