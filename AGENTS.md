# AGENTS.md

## Architecture (dendritic flake)

- `flake.nix` is only inputs + `inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree [./modules])`. Every `.nix` file under `modules/` is auto-imported; there is no central imports list. Expose new config as `flake.nixosModules.<name>`, `flake.homeModules.<name>`, `perSystem`, etc.
- Multiple files defining the same `flake.nixosModules.<name>` or `flake.homeModules.<name>` are merged by flake-parts. Grep for the attribute name, not just the filename (e.g. `core` across `modules/nixos/core/*.nix`, `israelConfig` in `configuration.nix` + `hardware.nix`, `pollen`).
- Only host is `israel`: `modules/hosts/israel/default.nix` builds it from `self.nixosModules.israelConfig`; `configuration.nix` lists the imports, `disko.nix` owns the `/dev/nvme0n1` Btrfs subvolumes (`@`, `@home`, `@nix`, `@log`).
- Home-manager is wired through a NixOS module (`modules/flake-parts/home-manager.nix`: `useGlobalPkgs`, `useUserPackages`, `backupFileExtension = "bak"`). `modules/nixos/users/rushabhp.nix` sets `home-manager.users.rushabhp = self.homeModules.users-rushabhp`, which imports the `flake.homeModules.*`; there are no `homeConfigurations` outputs.
- `packages/` holds local `pkgs.callPackage` derivations, not flake `packages.*` outputs: `packages/obsidian/plugins/{git,style-manager,templater}` and `packages/obsidian/themes/flexoki` (fetched GitHub release assets).
- Only `x86_64-linux` is supported (`modules/flake-parts/systems.nix`).

## Commands

- `nix flake check` — main verification; checks `treefmt` + `pre-commit` and evaluates `nixosConfigurations.israel`. Passes locally without secrets.
- `nix fmt` — treefmt with alejandra, statix, deadnix, prettier (`projectRootFile = "flake.nix"`).
- `nix develop` — devShell installs the treefmt pre-commit hook via `shellHook` (`modules/flake-parts/git-hooks.nix`).
- `nix build --no-link --print-out-paths .#nixosConfigurations.israel.config.system.build.toplevel` — full system build; CI (`.github/workflows/cachix.yml`, manual `workflow_dispatch` only) runs `nix flake check`, then builds/pushes this to the `kryptoaries` Cachix cache.
- `nix flake update` — update pinned inputs in `flake.lock` (`nixpkgs` tracks nixos-unstable).
- Install: `sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount --flake github:rushabhp-droid/nixconf#israel`, then `sudo nixos-install --flake github:rushabhp-droid/nixconf#israel --accept-flake-config` (accepts the Cachix substituters in `flake.nix` `nixConfig`).

## Gotchas

- Secrets are managed with `sops-nix` (`modules/nixos/core/sops.nix`, `.sops.yaml`, `secrets/secrets.yaml`), using the age key at `/var/lib/sops-nix/key.txt` (`sshKeyPaths = []`). It sets `users.mutableUsers = false` and supplies `hashedPasswordFile` for `root` (`root-password`) and `rushabhp` (`rushabhp-password`), plus `github-access` rendered to `/etc/nix/access-tokens.conf` and loaded via `!include` in `modules/nixos/core/nix.nix`. `modules/flake-parts/treefmt.nix` excludes `secrets/**`.
- Pollen/Umbriel is split: the NixOS module (`modules/desktop/pollen/default.nix`) enables Umbriel (`umbriel`, `xdg-desktop-portal-umbriel`), installs `pollen-session`, `pollen-desktop`, `pollen-settings`, `luciole`, `pollen-calc`, `pinentry-pollen`, `gpu-screen-recorder`, and `libheif` (`+ libheif.out` for `share/thumbnailers/heif.thumbnailer`), plus `pkgs.xdg-desktop-portal-gtk` in `xdg.portal.extraPortals` per upstream packaging requirements, and imports upstream `inputs.pollen.nixosModules.pollen-login` (`services.displayManager.pollen-login.enable = true; keyring = "gnome";`, `defaultSession = "pollen"`, which also supplies `pollen-greeter` for the display manager and lock screen and manages its user/tmpfiles/PAM/systemd unit with `restartIfChanged = false`), while the home module (`modules/desktop/pollen/home.nix`) imports `inputs.pollen.homeModules.{pollen,umbriel}` with `package = null` and configures `programs.pollen.settings` (`~/.config/pollen/config.toml`) and `programs.umbriel.settings` (`~/.config/umbriel/config.toml`, optionally including `pollen-theme.toml` and host-specific `host.toml`).
- Because declaring `~/.config/umbriel/config.toml` disables Umbriel's built-in default shortcuts and theme include, keep `[include.optional].files = ["pollen-theme.toml", "host.toml"]` and explicit `[keybinds]` there; validate generated configs with `umbriel config validate -c <path>`.
- `~/.config/pollen/config.toml` uses community template IDs (`kitty`, `helix`, `btop`) fetched from `noctalia-dev/pollen-templates` at runtime (`pollen-theme` theme names in `zsh.nix`, `kitty.nix`, and `helix.nix`). `qt.platformTheme.name` is intentionally unset so Pollen can manage Qt theming natively.
- `pollen` intentionally tracks `github:noctalia-dev/pollen/cachix` without `inputs.nixpkgs.follows` to preserve binary cache hits from `noctalia.cachix.org`.
- CI is GitHub Actions only (`.github/workflows/cachix.yml`).
- `zen-browser` intentionally follows root `nixpkgs` for Firefox compatibility (see comment in `flake.nix`).
