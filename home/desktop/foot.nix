{ ... }:

{
  programs.foot = {
    enable = true;
    server.enable = false;

    settings = {
      main = {
        term = "foot";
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
