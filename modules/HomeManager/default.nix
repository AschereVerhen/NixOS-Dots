{ ... }:

{
  imports = [
    ./hyprland.nix
    ./packages.nix
    ./shell.nix
    ./wrappers.nix
  ];

  home.username = "aschere";
  home.homeDirectory = "/home/aschere";
  home.stateVersion = "26.05";

  nixpkgs.config.allowUnfree = true;
  programs.home-manager.enable = true;
}
