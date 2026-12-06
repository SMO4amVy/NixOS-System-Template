{
  description = "NixOS config flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    #hermes.url = "github:NousResearch/hermes-agent";
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      #hermes,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations = {
        HOST_NAME = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs unstable;
            host = {
              hostname = "HOST_NAME";
              laptop = false;
              monitor = {
                output = "MONITOR_NAME";
                mode = "MONITOR_MODE";
              };
              network_interface = "NETWORK_INTERFACE";
            };
          };
          modules = [
            ./hosts/vision0/configuration.nix
            home-manager.nixosModules.home-manager
            #hermes.nixosModules.default
          ];
        };
        # Other hosts goes here
      };
    };
}
