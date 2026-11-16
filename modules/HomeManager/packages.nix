{
  pkgs,
  inputs,
  ...
}:

{
  home.packages = with pkgs; [
    # Graphical Applications & Browser
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    discord
    transmission_4-gtk
    vscodium
    neovim
    rnote
    mpv
    zathura

    # Development Tools & Compilers
    #clang
    clang
    clang-analyzer
    clang-tools
    glib
    gnumake
    nodejs
    rustup
    tree-sitter
    python3
    uv

    # Search & Utilities
    fd
    tree
    ripgrep
    btop
    fastfetch
    aria2
    unrar

    # Nix Tooling & Language Servers
    alejandra
    gpu-screen-recorder
    nixd
    nixfmt
    statix
    lua-language-server
    rmpc
    mpd
    mpc
    gnome-clocks
    gnome-characters

  ];
}
