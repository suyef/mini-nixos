{
  lib,
  stdenv,
  pkg-config,
  ncurses,
  xorg,
  fontconfig,
  freetype,
  harfbuzz,
  imlib2,
  src,
}:

let
  enabledPatches = [
    "ALPHA_PATCH"
    "ANYSIZE_PATCH"
    "BOLD_IS_NOT_BRIGHT_PATCH"
    "BOXDRAW_PATCH"
    "CLIPBOARD_PATCH"
    "COPYURL_PATCH"
    "DELKEY_PATCH"
    "DYNAMIC_CURSOR_COLOR_PATCH"
    "FIXKEYBOARDINPUT_PATCH"
    "FONT2_PATCH"
    "KEYBOARDSELECT_PATCH"
    "LIGATURES_PATCH"
    "NEWTERM_PATCH"
    "OPENURLONCLICK_PATCH"
    "OSC133_PATCH"
    "REFLOW_PATCH"
    "SCROLLBACK_MOUSE_PATCH"
    "SCROLLBACK_MOUSE_ALTSCREEN_PATCH"
    "SIXEL_PATCH"
    "SYNC_PATCH"
    "UNDERCURL_PATCH"
    "WIDE_GLYPHS_PATCH"
    "XRESOURCES_PATCH"
  ];

  enablePatchScript = lib.concatMapStringsSep "\n" (
    p: ''sed -i -E 's/^#define[[:space:]]+${p}[[:space:]]+0/#define ${p} 1/' patches.def.h''
  ) enabledPatches;
in
stdenv.mkDerivation {
  pname = "st-flexipatch";
  version = "unstable";

  inherit src;

  nativeBuildInputs = [
    pkg-config
    ncurses
  ];

  buildInputs = [
    xorg.libX11
    xorg.libXft
    xorg.libXrender
    xorg.libXext
    fontconfig
    freetype
    harfbuzz
    imlib2
  ];

  NIX_CFLAGS_COMPILE = "-Wno-unused-result";

  postPatch = ''
    ${enablePatchScript}

    sed -i -E \
      -e 's/^#[[:space:]]*(HBINC|HBLIBS|LIGATURES_[A-Z]+|SIXEL_[A-Z]+|IMLIB2[A-Z_]*|XRENDER[A-Z_]*|BOXDRAW[A-Z_]*)/\1/' \
      -e 's|^X11INC = .*|X11INC = ${xorg.libX11.dev}/include|' \
      -e 's|^X11LIB = .*|X11LIB = ${xorg.libX11.out}/lib|' \
      config.mk
    echo 'LIBS += -lImlib2 -lXrender' >> config.mk

    sed -i -E \
      -e 's|^static char \*font = .*;|static char *font = "Iosevka Custom:pixelsize=15:antialias=true:autohint=true";|' \
      -e 's|^[[:space:]]*"Inconsolata for Powerline:pixelsize=12:antialias=true:autohint=true",|\t"Symbols Nerd Font Mono:pixelsize=15:antialias=true:autohint=true",|' \
      -e 's|^float alpha = .*;|float alpha = 1.0;|' \
      config.def.h
  '';

  TERMINFO = "${placeholder "out"}/share/terminfo";

  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
    "PREFIX=$(out)"
  ];

  preInstall = ''
    mkdir -p $out/share/terminfo
  '';

  installFlags = [
    "PREFIX=$(out)"
  ];

  meta = with lib; {
    description = "Full-featured suckless terminal (st-flexipatch)";
    homepage = "https://github.com/bakkeby/st-flexipatch";
    license = licenses.mit;
    platforms = platforms.linux;
    mainProgram = "st";
  };
}
