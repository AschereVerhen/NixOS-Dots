{
  lib,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation {
  pname = "space-grotesk-38c3";
  version = "2.0.0";

  src = fetchFromGitHub {
    owner = "floriankarsten";
    repo = "space-grotesk";
    # Fixed to point to the correct default branch name on this repository
    rev = "master";
    # Placeholder forces Nix to drop any old cached assets and calculate the real hash
    hash = "sha256-NvDJeIJYGn3sNGGuOLYz9jQf/NKvt8jsZdhwsliHzzM=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/fonts/opentype
    mkdir -p $out/share/fonts/truetype
    mkdir -p $out/share/doc/space-grotesk-38c3

    # Safely unpack and copy font variations from their layout locations
    find . -name "*.otf" -exec cp {} $out/share/fonts/opentype/ \;
    find . -name "*.ttf" -exec cp {} $out/share/fonts/truetype/ \;

    # Document licenses and metadata configurations safely
    [ -f README.md ] && cp README.md $out/share/doc/space-grotesk-38c3/
    find . -name "OFL.txt" -exec cp {} $out/share/doc/space-grotesk-38c3/ \; 2>/dev/null || true

    runHook postInstall
  '';

  meta = with lib; {
    description = "Space Grotesk font family - reconstructed for 38C3 styling environments";
    homepage = "https://github.com/floriankarsten/space-grotesk";
    license = licenses.ofl;
    platforms = platforms.all;
  };
}
