{
  lib,
  stdenv,
  pkg-config,
  xorg,
  fontconfig,
  freetype,
  src,
}:

let
  enabledPatches = [
    "BORDER_PATCH"
    "CASEINSENSITIVE_PATCH"
    "CENTER_PATCH"
    "FUZZYMATCH_PATCH"
    "FUZZYHIGHLIGHT_PATCH"
    "LINE_HEIGHT_PATCH"
    "MOUSE_SUPPORT_PATCH"
    "NAVHISTORY_PATCH"
    "NUMBERS_PATCH"
    "PASSWORD_PATCH"
    "XRESOURCES_PATCH"
  ];

  enablePatchScript = lib.concatMapStringsSep "\n" (
    p: ''sed -i -E 's/^#define[[:space:]]+${p}[[:space:]]+0/#define ${p} 1/' patches.def.h''
  ) enabledPatches;
in
stdenv.mkDerivation {
  pname = "dmenu-flexipatch";
  version = "unstable";

  inherit src;

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    xorg.libX11
    xorg.libXinerama
    xorg.libXft
    fontconfig
    freetype
  ];

  NIX_CFLAGS_COMPILE = "-I${freetype.dev}/include/freetype2";

  postPatch = ''
    ${enablePatchScript}

    sed -i -E \
      -e 's|^X11INC = .*|X11INC = ${xorg.libX11.dev}/include|' \
      -e 's|^X11LIB = .*|X11LIB = ${xorg.libX11.out}/lib|' \
      -e 's|^FREETYPEINC = .*|FREETYPEINC = ${freetype.dev}/include/freetype2|' \
      config.mk
    echo 'LIBS += -lm' >> config.mk

    sed -i -E \
      -e 's|"monospace:size=10"|"Iosevka Custom:size=10"|' \
      -e 's|"monospace:size=10",|"Iosevka Custom:size=10",|' \
      -e 's|\[SchemeNorm\] = \{ "#bbbbbb", "#222222" \}|[SchemeNorm] = { "#d6d0c0", "#09080c" }|' \
      -e 's|\[SchemeSel\] = \{ "#eeeeee", "#005577" \}|[SchemeSel] = { "#09080c", "#e8871e" }|' \
      -e 's|\[SchemeSelHighlight\] = \{ "#ffc978", "#005577" \}|[SchemeSelHighlight] = { "#09080c", "#5eb85b" }|' \
      -e 's|\[SchemeNormHighlight\] = \{ "#ffc978", "#222222" \}|[SchemeNormHighlight] = { "#e8871e", "#09080c" }|' \
      -e 's|\[SchemeOut\] = \{ "#000000", "#00ffff" \}|[SchemeOut] = { "#09080c", "#52a3ad" }|' \
      -e 's|^static unsigned int lineheight = 0;|static unsigned int lineheight = 26;|' \
      -e 's|^static unsigned int border_width = 0;|static unsigned int border_width = 2;|' \
      config.def.h
  '';

  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
    "PREFIX=$(out)"
  ];

  installFlags = [
    "PREFIX=$(out)"
  ];

  meta = with lib; {
    description = "Patched suckless dynamic menu (dmenu-flexipatch)";
    homepage = "https://github.com/bakkeby/dmenu-flexipatch";
    license = licenses.mit;
    platforms = platforms.linux;
    mainProgram = "dmenu";
  };
}
