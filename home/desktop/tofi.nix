{ config, ... }:

let
  c = config.lib.stylix.colors.withHashtag;
in
{
  programs.tofi = {
    enable = true;
    settings = {
      font = "Iosevka Custom";
      font-size = 11;
      hint-font = false;

      width = 520;
      height = 300;
      anchor = "center";
      corner-radius = 0;

      border-width = 2;
      border-color = c.base0D;
      outline-width = 1;
      outline-color = c.base03;

      background-color = c.base00;
      text-color = c.base05;
      prompt-text = "EXEC > ";
      prompt-color = c.base0D;

      selection-color = c.base00;
      selection-background = c.base0D;
      selection-background-padding = "2, 6";
      selection-match-color = c.base0B;

      padding-top = 14;
      padding-bottom = 14;
      padding-left = 18;
      padding-right = 18;
      result-spacing = 6;
      num-results = 8;
      fuzzy-match = true;
    };
  };
}
