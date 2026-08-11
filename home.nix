{ config, pkgs, ...}:

{
	home.username = "ethan";
	home.homeDirectory = "/home/ethan";
	home.stateVersion = "26.05";
	programs.bash = {
		enable = true;
		shellAliases = {
			btw = "echo i use hyprland btw";
			nrebuild = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#hyprland-btw";
		};
		profileExtra = ''
			if [ -z "$WAYLAND_DISPLAY" ] && [ "XDG_VTNR" = 1 ]; then
				exec start-hyprland
			fi
		'';
	};
	home.file.".config/hypr".source = ./config/hypr; 
	home.file.".config/kitty".source = ./config/kitty; 
	home.file.".config/waybar".source = ./config/waybar; 
	home.file.".config/themes".source = ./config/themes;
	home.file.".config/rofi".source = ./config/rofi;

}
