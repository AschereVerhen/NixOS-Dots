{
  services = {
    xserver.enable = true;
    xserver.xkb = {
      layout = "us";
      variant = "";
    };
  };
  services.displayManager.gdm.enable = true;
  services.printing.enable = true;
  services.flatpak.enable = true;
  networking.networkmanager.enable = true;
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  hardware.bluetooth.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  programs.dconf.enable = true;
}
