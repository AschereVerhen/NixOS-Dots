{ ... }:

{
  imports = [
    ./bootloader.nix
    ./environment.nix
    ./locale.nix
    ./networking.nix
    ./sway.nix
    ./fonts.nix
    ./nvidia.nix
    ./packages.nix
    ./services.nix
  ];
}
