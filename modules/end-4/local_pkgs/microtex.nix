{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  tinyxml-2,
  gtkmm3,
  gtksourceviewmm3,
  gtksourceview3,
  sysprof,
  cairomm,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "illogical-impulse-microtex-git";
  version = "0e3707f";

  src = fetchFromGitHub {
    owner = "end-4";
    repo = "MicroTeX";
    rev = "master";
    hash = "sha256-AxzSroxu6hSBaW40TJWttfIFgTAVHg1beC2qPEQPayE=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    sysprof
  ];

  buildInputs = [
    tinyxml-2
    gtkmm3
    gtksourceviewmm3
    gtksourceview3
    cairomm
  ];

  # Mimics your ebuild's target output paths
  installPhase = ''
    runHook preInstall

    mkdir -p $out/opt/illogical-impulse-microtex-git
    mkdir -p $out/share/licenses/illogical-impulse-microtex-git

    # Copy built executable and binary resources
    cp -r LaTeX $out/opt/illogical-impulse-microtex-git/
    cp -r res $out/opt/illogical-impulse-microtex-git/


    runHook postInstall
  '';

  meta = with lib; {
    description = "A dynamic, cross-platform, and embeddable LaTeX rendering library";
    homepage = "https://github.com/end-4/MicroTeX";
    license = licenses.mit;
    platforms = platforms.linux;
  };
})
