{
  pkgs,
  user,
  host,
  stateVersion,
  ...
}:

{
  boot.loader = {
    limine = {
      enable = true;
      efiSupport = true;
      maxGenerations = 5;
      extraConfig = ''
        remember_last_entry: yes
      '';
    };
    efi.canTouchEfiVariables = true;
    timeout = 2;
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
