{ ... }:

{
  imports = [
    ./hyprland.nix
    ./packages.nix
    ./ghostty.nix
    ./sway.nix
    ./shell.nix
    ./wrappers.nix
    ./cursors.nix
    ./environment.nix
  ];

  home.username = "aschere";
  home.homeDirectory = "/home/aschere";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
