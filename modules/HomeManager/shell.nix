{ ... }:

{
  programs.nushell = {
    enable = true;
    loadSessionVariables = true;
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
  };
}
