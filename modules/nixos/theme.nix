{
  config,
  pkgs,
  ...
}:

let
  # Strip legacy .pcf files so Fontconfig/fcft/Pango always resolve Tamzen's .otb (spacing=100)
  tamzen-otb = pkgs.runCommand "tamzen-otb" { } ''
    mkdir -p $out/share/fonts/misc $out/share/consolefonts
    cp ${pkgs.tamzen}/share/fonts/misc/*.otb $out/share/fonts/misc/
    cp ${pkgs.tamzen}/share/consolefonts/*.psf $out/share/consolefonts/
  '';
in
{
  fonts.fontconfig = {
    allowBitmaps = true;
    useEmbeddedBitmaps = true;
  };

  stylix = {
    enable = true;
    autoEnable = false;
    polarity = "dark";

    # Diegetic 90s CRT / MAGI / Wired Base16 palette
    base16Scheme = {
      scheme = "Wired MAGI";
      author = "custom";
      base00 = "09080c";
      base01 = "141219";
      base02 = "23202d";
      base03 = "544e61";
      base04 = "8d8696";
      base05 = "d6d0c0";
      base06 = "e6e0d0";
      base07 = "f2ede0";
      base08 = "d9383a";
      base09 = "c9643b";
      base0A = "d9b04c";
      base0B = "5eb85b";
      base0C = "52a3ad";
      base0D = "e8871e";
      base0E = "9e6ec9";
      base0F = "a65c4e";
    };

    fonts = {
      monospace = {
        package = tamzen-otb;
        name = "Tamzen";
      };
      sansSerif = {
        package = tamzen-otb;
        name = "Tamzen";
      };
      serif = {
        package = tamzen-otb;
        name = "Tamzen";
      };
      emoji = {
        package = pkgs.nerd-fonts.symbols-only;
        name = "Symbols Nerd Font Mono";
      };
      sizes = {
        applications = 12;
        desktop = 12;
        popups = 12;
        terminal = 12;
      };
    };

    targets = {
      console.enable = true;
      fontconfig.enable = true;
    };
  };
}
