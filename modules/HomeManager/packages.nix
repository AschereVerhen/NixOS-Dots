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
    vscodium
    neovim
    rnote
    mpv
    zathura

    # Development Tools & Compilers
    #clang
    gcc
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
    ripgrep
    btop
    fastfetch
    aria2
    unrar

    # Nix Tooling & Language Servers
    alejandra
    nixd
    nixfmt
    statix
    lua-language-server

    # Caelestia Environment
    inputs.caelestia-shell.packages.${pkgs.stdenv.hostPlatform.system}.with-cli
    inputs.caelestia-cli.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
