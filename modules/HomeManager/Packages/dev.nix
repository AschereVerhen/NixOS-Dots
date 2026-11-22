{ pkgs, ... }:

{
  home.packages = with pkgs; [
    clang
    clang-analyzer
    clang-tools
    glib
    gnumake
    nodejs
    rustup
    tree-sitter
    python3
    alejandra
    nixd
    nixfmt
    statix
    lua-language-server
    uv

  ];
}
