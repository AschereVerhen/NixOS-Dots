{
  description = "NixOS setup";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    current-rice = {
      url = "git+file:///home/aschere/dotfiles/hypr";
      flake = true;
    };
    ghostty-cursor-shaders = {
      url = "github:sahaj-b/ghostty-cursor-shaders";
      flake = false;
    };
    ghostty-shaders-extra = {
      url = "github:0xhckr/ghostty-shaders";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      current-rice,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations.arcturus = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm_backup";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.aschere = import ./modules/HomeManager;
          }
        ];
      };
    };
}
