{ config, pkgs, lib, ... }:
 
{
  imports =
    [ 
      ./hardware-configuration.nix
      "${builtins.fetchTarball "https://github.com/nix-community/disko/archive/master.tar.gz"}/module.nix"
      ./disko.nix 
    ];
  # Kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;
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
   description = "adam";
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
   fuzzel
   
  ];
  # Version
  system.stateVersion = "26.05";
  # Flake 
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  # Windows Manager
  programs.hyprland.enable = true;
  # Unfree
  nixpkgs.config.allowUnfree = true;
  # Nvidia
  #hardware.graphics.enable = true;
  #services.xserver.videoDrivers = [ "nvidia" ];
  #hardware.nvidia = {
   #open = false;
   #modesetting.enable = true;
   #package = config.boot.kernelPackages.nvidiaPackages.stable;
  #};

}
