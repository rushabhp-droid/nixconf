{
  lib,
  fetchurl,
  runCommand,
}: let
  version = "2.27.0";
  baseUrl = "https://github.com/SilentVoid13/Templater/releases/download/${version}";

  mainJs = fetchurl {
    url = "${baseUrl}/main.js";
    hash = "sha256-C0oi56OHH5KeGGVtnzx979hYjJ3FhFYguaFuCtt8mi8=";
  };

  manifest = fetchurl {
    url = "${baseUrl}/manifest.json";
    hash = "sha256-qdEN9Ee5zmDnLfd1zqZvJG2sqsHy5QiwI1hVUvCL6QA=";
  };

  styles = fetchurl {
    url = "${baseUrl}/styles.css";
    hash = "sha256-Z6bdLR1t7coSh8M0yohOxBlkM/ccpHOIoL0+rBTPi18=";
  };
in
  runCommand "templater-obsidian-${version}" {
    meta = {
      description = "Advanced templating and automation plugin for Obsidian";
      homepage = "https://github.com/SilentVoid13/Templater";
      license = lib.licenses.gpl3Only;
    };
  } ''
    mkdir -p $out
    cp ${mainJs} $out/main.js
    cp ${manifest} $out/manifest.json
    cp ${styles} $out/styles.css
  ''
