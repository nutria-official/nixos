{
  description = "Main flake";

  inputs = {
    nixpkgs = {
      url = "nixpkgs/nixos-unstable";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
     url = "github:noctalia-dev/noctalia/cachix";
      #inputs.nixpkgs.follows = "nixpkgs"; # Disabled for cachix to work.
    };
    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    holesail = {
     url = "github:jjacke13/holesail-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      nvf,
      home-manager,
      sops-nix,
      mango,
      noctalia,
      disko,
      holesail,
      lanzaboote,
      nix-index-database,
      ...
    }:
    let
      system = "x86_64-linux";
      configPath = "/home/jonathan/nixos/";
      nixosSystem = nixpkgs.lib.nixosSystem;
      sharedModules = [
        ./hosts/shared/configuration.nix
        home-manager.nixosModules.home-manager
        nvf.nixosModules.default
        sops-nix.nixosModules.sops
        disko.nixosModules.disko
        holesail.nixosModules.x86_64-linux.holesail
        lanzaboote.nixosModules.lanzaboote
        {
          home-manager = {
            sharedModules = [
              sops-nix.homeManagerModules.sops
              nvf.homeModules.default
              noctalia.homeModules.default
              mango.hmModules.mango
              nix-index-database.homeModules.default
            ];
            useGlobalPkgs = true;
            useUserPackages = true;
            users.jonathan = ./users/jonathan/home.nix;
            extraSpecialArgs = { inherit configPath inputs system; };
          };
        }
      ];
    in
    {
      nixosConfigurations = {
        laptop = nixosSystem {
          inherit system;
          modules = sharedModules ++ [
            ./hosts/laptop/configuration.nix
            { home-manager.extraSpecialArgs = { host = "laptop"; }; }
          ];
        };
        server = nixosSystem {
          inherit system;
          modules = sharedModules ++ [
            ./hosts/server/configuration.nix
            { home-manager.extraSpecialArgs = { host = "server"; }; }
          ];
        };
        tv_box = nixosSystem {
          inherit system;
          modules = sharedModules ++ [
            ./hosts/tv_box/configuration.nix
            { home-manager.extraSpecialArgs = { host = "tv_box"; }; }
          ];
        };
      };
    };
}
