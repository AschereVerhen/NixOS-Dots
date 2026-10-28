{ pkgs, ... }:
{
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      # Monospace / Coding / Terminal
      nerd-fonts.jetbrains-mono
      nerd-fonts.fira-code
      nerd-fonts.iosevka
      nerd-fonts.caskaydia-cove

      # System UI & Proportional
      inter
      roboto

      # Reading & Serifs
      charis-sil

      # Emojis & Symbols
      noto-fonts-color-emoji
      font-awesome
    ];

    # Optional: configure system-wide fallback preferences
    fontconfig.defaultFonts = {
      monospace = [
        "JetBrainsMono Nerd Font"
        "Noto Color Emoji"
      ];
      sansSerif = [
        "Inter"
        "Noto Color Emoji"
      ];
      serif = [
        "Charis SIL"
        "Noto Color Emoji"
      ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
