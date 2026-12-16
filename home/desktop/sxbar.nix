{
  config,
  pkgs,
  ...
}:

let
  c = config.lib.stylix.colors;
in
{
  home.packages = [ pkgs.sxbar ];

  xdg.configFile."sxbar/sxbarc".text = ''
    font = Iosevka Custom:size=10
    height = 22
    padding = 8
    position = top

    background = 0x${c.base00}
    foreground = 0x${c.base05}
    accent = 0x${c.base0D}

    modules-left = workspaces title
    modules-right = battery memory datetime
  '';
}
