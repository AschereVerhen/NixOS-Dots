{
  pkgs,
  inputs,
  ...
}:

{
  home.packages = [
    (import ../Wrappers/quickshell.nix {
      inherit pkgs;
      inherit (inputs) quickshell;
    })
    (pkgs.callPackage ../Wrappers/pywal16.nix { })
  ];
}
