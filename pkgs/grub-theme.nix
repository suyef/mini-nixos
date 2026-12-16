{
  lib,
  stdenvNoCC,
  grub2,
  python3Minimal,
  tamzen,
  colors,
}:

let
  themeTxt = ''
    desktop-color: "#${colors.base00}"
    title-text: ""
    terminal-font: "Tamzen 16"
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
      font = "Tamzen Bold 20"
      color = "#${colors.base0D}"
    }

    + label {
      left = 15%
      top = 19%
      width = 70%
      align = "left"
      text = "NODE: THINKPAD X201   //   MODE: NORMAL   //   STATUS: READY"
      font = "Tamzen 16"
      color = "#${colors.base0B}"
    }

    + boot_menu {
      left = 15%
      top = 26%
      width = 70%
      height = 48%
      item_font = "Tamzen 16"
      selected_item_font = "Tamzen Bold 16"
      item_color = "#${colors.base05}"
      selected_item_color = "#${colors.base00}"
      item_height = 30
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
      font = "Tamzen 16"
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
      font = "Tamzen 16"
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

    pick_font() {
      local pattern="$1"
      find ${tamzen}/share/fonts -type f \( -name "$pattern.otb" -o -name "$pattern.bdf" -o -name "$pattern.ttf" \) | head -n1
    }

    reg16=$(pick_font "Tamzen8x16r")
    [ -n "$reg16" ] || reg16=$(find ${tamzen}/share/fonts -type f \( -name '*.otb' -o -name '*.bdf' -o -name '*.ttf' \) | head -n1)
    bold16=$(pick_font "Tamzen8x16b")
    [ -n "$bold16" ] || bold16="$reg16"
    bold20=$(pick_font "Tamzen10x20b")
    [ -n "$bold20" ] || bold20="$bold16"

    grub-mkfont --name="Tamzen 16" -o $out/tamzen-16.pf2 "$reg16"
    grub-mkfont --name="Tamzen Bold 16" -o $out/tamzen-bold-16.pf2 "$bold16"
    grub-mkfont --name="Tamzen Bold 20" -o $out/tamzen-bold-20.pf2 "$bold20"

    python3 -c ${lib.escapeShellArg genAssets} "$out"

    cat > $out/theme.txt <<'EOF'
    ${themeTxt}
    EOF
  '';
}
