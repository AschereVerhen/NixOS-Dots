{ pkgs, ... }:

let
  # Native Nix package map for requirements.txt dependencies
  customPython = pkgs.python3.withPackages (
    ps: with ps; [
      # Top-level packages from requirements.in
      build
      click
      google-auth
      libsass
      loguru
      material-color-utilities
      materialyoucolor
      opencv4
      numpy
      pillow
      psutil
      pycairo
      pygobject3
      pywayland
      requests
      setproctitle
      setuptools-scm
      tqdm
      wheel

      # Sub-dependencies & C-bindings
      certifi
      cffi
      charset-normalizer
      cryptography
      dbus-python
      idna
      packaging
      pyasn1
      pyasn1-modules
      pycparser
      pyproject-hooks
      urllib3
    ]
  );
in
{
  # System-level dependencies required for runtime libraries and compilation
  environment.systemPackages = with pkgs; [
    customPython

    # Native build inputs & dynamic libraries from shell.nix
    pkg-config
    meson
    ninja
    cairo
    dbus
    dbus-glib
    glib
  ];
}
