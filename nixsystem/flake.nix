{
  description = "Sandil's configuration flake";

  inputs = {
    #nixpkgs repo
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    #osu stable stuff
    nix-gaming.url = "github:fufexan/nix-gaming";

    # noctalia stuff
    noctalia = {
        url = "github:noctalia-dev/noctalia/cachix";
        inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
        url = "github:noctalia-dev/noctalia-greeter";
        inputs.nixpkgs.follows = "nixpkgs";
    };

    #catppuccin = { url =   "github:catppuccin/nix"; inputs.nixpkgs.follows = "nixpkgs";};

 
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    zotero-nix.url = "github:camillemndn/zotero-nix";

  };

  outputs = {self, nixpkgs, ...}@inputs :
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
        inherit system;
        config = {
            allowUnfree = true;
        };
    };

  in
  {
    nixosConfigurations = {
        GumiTeto = nixpkgs.lib.nixosSystem {
            specialArgs = { inherit system; inherit inputs; };

            modules = [
                ./nixos/configuration.nix
                    #inputs.catppuccin.nixosModules.catppuccin
            ];
        };
    };

  };
}
