{ pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ./modules/packages.nix
    ./modules/hyprland.nix
    ./modules/nvidia.nix
    ./modules/environment.nix
    ./modules/end-4/python.nix
    ./modules/bootloader.nix
    ./modules/locale.nix
    ./modules/services.nix
    ./modules/games.nix
  ];

  boot.kernelPackages = pkgs.linuxPackages_latest;
  documentation.man = {
    enable = true;
    cache.enable = true;
    man-db.enable = true;
  };
  networking.hostName = "arcturus";
  time.timeZone = "Asia/Kolkata";

  users.users."aschere" = {
    isNormalUser = true;
    description = "Aschere Verhen";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.nushell;
  };

  security.sudo-rs = {
    enable = true;
    extraRules = [
      {
        users = [
          "aschere"
          "root"
        ];
        commands = [
          {
            command = "ALL";
            options = [
              "NOPASSWD"
              "SETENV"
            ];
          }
        ];
      }
    ];
  };

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.05";
}
