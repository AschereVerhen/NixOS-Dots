{ _, ... }:
{

  networking.extraHosts = ''
    ::0 chatgpt.com
    #::0 claude.ai 
    ::0 perplexity.ai 
    ::0 chat.deepseek.com 
    ::0 gemini.google.com
  ''; # Allow only claude. Considering thats the most non-ego-stroking agent.

}
