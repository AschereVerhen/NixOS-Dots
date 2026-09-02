{
  lib,
  stdenv,
  fetchFromGitHub,
  breeze-icons,
  ...
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "breeze-plus";
  # Treat it as a development snapshot since upstream lacks formal tags
  version = "2026-08-26";

  src = fetchFromGitHub {
    owner = "mjkim0727";
    repo = "breeze-plus";
    # Point to the actual default branch name instead of a missing "1.0.0" tag
    rev = "main";
    # Use a dummy hash first so Nix calculates the true hash for you
    hash = "sha256-HyXf0Bn6Z9tOy1jncFHqZctNdqW6GQIH8hYdhDsKPCQ=";
  };

  propagatedBuildInputs = [ breeze-icons ];
  dontWrapQtApps = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/icons
    cp -r src/breeze-plus* $out/share/icons/
    runHook postInstall
  '';

  meta = with lib; {
    description = "Breeze styled extra icon theme for KDE";
    homepage = "https://github.com";
    license = licenses.lgpl21Only;
    platforms = platforms.all;
  };
})
