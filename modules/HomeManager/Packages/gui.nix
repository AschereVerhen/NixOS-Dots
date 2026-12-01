{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # Graphical Applications & Browser
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    obs-studio
    gnome-clocks
    neovim
    rnote
    mpv
    zathura
  ];
}
