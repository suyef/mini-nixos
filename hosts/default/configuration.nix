{
  pkgs,
  user,
  host,
  stateVersion,
  ...
}:

{
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 5;
    };
    efi.canTouchEfiVariables = true;
    timeout = 1;
  };

  networking.hostName = host;
  time.timeZone = "UTC";
  i18n.defaultLocale = "en_US.UTF-8";

  console = {
    earlySetup = true;
    keyMap = "us";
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
