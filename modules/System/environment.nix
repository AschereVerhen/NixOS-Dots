{ ... }:

{
  environment.extraInit = ''
    export PATH="/run/wrappers/bin:$PATH"
  '';
}
