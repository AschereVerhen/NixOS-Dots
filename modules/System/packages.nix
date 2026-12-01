{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    gcc
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      glib
    ];
  };
  programs.zsh.enable = true;
}
