{
  lib,
  pkgs,
  ...
}:

{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      warn-dirty = false;
      max-jobs = "auto";
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
    priority = 100;
  };

  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;
    freeSwapThreshold = 10;
  };

  boot.tmp = {
    useTmpfs = false;
    cleanOnBoot = true;
  };

  services.journald.extraConfig = ''
    SystemMaxUse=50M
    RuntimeMaxUse=20M
    MaxRetentionSec=1week
  '';

  environment.defaultPackages = lib.mkForce [ ];
  programs.nano.enable = false;

  documentation = {
    enable = false;
    doc.enable = false;
    info.enable = false;
    nixos.enable = false;
  };

  services.udisks2.enable = false;
  services.gvfs.enable = false;
  xdg.sounds.enable = false;
  xdg.icons.enable = false;

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      openssl
    ];
  };

  environment.systemPackages = with pkgs; [
    git
    curl
    cacert
    htop
    brightnessctl
    acpi
    pciutils
    usbutils
  ];
}
