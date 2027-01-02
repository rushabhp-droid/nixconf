_: {
  flake.modules.homeManager.obsidian = {
    config,
    lib,
    pkgs,
    ...
  }: let
    vaultTarget = "Documents/Notes";
    vaultDir = "${config.home.homeDirectory}/${vaultTarget}";
    vaultRepo = "https://github.com/rushabhp-droid/Vault.git";
    vaultId = builtins.substring 0 16 (builtins.hashString "md5" vaultTarget);
    obsidianConfig = "${config.xdg.configHome}/obsidian/obsidian.json";
  in {
    programs.obsidian.vaults.${vaultTarget}.enable = true;

    home.activation = {
      obsidianCloneVault = lib.hm.dag.entryBetween ["linkGeneration"] ["writeBoundary"] ''
        if [ ! -e ${lib.escapeShellArg vaultDir} ]; then
          run mkdir -p ${lib.escapeShellArg (builtins.dirOf vaultDir)}
          if ! run ${lib.getExe pkgs.git} clone ${lib.escapeShellArg vaultRepo} ${lib.escapeShellArg vaultDir}; then
            echo "warning: failed to clone Obsidian vault from ${vaultRepo}; skipping" >&2
          fi
        elif [ ! -d ${lib.escapeShellArg "${vaultDir}/.git"} ]; then
          echo "warning: ${vaultDir} exists but is not a git repository; skipping clone" >&2
        fi
      '';

      obsidianDefaultVault = lib.hm.dag.entryAfter ["obsidian"] ''
        if [ -f ${lib.escapeShellArg obsidianConfig} ]; then
          if ! ${lib.getExe pkgs.jq} -e '.vaults | to_entries | any(.value.open == true)' ${lib.escapeShellArg obsidianConfig} >/dev/null 2>&1; then
            if [ -z "''${DRY_RUN:-}" ]; then
              (
                tmp="$(mktemp ${lib.escapeShellArg "${obsidianConfig}.XXXXXX"})"
                trap 'rm -f "$tmp"' EXIT
                ${lib.getExe pkgs.jq} --arg id ${lib.escapeShellArg vaultId} '
                  if (.vaults | has($id)) then
                    .vaults[$id].open = true
                  else
                    .
                  end
                ' ${lib.escapeShellArg obsidianConfig} > "$tmp"
                chmod --reference=${lib.escapeShellArg obsidianConfig} "$tmp"
                mv -f "$tmp" ${lib.escapeShellArg obsidianConfig}
              )
            fi
          fi
        fi
      '';
    };
  };
}
