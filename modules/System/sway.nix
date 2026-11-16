{
  config,
  pkgs,
  lib,
  ...
}:

let
  # Check if nvidia is loaded in your system configuration
  hasNvidia = builtins.elem "nvidia" config.services.xserver.videoDrivers;
in
{
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true; # Fixes GTK app theming/portals
    extraOptions = lib.optionals hasNvidia [ "--unsupported-gpu" ];
  };

  # Ensure Wayland portals work properly (complementing your portals.nix)
  xdg.portal = {
    enable = true;
    wlr.enable = true;
  };
}
