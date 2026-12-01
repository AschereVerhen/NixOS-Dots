{ ... }:

{
  imports = [
    ./Packages
    ./shell.nix
    ./cursors.nix
    ./environment.nix
  ];

  home.username = "aschere";
  home.homeDirectory = "/home/aschere";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
