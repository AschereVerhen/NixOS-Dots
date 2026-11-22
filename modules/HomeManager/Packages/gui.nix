{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # Graphical Applications & Browser
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    obs-studio
    discord
    gnome-clocks
    transmission_4-gtk
    vscodium
    neovim
    rnote
    mpv
    zathura
    bottles
  ];
}
