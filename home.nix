{ config, pkgs, inputs, ... }:

{
  # inform
  home.username = "adam";
  home.homeDirectory = "/home/adam";

  # version
  home.stateVersion = "26.05";
  # environment.
 # home.packages = [

  ];
  
  home.file = {
  };

  # home-manager install
  programs.home-manager.enable = true;
}
