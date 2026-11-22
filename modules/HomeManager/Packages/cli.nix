{ pkgs, ... }:
{
  home.packages = with pkgs; [
    rmpc
    mpd
    mpc
    fd
    tree
    ripgrep
    btop
    fastfetch
    aria2
    unrar
    curl
    wget
    git
    killall
    unzip
    bluez
    iptables-nftables-compat
  ];
}
