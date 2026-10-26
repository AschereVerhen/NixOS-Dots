{ ... }:

{
  imports = [
    ./bootloader.nix
    ./environment.nix
    ./locale.nix
    ./hyprland.nix
    ./networking.nix
    ./nvidia.nix
    ./packages.nix
    ./portals.nix
    ./services.nix
  ];
}
