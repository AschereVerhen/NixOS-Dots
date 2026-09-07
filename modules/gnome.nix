{ pkgs, ... }:

{
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  environment.systemPackages = with pkgs; [
    gnomeExtensions.blur-my-shell
    gnomeExtensions.forge
    gnomeExtensions.dash-to-dock
    gnomeExtensions.hide-top-bar
  ];
}
