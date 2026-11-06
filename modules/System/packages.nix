{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Core System & Recovery
    curl
    wget
    git
    killall
    unzip
    bluez
    iptables-nftables-compat
    gcc

  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      glib
      yad
      libx11
    ];
  };
}
