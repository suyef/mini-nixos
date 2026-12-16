{
  lib,
  stdenvNoCC,
  grub2,
  python3Minimal,
  iosevka-custom,
  colors,
}:

let
  themeTxt = ''
    desktop-color: "#${colors.base00}"
    title-text: ""
    terminal-font: "Iosevka 14"
    terminal-left: "0"
    terminal-top: "0"
    terminal-width: "100%"
    terminal-height: "100%"

    + label {
      left = 15%
      top = 14%
      width = 70%
      align = "left"
      text = "MAGI // WIRED SYSTEM LOADER"
      font = "Iosevka Bold 22"
      color = "#${colors.base0D}"
    }

    + label {
      left = 15%
      top = 19%
      width = 70%
      align = "left"
      text = "NODE: THINKPAD X201   //   MODE: NORMAL   //   STATUS: READY"
      font = "Iosevka 14"
      color = "#${colors.base0B}"
    }

    + boot_menu {
      left = 15%
      top = 26%
      width = 70%
      height = 48%
      item_font = "Iosevka 16"
      selected_item_font = "Iosevka Bold 16"
      item_color = "#${colors.base05}"
      selected_item_color = "#${colors.base00}"
      item_height = 32
      item_padding = 12
      item_spacing = 6
      icon_width = 0
      icon_height = 0
      item_icon_space = 0
      menu_pixmap_style = "menu_*.png"
      selected_item_pixmap_style = "select_*.png"
      scrollbar = false
    }

    + progress_bar {
      id = "__timeout__"
      left = 15%
      top = 78%
      width = 70%
      height = 24
      font = "Iosevka 14"
      text = "AUTO-BOOT IN %dS"
      text_color = "#${colors.base05}"
      fg_color = "#${colors.base0D}"
      bg_color = "#${colors.base01}"
      border_color = "#${colors.base03}"
    }

    + label {
      left = 15%
      top = 86%
      width = 70%
      align = "left"
      text = "[UP/DOWN] SELECT    [ENTER] BOOT    [E] EDIT    [C] CONSOLE"
      font = "Iosevka 14"
      color = "#${colors.base03}"
    }
  '';

  genAssets = ''
    import struct, zlib, sys

    out = sys.argv[1]

    def hex_rgb(h):
        return (int(h[0:2], 16), int(h[2:4], 16), int(h[4:6], 16))

    def write_png(path, rgb):
        r, g, b = rgb
        raw = b"\x00" + bytes([r, g, b])
        def chunk(tag, data):
            return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data) & 0xffffffff)
        ihdr = struct.pack(">IIBBBBB", 1, 1, 8, 2, 0, 0, 0)
        data = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr) + chunk(b"IDAT", zlib.compress(raw)) + chunk(b"IEND", b"")
        with open(path, "wb") as f:
            f.write(data)

    bg = hex_rgb("${colors.base01}")
    border = hex_rgb("${colors.base03}")
    accent = hex_rgb("${colors.base0D}")

    write_png(f"{out}/menu_c.png", bg)
    for edge in ["n", "s", "e", "w", "ne", "nw", "se", "sw"]:
        write_png(f"{out}/menu_{edge}.png", border)

    for part in ["c", "n", "s", "e", "w", "ne", "nw", "se", "sw"]:
        write_png(f"{out}/select_{part}.png", accent)
  '';
in
stdenvNoCC.mkDerivation {
  pname = "wired-magi-grub-theme";
  version = "1.0";

  dontUnpack = true;

  nativeBuildInputs = [
    grub2
    python3Minimal
  ];

  installPhase = ''
    mkdir -p $out

    regular_ttf=$(find ${iosevka-custom}/share/fonts -type f -iname '*regular*.ttf' ! -iname '*condensed*' | head -n1)
    [ -n "$regular_ttf" ] || regular_ttf=$(find ${iosevka-custom}/share/fonts -type f -iname '*.ttf' | head -n1)
    bold_ttf=$(find ${iosevka-custom}/share/fonts -type f -iname '*bold*.ttf' ! -iname '*condensed*' ! -iname '*italic*' | head -n1)
    [ -n "$bold_ttf" ] || bold_ttf="$regular_ttf"

    grub-mkfont --name="Iosevka 14" --size=14 -o $out/iosevka-14.pf2 "$regular_ttf"
    grub-mkfont --name="Iosevka 16" --size=16 -o $out/iosevka-16.pf2 "$regular_ttf"
    grub-mkfont --name="Iosevka Bold 16" --size=16 -o $out/iosevka-bold-16.pf2 "$bold_ttf"
    grub-mkfont --name="Iosevka Bold 22" --size=22 -o $out/iosevka-bold-22.pf2 "$bold_ttf"

    python3 -c ${lib.escapeShellArg genAssets} "$out"

    cat > $out/theme.txt <<'EOF'
    ${themeTxt}
    EOF
  '';
}
