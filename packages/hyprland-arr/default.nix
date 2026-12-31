{
  lib,
  stdenvNoCC,
  makeWrapper,
  coreutils,
  gnugrep,
  hyprland,
  jq,
  systemd,
  upower,
}:
stdenvNoCC.mkDerivation {
  pname = "hyprland-arr";
  version = "0.1.0";

  src = ./scripts;

  nativeBuildInputs = [makeWrapper];

  installPhase = ''
    runHook preInstall
    install -Dm755 arr.sh $out/bin/hyprland-arr
    wrapProgram $out/bin/hyprland-arr \
      --prefix PATH : ${lib.makeBinPath [coreutils gnugrep hyprland jq systemd upower]}
    runHook postInstall
  '';

  meta = {
    description = "Automatically switch Hyprland refresh rate on AC/battery changes";
    mainProgram = "hyprland-arr";
    platforms = lib.platforms.linux;
  };
}
