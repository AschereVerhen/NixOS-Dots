{
  pkgs,
  ...
}:

{
  home.packages = [
    (pkgs.callPackage ../Wrappers/pywal16.nix { })
  ];
}
