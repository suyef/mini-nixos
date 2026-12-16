{
  lib,
  stdenv,
  pkg-config,
  xorg,
  fontconfig,
  freetype,
  src,
}:

stdenv.mkDerivation {
  pname = "sxbar";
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
    substituteInPlace Makefile \
      --replace-warn "-I/usr/X11R6/include" "" \
      --replace-warn "-I/usr/X11R6/include/freetype2" "" \
      --replace-warn "-I/usr/include/freetype2" "" \
      --replace-warn "-L/usr/X11R6/lib" ""
  '';

  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
    "PREFIX=$(out)"
  ];

  installFlags = [
    "PREFIX=$(out)"
  ];

  meta = with lib; {
    description = "Minimal X11 status bar";
    homepage = "https://github.com/uint23/sxbar";
    license = licenses.mit;
    platforms = platforms.linux;
    mainProgram = "sxbar";
  };
}
