{
  config,
  pkgs,
  ...
}:

let
  c = config.lib.stylix.colors.withHashtag;
in
{
  imports = [
    ./bspwm.nix
    ./sxhkd.nix
    ./sxbar.nix
  ];

  xresources.properties = {
    "dmenu.font" = "Iosevka Custom:size=10";
    "dmenu.background" = c.base00;
    "dmenu.foreground" = c.base05;
    "dmenu.selbackground" = c.base0D;
    "dmenu.selforeground" = c.base00;

    "st.font" = "Iosevka Custom:pixelsize=15:antialias=true:autohint=true";
    "st.alpha" = "1.0";
  };

  home.file.".xserverrc" = {
    executable = true;
    text = ''
      #!/bin/sh
      exec /etc/X11/xinit/xserverrc -keeptty "$@" "vt''${XDG_VTNR:-1}"
    '';
  };

  xsession = {
    enable = true;
    scriptPath = ".xinitrc";

    initExtra = ''
      ${pkgs.xorg.xsetroot}/bin/xsetroot -solid "${c.base00}"
      ${pkgs.xorg.xsetroot}/bin/xsetroot -cursor_name left_ptr
      ${pkgs.xorg.xset}/bin/xset r rate 250 40
      ${pkgs.xorg.xset}/bin/xset dpms 300 450 600
    '';
  };

  services.dunst = {
    enable = true;
    settings = {
      global = {
        frame_width = 1;
        corner_radius = 0;
        offset = "8x30";
        width = 300;
        padding = 8;
        horizontal_padding = 10;
      };
      urgency_low.timeout = 4;
      urgency_normal.timeout = 6;
      urgency_critical.timeout = 0;
    };
  };

  home.packages = with pkgs; [
    st
    dmenu
    slock
    xclip
    maim
    libnotify
    xdg-utils
    xorg.xrandr
    xorg.xset
    xorg.xsetroot
  ];
}
