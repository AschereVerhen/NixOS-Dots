{
  pkgs,
  inputs,
  ...
}:

{

  environment.systemPackages = with pkgs; [
    # System utilities
    git
    curl
    wget
    btop
    ripgrep
    unzip
    bluez
    killall

    # Compilers
    clang
    tree-sitter
    gnumake
    nodejs
    rustup

    # Dev stuff
    statix
    lua-language-server
    alejandra
    nixd
    nixfmt
    glib
    clang-tools
    clang-analyzer
    # Editors
    neovim

    # Shells
    fish
    zsh # Posix
    nushell

    # Browsers
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    #misc
    gsettings-desktop-schemas
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
    ];
  };
}
