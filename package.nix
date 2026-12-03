# GitHub Notifier for NixOS and Nix:  pkgs.callPackage ./package.nix { }
# The package starts it at login for everyone who has it installed
# (etc/xdg/autostart), and puts gh on its PATH.
{ lib, stdenv, python3, gtk3, gobject-introspection, wrapGAppsHook3, gh, xdg-utils }:

stdenv.mkDerivation {
  pname = "github-notifier";
  version = "1.0";
  src = ./.;
  nativeBuildInputs = [ gobject-introspection wrapGAppsHook3 ];
  buildInputs = [ gtk3 (python3.withPackages (p: [ p.pygobject3 ])) ];
  dontBuild = true;
  installPhase = ''
    install -Dm755 github-notifier $out/bin/github-notifier
    install -Dm644 data/github-notifier.desktop $out/share/applications/github-notifier.desktop
    install -Dm644 data/github-notifier-autostart.desktop $out/etc/xdg/autostart/github-notifier.desktop
  '';
  preFixup = ''
    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ gh xdg-utils ]})
  '';
  meta = {
    description = "See and answer what people do in your GitHub repositories, built for screen readers";
    license = lib.licenses.gpl3Plus;
    mainProgram = "github-notifier";
    platforms = lib.platforms.linux;
  };
}
