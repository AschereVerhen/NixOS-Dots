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
    ./modules/gnome.nix
    #./modules/networking.nix
  ];

  boot.kernelPackages = pkgs.linuxPackages_latest;
  documentation.man = {
    enable = false;
    cache.enable = false;
    man-db.enable = false;
  };
  networking.hostName = "arcturus";
  time.timeZone = "Asia/Kolkata";

  users.users."aschere" = {
    isNormalUser = true;
    name = "aschere";
    linger = true;
    description = "Aschere Verhen";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
      "input"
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
