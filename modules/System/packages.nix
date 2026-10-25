{
  pkgs,
  inputs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    # Core System Utilities
    bluez
    btop
    curl
    fastfetch
    killall
    unzip
    wget
    zoxide
    zathura
    yazi

    # Development Tools & Compilers
    clang
    gcc
    clang-analyzer
    clang-tools
    glib
    gnumake
    nodejs
    rustup
    tree-sitter
    git 
    python

    # Nix Tooling & Formatter
    alejandra
    nixd
    nixfmt
    statix

    # Language Servers
    lua-language-server

    # Search & Navigation Utilities
    fd
    fzf
    ripgrep

    # Shells
    fish
    nushell
    starship

    # Editors & IDEs
    neovim
    vscodium

    # Browsers
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Caelestia
    inputs.caelestia-shell.packages.${pkgs.stdenv.hostPlatform.system}.with-cli
    # inputs.caelestia-cli.packages.${pkgs.stdenv.hostPlatform.system}.default
    # Graphical Applications & Media
    mpv
    rnote

    # pywal16

    discord
    aria2
    unrar
    iptables-nftables-compat
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
    ];
  };
}
