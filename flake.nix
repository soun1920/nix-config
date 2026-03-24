{
  description = "NixOS + Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, zen-browser, niri-flake, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      # Fedora 用 standalone home-manager
      homeConfigurations."aw5qm" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit zen-browser; };
        modules = [
          ./home
        ];
      };

      # NixOS VM (niri)
      nixosConfigurations."vm-niri" = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit zen-browser niri-flake; };
        modules = [
          ./hosts/vm-niri/configuration.nix
          niri-flake.nixosModules.niri
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit zen-browser; };
            home-manager.users.aw5qm = { imports = [ ./home ./home/niri.nix ]; };
          }
        ];
      };
    };
}
