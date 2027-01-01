{
  lib,
  fetchurl,
  runCommand,
}: let
  version = "2.45.0";
  baseUrl = "https://github.com/Vinzent03/obsidian-git/releases/download/${version}";

  mainJs = fetchurl {
    url = "${baseUrl}/main.js";
    hash = "sha256-UlTrAOA0C8UQQOw12QvbtWsKg40y0Qe9JZyp1qic79c=";
  };

  manifest = fetchurl {
    url = "${baseUrl}/manifest.json";
    hash = "sha256-eyrRjL134Ze5g+ZDodhQUu2DHmciWYBaZdZG81dI4uM=";
  };

  styles = fetchurl {
    url = "${baseUrl}/styles.css";
    hash = "sha256-+6XViRWwNPmhZmLHXr6o7h3xuh1EQa8LAimB1ZgnuzY=";
  };
in
  runCommand "obsidian-git-${version}" {
    meta = {
      description = "Integrate Git version control with automatic backup and other advanced features for Obsidian";
      homepage = "https://github.com/Vinzent03/obsidian-git";
      license = lib.licenses.mit;
    };
  } ''
    mkdir -p $out
    cp ${mainJs} $out/main.js
    cp ${manifest} $out/manifest.json
    cp ${styles} $out/styles.css
  ''
