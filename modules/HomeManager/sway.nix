{
  config,
  pkgs,
  lib,
  ...
}:

{
  # Install foot and tofi (Wayland dmenu alternative) via Home Manager
  home.packages = with pkgs; [
    foot
    tofi
  ];

  # Minimal, zero-animation configuration for tofi
  programs.tofi = {
    enable = true;
    settings = {
      width = "100%";
      height = 30;
      border-width = 0;
      outline-width = 0;
      padding-left = 10;
      padding-top = 4;
      result-spacing = 20;
      num-results = 5;
      font = "monospace";
      font-size = 11;
      background-color = "#111111";
      text-color = "#aaaaaa";
      selection-color = "#ffffff";
      horizontal = true; # Classic dmenu horizontal bar layout
    };
  };

  wayland.windowManager.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    # Required if using Nvidia GPU
    extraOptions = [ "--unsupported-gpu" ];

    config = rec {
      modifier = "Mod4"; # Super / Win key
      terminal = "${pkgs.foot}/bin/foot -e ${pkgs.bash}/bin/bash";

      # Strictly 144Hz across displays (adjust resolution if needed, e.g., 1920x1080@144Hz)
      output = {
        "*" = {
          mode = "1920x1080@144Hz";
          bg = "#111111 solid_color"; # Pure distraction-free dark background
        };
      };

      # Disable window titlebars and keep thin 1px borders
      window = {
        border = 1;
        titlebar = false;
      };
      floating = {
        border = 1;
        titlebar = false;
      };

      # Minimal status bar (remove this block if you want zero bars)
      bars = [
        {
          position = "bottom";
          statusCommand = "while date +'%Y-%m-%d %H:%M'; do sleep 5; done";
          colors = {
            background = "#111111";
            statusline = "#cccccc";
            separator = "#444444";
          };
        }
      ];

      keybindings = lib.mkOptionDefault {
        # --- Custom Application Launchers ---
        "${modifier}+Return" = "exec ${terminal}";
        "${modifier}+w" = "exec zen-beta";
        "${modifier}+r" = "exec rnote";

        # Tap Super (Left Windows key) alone to open tofi
        "--release Super_L" = "exec ${pkgs.tofi}/bin/tofi-drun --drun-launch=true";

        # --- Workspace Navigation & Window Moving ---
        "Mod1+Shift+a" = "workspace prev";
        "Mod1+Shift+d" = "workspace next";
        "Mod1+Shift+e" = "move container to workspace next; workspace next";
        "Mod1+Shift+q" = "move container to workspace prev; workspace prev";

        # --- Focus Cycling (Equivalent to cycle_next) ---
        "Mod1+Tab" = "focus next";
        "Mod1+Shift+Tab" = "focus prev";

        # --- Essential Window Management ---
        "${modifier}+Shift+q" = "kill";
        "${modifier}+Shift+c" = "reload";
        "${modifier}+Shift+e" = "exec swaynag -t warning -m 'Exit sway?' -B 'Yes' 'swaymsg exit'";
      };
    };
  };
}
