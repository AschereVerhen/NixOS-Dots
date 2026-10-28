{ ... }:

{
  programs.nushell = {
    enable = true;
    loadSessionVariables = true;
    configFile.source = ../ConfigFiles/config.nu;
    envFile.source = ../ConfigFiles/env.nu;
  };

  programs.starship = {
    enable = true;
  };

  programs.zoxide = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.fzf = {
    enable = true;
  };
  programs.yazi = {
    enable = true;
    enableNushellIntegration = true;

    # Built-in declarative theme & icon configuration
    theme = {
      icon = {
        # Custom directory icons
        dirs = [
          {
            name = "Desktop";
            text = "󰇄";
            fg = "#7aa2f7";
          }
          {
            name = "Documents";
            text = "󱔗";
            fg = "#7dcfff";
          }
          {
            name = "Downloads";
            text = "󰉍";
            fg = "#bb9af7";
          }
          {
            name = "Music";
            text = "󱍙";
            fg = "#f7768e";
          }
          {
            name = "Pictures";
            text = "󰉏";
            fg = "#e0af68";
          }
          {
            name = "Videos";
            text = "󱞺";
            fg = "#9ece6a";
          }
          {
            name = "Projects";
            text = "󰲋";
            fg = "#7aa2f7";
          }
          {
            name = ".config";
            text = "";
            fg = "#bb9af7";
          }
          {
            name = "ScreenShots";
            text = "󰹑";
            fg = "#2ac3de";
          }
          {
            name = "lost+found";
            text = "󰚌";
            fg = "#f7768e";
          }
        ];

        # Custom file extension icons
        files = [
          {
            name = "*.nix";
            text = "";
            fg = "#7ebae4";
          }
          {
            name = "*.nu";
            text = "󰞷";
            fg = "#73daca";
          }
          {
            name = "*.lua";
            text = "";
            fg = "#51a0cf";
          }
          {
            name = "*.rs";
            text = "";
            fg = "#ff9e3b";
          }
          {
            name = "*.py";
            text = "";
            fg = "#ffdb4d";
          }
          {
            name = "*.sh";
            text = "";
            fg = "#89ddff";
          }
          {
            name = "*.toml";
            text = "";
            fg = "#9d7cd8";
          }
          {
            name = "*.log";
            text = "󰌱";
            fg = "#565f89";
          }
          {
            name = "*.conf";
            text = "";
            fg = "#9ece6a";
          }
        ];
      };
    };
  };
}
