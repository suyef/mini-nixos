{ pkgs, ... }:

{
  imports = [
    ./mango.nix
    ./foot.nix
    ./tofi.nix
    ./waybar.nix
  ];

  services.mako = {
    enable = true;
    settings = {
      border-radius = 0;
      border-size = 1;
      default-timeout = 5000;
      width = 320;
      padding = "8,10";
      margin = "10";
    };
  };

  programs.swaylock = {
    enable = true;
    settings = {
      indicator-radius = 60;
      indicator-thickness = 4;
      show-failed-attempts = true;
    };
  };

  home.packages = with pkgs; [
    wl-clipboard
    grim
    slurp
    wlopm
    swayidle
    libnotify
    xdg-utils
  ];
}
