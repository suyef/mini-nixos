{ ... }:

{
  stylix.targets.foot.fonts.enable = false;

  programs.foot = {
    enable = true;
    server.enable = false;

    settings = {
      main = {
        term = "foot";
        font = "Tamzen:pixelsize=16,Symbols Nerd Font Mono:pixelsize=16";
        pad = "6x6";
      };
      scrollback = {
        lines = 10000;
      };
      cursor = {
        style = "block";
        blink = "no";
      };
      mouse = {
        hide-when-typing = "yes";
      };
    };
  };
}
