{ ... }:

{
  imports = [
    ./bootloader.nix
    ./environment.nix
    ./locale.nix
    ./networking.nix
    ./hyprland.nix
    ./nvidia.nix
    ./packages.nix
    ./portals.nix
    ./services.nix
  ];
}
