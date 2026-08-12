{ config, pkgs, inputs, ...}:

{
	home.username = "ethan";
	home.homeDirectory = "/home/ethan";
	home.stateVersion = "26.05";

  imports = [
    inputs.zen-browser.homeModules.beta
  ];
  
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

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
  };

  programs.zsh = {
    enable = true;
    initContent = "source ~/.p10k.zsh";
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "ls -l";
      nupdate = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#hyprland-btw";
    };

#    oh-my-zsh = {
#        enable = true;
#        theme = "powerlevel10k/powerlevel10k";
#    };

    plugins = [
      {
      name = "powerlevel10k";
      src = pkgs.zsh-powerlevel10k;
      file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
      {
        name = "powerlevel10k-config";
        src = ./p10k-config;
        file = "p10k.zsh";
      }
    ];

    history.size = 10000;
    history.ignoreAllDups = true;
    history.path = "$HOME/.zsh_history";
    history.ignorePatterns = ["rm *" "pkill *" "cp *"];
  };

	home.file.".config/hypr".source = ./config/hypr; 
	home.file.".config/kitty".source = ./config/kitty; 
	home.file.".config/waybar".source = ./config/waybar; 
	home.file.".config/themes".source = ./config/themes;
	home.file.".config/rofi".source = ./config/rofi;
	home.file.".config/nvim".source = ./config/nvim;
}
