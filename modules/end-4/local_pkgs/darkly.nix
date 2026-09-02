{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  kdePackages,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "darkly";
  version = "2026-08-26"; # Use date fallback for untagged master builds

  src = fetchFromGitHub {
    owner = "Bali10050";
    repo = "Darkly"; # Fixed repository name casing to match GitHub perfectly
    rev = "master"; # Target the main development branch directly
    hash = "sha256-a2+yPzqXAlnErn1KGW28UBlqapBmySvLPWOskVFB/Hg="; # Dummy hash
  };

  nativeBuildInputs = [
    cmake
    kdePackages.extra-cmake-modules
  ];
  dontWrapQtApps = true;

  buildInputs = with kdePackages; [
    kcoreaddons
    kconfig
    kguiaddons
    ki18n
    kiconthemes
    kwindowsystem
    kcmutils
    frameworkintegration
    kconfigwidgets
    kdecoration
    qtdeclarative
  ];

  cmakeFlags = [
    "-DBUILD_TESTING=OFF"
    "-DBUILD_QT5=OFF"
    "-DBUILD_QT6=ON"
  ];

  postInstall = ''
    rm -rf $out/lib/cmake
  '';

  meta = with lib; {
    description = "Fork of Lightly - A modern style for Qt applications";
    homepage = "https://github.com";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
  };
})
