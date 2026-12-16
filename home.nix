{ config, pkgs, inputs, ... }:

{
  # inform
  home.username = "adam";
  home.homeDirectory = "/home/adam";
  home.stateVersion = "26.05";
  # home-manager install
  programs.home-manager.enable = true;
}
