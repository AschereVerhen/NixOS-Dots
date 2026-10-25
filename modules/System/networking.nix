{
  networking = {
    ## FUCK THIS SHIT I NEED AI AGENTS!
    # extraHosts = ''
    #   ::0 chatgpt.com
    #   #::0 claude.ai
    #   ::0 perplexity.ai
    #   ::0 chat.deepseek.com
    #   #::0 gemini.google.com
    # '';
    firewall = {
      enable = true;
    };
    hostName = "arcturus";
    networkmanager.enable = true;
  };
}
