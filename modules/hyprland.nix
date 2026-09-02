{ config, pkgs, ... }:

{
  # Enable the Hyprland window manager system-wide
  programs.hyprland = {
    enable = true;
    xwayland.enable = true; # Needed for older apps that don't natively support Wayland
};

  # Essential graphical utilities often needed with Hyprland
  environment.systemPackages = with pkgs; [
    kitty          # A fast terminal emulator often used with Hyprland
    waybar         # Status bar
    rofi   # App launcher
    wl-clipboard   # Clipboard support
  ];

  # Recommended environment variable for Wayland apps (like Chrome, Discord, etc.)
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

}
