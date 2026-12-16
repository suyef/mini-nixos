{ pkgs, ... }:

{
  services.xserver.enable = false;
  programs.xwayland.enable = false;

  programs.mango = {
    enable = true;
    addLoginEntry = false;
  };

  hardware.graphics = {
    enable = true;
    extraPackages = [
      pkgs.intel-vaapi-driver
    ];
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "i965";
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland";
    GDK_BACKEND = "wayland";
  };

  security.polkit.enable = true;
  security.rtkit.enable = true;
  security.pam.services.swaylock = { };

  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = false;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  fonts.enableDefaultPackages = false;
}
