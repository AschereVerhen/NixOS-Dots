{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/System
  ];

  boot.kernelPackages = pkgs.linuxPackages_6_18;
  time.timeZone = "Asia/Kolkata";
  users.users."aschere" = {
    isNormalUser = true;
    name = "aschere";
    linger = true;
    description = "Aschere Verhen";
    extraGroups = [
      "networkmanager"
      "video"
      "audio"
      "input"
    ];
    shell = pkgs.zsh;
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
  environment.etc."wireplumber/wireplumber.conf.d/50-bluetooth-seat.conf".text = ''
    wireplumber.profiles = {
      main = {
        monitor.bluez.seat-monitoring = disabled
      }
    }
  '';
  nixpkgs.config.allowUnfree = true;
  boot.supportedFilesystems = [
    "ntfs"
    "ntfs3g"
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.05";
}
