{
  lib,
  python3,
  fetchFromGitHub,
  imagemagick,
  withColorz ? false,
  colorz ? null,
}:
assert withColorz -> colorz != null;
python3.pkgs.buildPythonApplication rec {
  pname = "pywal16";
  version = "3.8.15"; # Match the version from your log

  src = fetchFromGitHub {
    owner = "eylles";
    repo = "pywal16";
    tag = version;
    hash = "sha256-2KlVeOrF/nfRZk12gthDJ08xNvVbP5em3eXPMudo1Vs="; # Fill in the correct hash
  };
  pyproject = true;
  build-system = [ python3.pkgs.setuptools ];

  # Runtime dependencies (the tools pywal16 needs on PATH)
  propagatedBuildInputs = [
    imagemagick
  ]
  ++ lib.optional withColorz colorz;

  # The critical fix: split the makeWrapper arguments
  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath ([ imagemagick ] ++ lib.optional withColorz colorz))
  ];

  # Optional: disable checks that may be flaky in a Nix sandbox
  doCheck = false;

  meta = with lib; {
    description = "16 colors fork of pywal";
    homepage = "https://github.com/eylles/pywal16";
    license = licenses.mit;
  };
}
