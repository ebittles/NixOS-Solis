{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "hyprland-btw"; # Define your hostname.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Chicago";
  services.getty.autologinUser = "ethan";
  services.displayManager.ly.enable = true;
  
  programs.hyprland = {
	enable = true;
	xwayland.enable = true;
	package = inputs.hyprland.packages.${pkgs.system}.hyprland;
	portalPackage = inputs.hyprland.packages.${pkgs.system}.xdg-desktop-portal-hyprland;
  };
  
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.ethan = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
    	discord
	    neovim
      vscode
    ];
  };

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
	vim
	wget
	curl
	kitty
	waybar
	git
	hyprpaper
	rofi
  ];

  fonts.packages = with pkgs; [
	nerd-fonts.symbols-only
  ]; 

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05"; # Did you read the comment?
}

