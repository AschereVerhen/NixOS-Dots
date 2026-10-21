{ pkgs, ... }:

{
  programs.steam.enable = true;
  environment.systemPackages = with pkgs; [
    winetricks
    wineWow64Packages.waylandFull
  ];
}
