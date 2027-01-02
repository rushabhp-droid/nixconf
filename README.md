# nixconf

Another NixOS Configuration based on the [dendritic pattern](https://github.com/mightyiam/dendritic).

> NOTE: I am a complete beginner in the nix-language.
> AI Tools are only used for documentation related tasks.
> This is manually written by me.

## Devices

- israel: MSI Katana 15 HX B14WEK (main laptop)

## Install

```sh
# Disk Partitioning
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- \
  --mode destroy,format,mount \
  --flake github:rushabhp-droid/nixconf#israel

# Install NixOS
sudo nixos-install --flake github:rushabhp-droid/nixconf#israel --accept-flake-config
```

> NOTE: User/root passwords and the GitHub Nix access token are managed by `sops-nix` (`secrets/secrets.yaml`). Provision the age private key at `/var/lib/sops-nix/key.txt` on the target host before switching so secrets can be decrypted.

## Flake Modules Used

- [flake-parts](https://flake.parts) distributed framework for writing Nix Flakes.
- [import-tree](https://import-tree.denful.dev/) recursively import all the .nix files in a directory
- [disko](https://github.com/nix-community/disko) declarative disk configuration
- [treefmt-nix](https://github.com/numtide/treefmt-nix) handles the formatting (run: `nix fmt`)
- [home-manager](https://nix-community.github.io/home-manager/) declarative home
- [sops-nix](https://github.com/Mic92/sops-nix) declarative secrets management (age)
- [spicetify-nix](https://github.com/Gerg-L/spicetify-nix) themed Spotify client
- [librepods-next](https://github.com/rushabhp-droid/librepods-next) AirPods manager for Linux (native PipeWire, TOML config)

## Project Tree

```
nixconf
├── .github
│   └── workflows
│       └── cachix.yml
├── .gitignore
├── .sops.yaml
├── AGENTS.md
├── flake.lock
├── flake.nix
├── modules
│   ├── desktop
│   │   ├── hyprland
│   │   │   ├── config
│   │   │   │   ├── _animations.nix
│   │   │   │   ├── _binds.nix
│   │   │   │   ├── _general.nix
│   │   │   │   ├── _input.nix
│   │   │   │   ├── _misc.nix
│   │   │   │   ├── _rules.nix
│   │   │   │   └── default.nix
│   │   │   └── default.nix
│   │   ├── noctalia
│   │   │   ├── default.nix
│   │   │   └── greeter.nix
│   │   └── theme.nix
│   ├── flake-parts
│   │   ├── disko.nix
│   │   ├── git-hooks.nix
│   │   ├── home-manager.nix
│   │   ├── systems.nix
│   │   └── treefmt.nix
│   ├── home
│   │   └── programs
│   │       ├── direnv.nix
│   │       ├── git.nix
│   │       ├── helix.nix
│   │       ├── kitty.nix
│   │       ├── llms.nix
│   │       ├── obsidian
│   │       │   ├── _appearance.nix
│   │       │   ├── _core-plugins.nix
│   │       │   ├── _scripts.nix
│   │       │   ├── _themes.nix
│   │       │   ├── _vaults.nix
│   │       │   ├── default.nix
│   │       │   ├── plugins
│   │       │   │   ├── _git.nix
│   │       │   │   ├── _style-manager.nix
│   │       │   │   └── _templater.nix
│   │       │   └── scripts
│   │       │       └── table_of_contents.js
│   │       ├── spotify.nix
│   │       ├── zen.nix
│   │       └── zsh.nix
│   ├── hosts
│   │   └── israel
│   │       ├── configuration.nix
│   │       ├── default.nix
│   │       ├── disko.nix
│   │       └── hardware.nix
│   └── nixos
│       ├── core
│       │   ├── boot.nix
│       │   ├── default.nix
│       │   ├── kernel.nix
│       │   ├── networking.nix
│       │   ├── nix.nix
│       │   ├── sops.nix
│       │   └── sound.nix
│       ├── flatpak.nix
│       ├── gaming.nix
│       ├── hardware
│       │   ├── arma.nix
│       │   ├── bluetooth.nix
│       │   ├── intel.nix
│       │   ├── librepods.nix
│       │   ├── nvidia
│       │   │   └── default.nix
│       │   └── power.nix
│       ├── users
│       │   └── rushabhp.nix
│       └── zram.nix
├── packages
│   ├── hyprland-arr
│   │   ├── default.nix
│   │   └── scripts
│   │       └── arr.sh
│   └── obsidian
│       ├── plugins
│       │   ├── git
│       │   │   └── default.nix
│       │   ├── style-manager
│       │   │   └── default.nix
│       │   └── templater
│       │       └── default.nix
│       └── themes
│           └── flexoki
│               └── default.nix
├── README.md
├── secrets
│   └── secrets.yaml
└── wallpapers
    ├── couch-winter-sky.jpg
    ├── glitch-cat-art.png
    ├── nixos
    │   ├── wallhaven-2y2wg6.png
    │   ├── wallhaven-gw2mel.png
    │   ├── wallhaven-m3j7q9.png
    │   ├── wallhaven-o5ky29.png
    │   ├── wallhaven-p9pd23.png
    │   └── wallhaven-yqkrrx.png
    ├── office-computer.png
    ├── studio-lights.jpg
    ├── wallhaven-1qw1zg.jpg
    ├── wallhaven-1qwxqv.jpg
    ├── wallhaven-21wzqx.jpg
    ├── wallhaven-3qy3vv.jpg
    ├── wallhaven-5yjzv9.jpg
    ├── wallhaven-8g6eyk.jpg
    ├── wallhaven-9o7zlk.jpg
    ├── wallhaven-d8m37m.jpg
    ├── wallhaven-e8p96k.png
    ├── wallhaven-lyrx7y.png
    ├── wallhaven-xe3zkv.jpg
    ├── wallhaven-zp3oyj.png
    ├── wallhaven-zp3z2g.jpg
    └── wallhaven-zp3zeo.jpg
```

## TODO

- [x] Secrets Management (sops-nix)
- [ ] Add Multiple hosts with respective configurations
