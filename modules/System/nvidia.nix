{ config, pkgs, ... }:

{
  # Enable OpenGL / Hardware Acceleration
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Load NVIDIA driver for Xorg and Wayland
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Modesetting is required for Wayland / Hyprland
    modesetting.enable = true;

    # Power management (experimental, can cause sleep/suspend issues on some setups)
    powerManagement.enable = true;
    powerManagement.finegrained = false;

    # Use the NVIDIA open source kernel module (not to be confused with nouveau)
    # Set to true for Turing or newer GPUs (RTX series, GTX 16xx), false for older GPUs
    open = true;

    # Enable the NVIDIA settings menu
    nvidiaSettings = true;

    # Optionally select the specific driver version (e.g. pkgs.linuPackages.nvidiaPackages.stable)
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
}
