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

    # System AI service
    ollama-cuda
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
    ];
  };
}
