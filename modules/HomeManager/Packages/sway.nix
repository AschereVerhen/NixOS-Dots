{
  pkgs,
  lib,
  ...
}:

let
  # Script to go to (or create) the next/previous numbered workspace
  wsNav = pkgs.writeShellScript "sway-ws-nav" ''
    DIR=$1
    MOVE=$2
    CUR=$(swaymsg -t get_workspaces | ${pkgs.jq}/bin/jq '.[] | select(.focused==true).num')
    if [ "$DIR" = "next" ]; then
      TARGET=$((CUR + 1))
    else
      TARGET=$((CUR > 1 ? CUR - 1 : 1))
    fi
    if [ "$MOVE" = "move" ]; then
      swaymsg "move container to workspace number $TARGET; workspace number $TARGET"
    else
      swaymsg "workspace number $TARGET"
    fi
  '';

  # Script to cycle focus across all windows in the current workspace (Alt+Tab)
  cycleWin = pkgs.writeShellScript "sway-cycle-win" ''
    DIR=$1
    TREE=$(swaymsg -t get_tree)

    IDS=($(echo "$TREE" | ${pkgs.jq}/bin/jq -r '
      .. | objects | select(.type=="workspace") |
      select(.. | objects | .focused? == true) |
      [.. | objects | select(.pid != null) | .id] | .[]
    '))

    FOCUSED=$(echo "$TREE" | ${pkgs.jq}/bin/jq -r '.. | objects | select(.focused? == true) | .id')
    LEN=''${#IDS[@]}
    [ "$LEN" -le 1 ] && exit 0

    for i in "''${!IDS[@]}"; do
      if [ "''${IDS[$i]}" = "$FOCUSED" ]; then
        if [ "$DIR" = "prev" ]; then
          NEXT=$(( (i - 1 + LEN) % LEN ))
        else
          NEXT=$(( (i + 1) % LEN ))
        fi
        swaymsg "[con_id=''${IDS[$NEXT]}] focus"
        exit 0
      fi
    done
  '';

  # Toggle tofi app launcher (close if already open, otherwise launch)
  toggleTofi = pkgs.writeShellScript "sway-toggle-tofi" ''
    if ${pkgs.procps}/bin/pgrep -x tofi-drun >/dev/null; then
      ${pkgs.procps}/bin/pkill -x tofi-drun
    else
      ${pkgs.tofi}/bin/tofi-drun --drun-launch=true
    fi
  '';

  # Toggle clipboard history picker via tofi
  clipPick = pkgs.writeShellScript "sway-clip-pick" ''
    if ${pkgs.procps}/bin/pgrep -x tofi >/dev/null; then
      ${pkgs.procps}/bin/pkill -x tofi
    else
      ${pkgs.cliphist}/bin/cliphist list | ${pkgs.tofi}/bin/tofi --prompt-text "clip: " | ${pkgs.cliphist}/bin/cliphist decode | ${pkgs.wl-clipboard}/bin/wl-copy
    fi
  '';

  # Screenshot helper (region or full screen -> save file + copy to clipboard)
  takeScreenshot = pkgs.writeShellScript "sway-screenshot" ''
    MODE=$1
    DIR="$HOME/Pictures/Screenshots"
    mkdir -p "$DIR"
    FILE="$DIR/screenshot_$(date +'%Y-%m-%d_%H-%M-%S').png"

    if [ "$MODE" = "region" ]; then
      GEOM=$(${pkgs.slurp}/bin/slurp) || exit 0
      ${pkgs.grim}/bin/grim -g "$GEOM" "$FILE"
    else
      ${pkgs.grim}/bin/grim "$FILE"
    fi

    ${pkgs.wl-clipboard}/bin/wl-copy < "$FILE"
  '';

  # Minimalist Tofi Countdown Timer (writes target epoch to /tmp/sway-timer)
  swayTimer = pkgs.writeShellScript "sway-timer" ''
    TIMER_FILE="/tmp/sway-timer"

    # If a timer is already running, cancel it
    if [ -f "$TIMER_FILE" ]; then
      rm -f "$TIMER_FILE"
      exit 0
    fi

    # --require-match=false lets you type custom durations like 2m, 45s, or 12
    INPUT=$(printf "5m\n10m\n15m\n25m\n45m\n1h" | ${pkgs.tofi}/bin/tofi --require-match=false --prompt-text "timer: ")
    [ -z "$INPUT" ] && exit 0

    NUM=$(echo "$INPUT" | tr -cd '0-9')
    [ -z "$NUM" ] && exit 0

    case "$INPUT" in
      *s|*S) SECS=$NUM ;;
      *h|*H) SECS=$(( NUM * 3600 )) ;;
      *)     SECS=$(( NUM * 60 )) ;;
    esac

    [ "$SECS" -le 0 ] && exit 0
    END=$(( $(date +%s) + SECS ))
    echo "$END" > "$TIMER_FILE"
  ''; # Status bar loop showing active timer countdown + date/time

  barStatus = pkgs.writeShellScript "sway-bar-status" ''
    TIMER_FILE="/tmp/sway-timer"
    while true; do
      TIME_STR=$(date +'%Y-%m-%d %H:%M')
      if [ -f "$TIMER_FILE" ]; then
        END=$(cat "$TIMER_FILE")
        NOW=$(date +%s)
        REM=$(( END - NOW ))
        if [ "$REM" -gt 0 ]; then
          MINS=$(( REM / 60 ))
          SECS=$(( REM % 60 ))
          printf "%02d:%02d | %s\n" "$MINS" "$SECS" "$TIME_STR"
        else
          rm -f "$TIMER_FILE"
          # Play a clean 880Hz chime via PipeWire if sound-theme-freedesktop or pw-play is available
          ${pkgs.pipewire}/bin/pw-play ${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/complete.oga 2>/dev/null &
          swaynag -t warning -m "Timer finished!" -B "Dismiss" "pkill swaynag" >/dev/null 2>&1 &
          printf "DONE | %s\n" "$TIME_STR"
        fi
      else
        printf "%s\n" "$TIME_STR"
      fi
      sleep 1
    done
  '';
in
{
  home.packages = with pkgs; [
    tofi
    jq
    wireplumber
    grim
    slurp
    wl-clipboard
    cliphist
    yazi
    sound-theme-freedesktop
  ];

  programs.foot = {
    enable = true;
    settings = {
      main = {
        shell = "${pkgs.zsh}/bin/zsh";
        font = "monospace:size=13";
        dpi-aware = "no";
      };
      cursor = {
        style = "beam";
        blink = "no";
      };
      colors-dark = {
        background = "000000";
        foreground = "dddddd";
      };
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    autosuggestion.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "minimal";
      plugins = [
        "git"
        "sudo"
        "rust"
        "python"
      ];
    };
  };

  programs.tofi = {
    enable = true;
    settings = {
      anchor = "top";
      width = "100%";
      height = 28;
      border-width = 0;
      outline-width = 0;
      padding-left = 10;
      padding-top = 4;
      result-spacing = 20;
      num-results = 6;
      font = "monospace";
      font-size = 10;
      background-color = "#000000";
      text-color = "#888888";
      selection-color = "#ffffff";
      horizontal = true;
    };
  };

  wayland.windowManager.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraOptions = [ "--unsupported-gpu" ];

    config = rec {
      modifier = "Mod4";
      terminal = "${pkgs.foot}/bin/foot";

      startup = [
        {
          command = "${pkgs.wl-clipboard}/bin/wl-paste --type text --watch ${pkgs.cliphist}/bin/cliphist store";
        }
        {
          command = "${pkgs.wl-clipboard}/bin/wl-paste --type image --watch ${pkgs.cliphist}/bin/cliphist store";
        }
      ];

      output = {
        "*" = {
          mode = "1920x1080@144Hz";
          bg = "#000000 solid_color";
        };
      };

      colors = {
        focused = {
          border = "#333333";
          background = "#111111";
          text = "#ffffff";
          indicator = "#333333";
          childBorder = "#333333";
        };
        focusedInactive = {
          border = "#111111";
          background = "#000000";
          text = "#888888";
          indicator = "#111111";
          childBorder = "#111111";
        };
        unfocused = {
          border = "#111111";
          background = "#000000";
          text = "#666666";
          indicator = "#111111";
          childBorder = "#111111";
        };
      };

      window = {
        border = 1;
        titlebar = false;
        hideEdgeBorders = "smart";
      };
      floating = {
        border = 1;
        titlebar = false;
      };

      bars = [
        {
          position = "bottom";
          mode = "hide";
          statusCommand = "${barStatus}";
          colors = {
            background = "#000000";
            statusline = "#cccccc";
            separator = "#333333";
          };
        }
      ];

      keybindings = lib.mkOptionDefault {
        # --- Launchers & Toggles ---
        "${modifier}+Return" = "exec ${terminal}";
        "${modifier}+w" = "exec zen-beta";
        "${modifier}+r" = "exec rnote";
        "${modifier}+e" = "exec foot -e yazi";
        "--release Super_L" = "exec ${toggleTofi}";
        "${modifier}+v" = "exec ${clipPick}";
        "${modifier}+t" = "exec ${swayTimer}";

        # --- Screenshots (Saved to ~/Pictures/Screenshots + Copied to Clipboard) ---
        "${modifier}+Shift+s" = "exec ${takeScreenshot} region";
        "Mod1+Shift+s" = "exec ${takeScreenshot} full";

        # --- Dynamic Workspaces (Creates next workspace if none exists) ---
        "Mod1+Shift+a" = "exec ${wsNav} prev stay";
        "Mod1+Shift+d" = "exec ${wsNav} next stay";
        "Mod1+Shift+q" = "exec ${wsNav} prev move";
        "Mod1+Shift+e" = "exec ${wsNav} next move";

        # --- Window Focus Cycling (Alt+Tab) ---
        "Mod1+Tab" = "exec ${cycleWin} next";
        "Mod1+Shift+Tab" = "exec ${cycleWin} prev";
        "Mod1+ISO_Left_Tab" = "exec ${cycleWin} prev";

        # --- Volume Knob & Fn+F11/F12 (PipeWire / WirePlumber) ---
        "--locked XF86AudioRaiseVolume" = "exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
        "--locked XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "--locked XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";

        # --- Essential Window Management ---
        "${modifier}+q" = "kill";
        "${modifier}+Shift+c" = "reload";
        "${modifier}+Shift+e" = "exec swaynag -t warning -m 'Exit sway?' -B 'Yes' 'swaymsg exit'";
      };
    };
  };
}
