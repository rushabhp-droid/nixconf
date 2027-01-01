{
  lib,
  fetchurl,
  runCommand,
}: let
  version = "0.6.0";
  baseUrl = "https://github.com/emarpiee/obsidian-style-manager/releases/download/${version}";

  mainJs = fetchurl {
    url = "${baseUrl}/main.js";
    hash = "sha256-L9ZvikgR8yOKR74zjBd6j4D9G6JFAZ2C720obp9c3G0=";
  };

  manifest = fetchurl {
    url = "${baseUrl}/manifest.json";
    hash = "sha256-vcR2adKB/FuFxSa0YpCftkD47HVEzlo+fOplEfI7gsg=";
  };

  styles = fetchurl {
    url = "${baseUrl}/styles.css";
    hash = "sha256-udLno3Kzh3PDg9SCnf8mfnEOOSTgmMa17Ekmur73X0Y=";
  };
in
  runCommand "obsidian-style-manager-${version}" {
    meta = {
      description = "Advanced controls for managing Obsidian themes, CSS snippets, and style settings";
      homepage = "https://github.com/emarpiee/obsidian-style-manager";
      license = lib.licenses.gpl3Only;
    };
  } ''
    mkdir -p $out
    cp ${mainJs} $out/main.js
    cp ${manifest} $out/manifest.json
    cp ${styles} $out/styles.css
  ''
