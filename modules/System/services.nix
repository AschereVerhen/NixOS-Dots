{
  services = {
    xserver.enable = true;
    xserver.xkb = {
      layout = "us";
      variant = "";
    };
  };
  services.printing.enable = false;
  services.flatpak.enable = false;
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  hardware.bluetooth.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.displayManager.ly = {
    enable = true;
    x11Support = false;
    settings = {
      animation = "dur_file";
      dur_file_path = "/etc/ly/blackhole-smooth-240x67.dur";
      path = "/run/current-system/sw/bin:/run/wrappers/bin";
      asterisk = "0x2756";
      full_color = true;
      vi_mode = true;
      vi_default_mode = "normal";
    };
  };
  services.gvfs.enable = true;
}
