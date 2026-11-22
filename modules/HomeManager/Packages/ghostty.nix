{ pkgs, inputs, ... }:

let
  ghosttyBlurCss = pkgs.writeText "ghostty-gtk-blur.css" ''
    window {
      backdrop-filter: blur(20px);
    }
  '';

  # Eye-candy shaders mapped from your flake inputs
  eyeCandyShaders = {
    arcade-combo = "${inputs.ghostty-shaders-extra}/in-game-crt-cursor.glsl";
    lightning = "${inputs.ghostty-shaders-extra}/cursor_lightning.glsl";
    blaze = "${inputs.ghostty-shaders-extra}/cursor_blaze.glsl";
    sonic-boom = "${inputs.ghostty-cursor-shaders}/ghostty/sonic_boom_cursor.glsl";
    smear-blocks = "${inputs.ghostty-cursor-shaders}/ghostty/smear_cursor_blocks.glsl";
    warp = "${inputs.ghostty-cursor-shaders}/ghostty/cursor_warp.glsl";
    ripple = "${inputs.ghostty-cursor-shaders}/ghostty/ripple_cursor.glsl";
    cyberpunk = "${inputs.ghostty-shaders-extra}/glow-rgbsplit-twitchy.glsl";
    matrix = "${inputs.ghostty-shaders-extra}/matrix-hallway.glsl";
    embers = "${inputs.ghostty-shaders-extra}/sparks-from-fire.glsl";
  };

  # Quick-launch command to test any shader without rebuilding
  shaderSwitcher = pkgs.writeShellScriptBin "ghostty-fx" ''
    case "$1" in
      arcade)    SHADER="${eyeCandyShaders.arcade-combo}" ;;
      lightning) SHADER="${eyeCandyShaders.lightning}" ;;
      blaze)     SHADER="${eyeCandyShaders.blaze}" ;;
      boom)      SHADER="${eyeCandyShaders.sonic-boom}" ;;
      blocks)    SHADER="${eyeCandyShaders.smear-blocks}" ;;
      warp)      SHADER="${eyeCandyShaders.warp}" ;;
      ripple)    SHADER="${eyeCandyShaders.ripple}" ;;
      cyberpunk) SHADER="${eyeCandyShaders.cyberpunk}" ;;
      matrix)    SHADER="${eyeCandyShaders.matrix}" ;;
      embers)    SHADER="${eyeCandyShaders.embers}" ;;
      *)
        echo "Usage: ghostty-fx <effect>"
        echo "Available effects: arcade, lightning, blaze, boom, blocks, warp, ripple, cyberpunk, matrix, embers"
        exit 1
        ;;
    esac
    ghostty --custom-shader="$SHADER" --custom-shader-animation=always &
  '';
in
{
  # Adds the `ghostty-fx` command to your PATH
  home.packages = [ shaderSwitcher ];

  programs.ghostty = {
    enable = true;
    settings = {
      # Enable background blur and load the GTK4 CSS override
      background-blur = true;
      gtk-custom-css = "${ghosttyBlurCss}";
      cursor-style = "bar";
      font-family = "CaskaydiaCove Nerd Font";
      font-size = 13;

      # Optional: Set native background opacity so your text stays 100% opaque
      # (If you use this, remove opacity = "0.7" for ghostty in your Hyprland rules)
      # background-opacity = 0.7;

      # Recommended daily driver: smooth Neovide-style cursor glide + mode-change ripple
      # custom-shader = [
      #   "${inputs.ghostty-cursor-shaders}/ghostty/cursor_warp.glsl"
      #   "${inputs.ghostty-cursor-shaders}/ghostty/ripple_cursor.glsl"
      # ];

      custom-shader = [
        eyeCandyShaders.arcade-combo
        eyeCandyShaders.ripple

        eyeCandyShaders.warp
        # eyeCandyShaders.cyberpunk
      ];

      custom-shader-animation = true;
    };
  };
}
