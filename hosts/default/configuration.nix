{
  pkgs,
  user,
  host,
  stateVersion,
  ...
}:

{
  boot.loader = {
    grub = {
      enable = true;
      device = "/dev/sda";
      efiSupport = false;
      configurationLimit = 5;
      gfxmodeBios = "1280x800,1440x900,auto";
      splashImage = null;
    };
    timeout = 3;
  };

  networking.hostName = host;
  time.timeZone = "UTC";
  i18n.defaultLocale = "en_US.UTF-8";

  console = {
    earlySetup = true;
    keyMap = "us";
    font = "${pkgs.tamzen}/share/consolefonts/Tamzen8x16.psf";
    packages = [ pkgs.tamzen ];
  };

  users.users.${user} = {
    isNormalUser = true;
    description = user;
    extraGroups = [
      "wheel"
      "video"
      "audio"
      "input"
    ];
    shell = pkgs.bashInteractive;
  };

  security.sudo.wheelNeedsPassword = true;

  system.stateVersion = stateVersion;
}
