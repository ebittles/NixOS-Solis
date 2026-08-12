{
	description = "Hyprland on nix test";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		hyprland.url = "github:hyprwm/Hyprland/v0.55.0";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
		};
    zen-browser = {
          url = "github:0xc000022070/zen-browser-flake";
          inputs.nixpkgs.follows = "nixpkgs";
        };
	};

	outputs = inputs @ {
		nixpkgs,
		home-manager,
		...
	}: {
		nixosConfigurations.hyprland-btw = nixpkgs.lib.nixosSystem {
			system = "x86_86-linux";
			specialArgs = { inherit inputs; };
			modules = [
				./configuration.nix
				home-manager.nixosModules.home-manager {
					home-manager = {
						useGlobalPkgs = true;
						useUserPackages = true;
            extraSpecialArgs = { inherit inputs; };
						users.ethan = import ./home.nix;
						backupFileExtension = "backup";
					};
				}
			];
		};
		homeConfigurations."hyprland-btw" = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages.x86_64-linux;
			modules = [ ./home.nix ];
		};
	};

}
