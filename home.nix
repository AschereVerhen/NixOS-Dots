{ pkgs, inputs, ... }:

let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [
    ./modules/end-4/home_end4.nix
    inputs.spicetify-nix.homeManagerModules.default
  ];

  programs.spicetify = {
    enable = true;

    # Explicitly set theme (optional - example using Catppuccin)
    theme = spicePkgs.themes.defaultDynamic;
    #colorScheme = "mocha";

    # Enable extensions & apps
    enabledExtensions = with spicePkgs.extensions; [
      fullAppDisplay
      shuffle # shuffle+ extension
      hidePodcasts
    ];

    enabledCustomApps = with spicePkgs.apps; [
      marketplace # Displays Marketplace on the side nav bar
    ];

    # Optional: enable audio features or patch flags if needed
    windowManagerPatch = true;
  };

  # Add your personal overrides or extra packages below
  home.packages = with pkgs; [
    fastfetch
    nautilus
    papers
    zoxide
    vscodium
    pywal16
    fd
    fzf
    gnome-tweaks
    rnote
    gnome-clocks
    jetbrains.clion
  ];

  # Example: Override or add new module settings
  programs.git = {
    enable = true;
    settings = {
      user.name = "Aschere Verhen";
      user.email = "aschereverhen@gmail.com";
    };
  };
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Adwaita";
    };
  };
}
