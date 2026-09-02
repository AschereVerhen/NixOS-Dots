{
  config,
  lib,
  pkgs,
  #nixgl,
  quickshell,
  home_attrs,
  ...
}:

let
  # 1. Define the customized python stack directly inside home-manager
  illogicalImpulsePython = pkgs.python3.withPackages (
    ps: with ps; [
      build
      click
      google-auth
      libsass
      loguru
      material-color-utilities
      materialyoucolor
      numpy
      opencv4 # Matches opencv-contrib-python bindings cleanly
      pillow
      psutil
      pycairo
      pygobject3
      pywayland
      requests
      setproctitle
      setuptools-scm
      tqdm
      wheel
      certifi
      cffi
      charset-normalizer
      cryptography
      dbus-python
      idna
      packaging
      pyasn1
      pyasn1-modules
      pycparser
      pyproject-hooks
      urllib3
    ]
  );
in

{
  programs.home-manager.enable = true;
  # inside home_end4.nix
  gtk = {
    enable = true;
    theme = {
      name = "Adwaita";
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
      kdePackages.xdg-desktop-portal-kde
      xdg-desktop-portal-hyprland

    ];
    config = {
      common = {
        default = [ "gtk" ];
      };
      hyprland = {
        default = [
          "hyprland"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Settings" = [ "gtk" ];
      };
    };

  };
  # Note: The following generate files under ~/.config/fontconfig/conf.d/
  # fontconfig may rely on this to properly find fonts installed via Nix.
  fonts.fontconfig.enable = true;

  wayland.windowManager.hyprland = {
    ## Make sure home-manager not generate ~/.config/hypr/hyprland.conf
    systemd.enable = false;
    plugins = [ ];
    settings = { };
    extraConfig = "";
    enable = true;
    configType = "lua";
    ## Use NixGL
    #package = config.lib.nixGL.wrap pkgs.hyprland;
    package = pkgs.hyprland;
  };

  home = {
    packages =
      with pkgs;
      [
        ##### Sure #####
        ## Basic cli tool
        ## inetutils: provides hostname, ifconfig, ping, etc.
        ## libnotify: provides notify-send
        inetutils
        libnotify
        grim
        songrec
        translate-shell
        ##### Other MISC #####
        dbus
        xlsclients # some basic things
        kdePackages.kconfig # provide kwriteconfig6, used in install script
        hyprlock
        pamtester

        ### illogical-impulse-audio
        libcava # cava
        wireplumber # wireplumber
        pipewire # pipewire-pulse
        libdbusmenu-gtk3 # libdbusmenu-gtk3
        playerctl # playerctl

        ### illogical-impulse-backlight
        (geoclue2.override { withDemoAgent = true; }) # geoclue
        brightnessctl # brightnessctl
        ddcutil # ddcutil

        ### illogical-impulse-basic
        bc # bc
        uutils-coreutils-noprefix # coreutils
        cliphist # cliphist
        cmake # cmake
        curlFull # curl
        wget # wget
        ripgrep # ripgrep
        jq # jq
        xdg-user-dirs # xdg-user-dirs
        rsync # rsync
        yq-go # go-yq

        ### illogical-impulse-bibata-modern-classic-bin
        bibata-cursors

        ### illogical-impulse-fonts-themes
        # adw-gtk3 # adw-gtk-theme-git
        kdePackages.breeze
        kdePackages.breeze-icons # breeze
        (pkgs.callPackage ./local_pkgs/breeze-plus.nix { breeze-icons = pkgs.kdePackages.breeze-icons; })
        (pkgs.callPackage ./local_pkgs/darkly.nix { kdePackages = pkgs.kdePackages; })
        eza # eza
        fontconfig # fontconfig
        kitty # kitty (Used in fuzzel, Hyprland, kdeglobals and Quickshell config; kitty config is also included as dots)
        matugen # matugen-bin (Used in Quickshell)
        starship # starship
        nerd-fonts.jetbrains-mono # ttf-jetbrains-mono-nerd
        material-symbols # ttf-material-symbols-variable-git
        rubik # ttf-rubik-vf
        (pkgs.callPackage ./local_pkgs/space-grotesk-38c3.nix { })
        twemoji-color-font # ttf-twemoji

        ### illogical-impulse-hyprland
        #hyprland
        hyprsunset # hyprsunset
        wl-clipboard # wl-clipboard

        ### illogical-impulse-kde
        kdePackages.bluedevil # bluedevil
        networkmanager # networkmanager

        ### illogical-impulse-microtex-git
        (pkgs.callPackage ./local_pkgs/microtex.nix {
          tinyxml-2 = pkgs.tinyxml-2;
          gtkmm3 = pkgs.gtkmm3;
          gtksourceviewmm3 = pkgs.gtksourceviewmm;
          gtksourceview3 = pkgs.gtksourceview3;
          cairomm = pkgs.cairomm;
          sysprof = pkgs.sysprof;

        })
        ### illogical-impulse-python
        uv # uv
        gtk4 # gtk4
        libadwaita # libadwaita
        libsoup_3 # libsoup3
        libportal-gtk4 # libportal-gtk4
        gobject-introspection # gobject-introspection

        ### illogical-impulse-screencapture
        hyprshot # hyprshot
        slurp # slurp
        swappy # swappy
        tesseract # tesseract
        wf-recorder # wf-recorder

        ### illogical-impulse-toolkit
        upower # upower
        wtype # wtype
        ydotool # ydotool

        ### illogical-impulse-widgets
        fuzzel # fuzzel
        glib # glib2
        imagemagick # imagemagick
        hypridle # hypridle
        hyprpicker # hyprpicker
        songrec # songrec
        translate-shell # translate-shell
        wlogout # wlogout
        libqalculate # libqalculate

        ### iillogicalImpulsePython:
        illogicalImpulsePython
      ]
      ++ [

        ### illogical-impulse-quickshell-git
        (import ./quickshell.nix {
          inherit pkgs quickshell;
        })
      ];
  }
  // home_attrs;
}
