{ _, ... }:

{
  environment.sessionVariables = {
    SYSTEMD_RUN0_COLOR = "";
  };
  environment.extraInit = ''
    export PATH="/run/wrappers/bin:$PATH"
  '';
}
