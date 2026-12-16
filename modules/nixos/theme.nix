{
  config,
  pkgs,
  ...
}:

{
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
        package = pkgs.iosevka-custom;
        name = "Iosevka Custom";
      };
      sansSerif = {
        package = pkgs.iosevka-custom;
        name = "Iosevka Custom";
      };
      serif = {
        package = pkgs.iosevka-custom;
        name = "Iosevka Custom";
      };
      emoji = {
        package = pkgs.nerd-fonts.symbols-only;
        name = "Symbols Nerd Font Mono";
      };
      sizes = {
        applications = 10;
        desktop = 10;
        popups = 10;
        terminal = 11;
      };
    };

    targets = {
      console.enable = true;
      fontconfig.enable = true;
    };
  };

  boot.loader.grub.theme = pkgs.callPackage ../../pkgs/grub-theme.nix {
    colors = config.lib.stylix.colors;
  };
}
