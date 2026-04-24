{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    htop
    curl
    wget
    vim
  ];
}
