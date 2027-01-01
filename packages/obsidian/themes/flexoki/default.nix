{
  lib,
  fetchurl,
  runCommand,
}: let
  version = "1.1.0";
  rev = "527685bcf3766d6813b20875832d8fae0d5c89d9";
  baseUrl = "https://raw.githubusercontent.com/kepano/flexoki-obsidian/${rev}";

  manifest = fetchurl {
    url = "${baseUrl}/manifest.json";
    hash = "sha256-604LgUNAdKYBZpsRvswBsDcOlsw8M+ept7QcqHwGk0U=";
  };

  themeCss = fetchurl {
    url = "${baseUrl}/theme.css";
    hash = "sha256-Y9jW65ESX4sHkzOimRzSz4/RDfczK7MEoIYpkXvhcro=";
  };
in
  runCommand "obsidian-flexoki-${version}" {
    meta = {
      description = "An inky color scheme for Obsidian";
      homepage = "https://github.com/kepano/flexoki-obsidian";
      license = lib.licenses.mit;
    };
  } ''
    mkdir -p $out
    cp ${manifest} $out/manifest.json
    cp ${themeCss} $out/theme.css
  ''
