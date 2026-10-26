{ pkgs, ... }:

{
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-wlr
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
      #xdg-desktop-portal-hyprland
      xdg-desktop-portal-wormhole
    ];
    config = {
      common = {
        default = [
          #"hyprland"
          "wormhole"
          "gtk"
          "gnome"
          "wlr"
        ];
      };
    };
  };
}
