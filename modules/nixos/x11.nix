{ ... }:

{
  hardware.graphics.enable = true;

  services.xserver = {
    enable = true;
    autorun = false;
    exportConfiguration = true;
    displayManager.startx = {
      enable = true;
      generateScript = true;
    };
    windowManager.bspwm.enable = true;
    xkb = {
      layout = "us";
      options = "caps:escape";
    };
  };

  services.libinput = {
    enable = true;
    touchpad = {
      tapping = true;
      naturalScrolling = true;
      disableWhileTyping = true;
    };
  };

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = false;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  fonts.enableDefaultPackages = false;
}
