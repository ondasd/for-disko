{ config, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
      "${builtins.fetchTarball "https://github.com/nix-community/disko/archive/master.tar.gz"}/module.nix"
      ./Disko.nix 
    ];

  # Bootloader.
  boot.loader.limine.enable = true;
  # Hostname
  networking.hostName = "nixos";
  # Networking
  networking.networkmanager.enable = true;
  # Time
  time.timeZone = "Europe/Moscow";
  # User
  users.users.adam = {
   isNormalUser = true;
   description = "Alice";
   extraGroups = [ "networkmanager" "wheel" ];
 };
  # Firefox
  programs.firefox.enable = true;
  # Package
  environment.systemPackages = with pkgs; [
   vim
   wget
   git
   kitty
   
  ];
  # Version
  system.stateVersion = "26.05";
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  # Hyprland
  programs.hyprland.enable = true;
}
