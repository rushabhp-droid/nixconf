# nixconf

Another NixOS Configuration based on the [dendritic pattern](https://github.com/mightyiam/dendritic).

> NOTE: I am a complete beginner in the nix-language.
> AI Tools are only used for documentation related tasks.
> This is manually written by me.

## Devices

- israel: MSI Katana 15 HX B14WEK (main laptop)

## Install

```sh
# 1. Disk Partitioning & Mounting
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- \
  --mode destroy,format,mount \
  --flake github:rushabhp-droid/nixconf#israel

# 2. Provision the sops-nix age private key into the target root
sudo mkdir -p /mnt/var/lib/sops-nix
sudo chmod 700 /mnt/var/lib/sops-nix
sudo cp /path/to/key.txt /mnt/var/lib/sops-nix/key.txt
sudo chown root:root /mnt/var/lib/sops-nix/key.txt
sudo chmod 400 /mnt/var/lib/sops-nix/key.txt

# 3. Install NixOS
sudo nixos-install --flake github:rushabhp-droid/nixconf#israel \
  --accept-flake-config \
  --no-root-password
```

> NOTE: `users.mutableUsers = false` and `neededForUsers = true` require the age private key to exist at `/var/lib/sops-nix/key.txt` on the target system (i.e. `/mnt/var/lib/sops-nix/key.txt` before installing/rebooting) so `sops-nix` can decrypt the `root` and `rushabhp` passwords. Without it, neither account will have a usable password on first boot.

## Flake Modules Used

- [flake-parts](https://flake.parts) distributed framework for writing Nix Flakes.
- [import-tree](https://import-tree.denful.dev/) recursively import all the .nix files in a directory
- [disko](https://github.com/nix-community/disko) declarative disk configuration
- [treefmt-nix](https://github.com/numtide/treefmt-nix) handles the formatting (run: `nix fmt`)
- [home-manager](https://nix-community.github.io/home-manager/) declarative home
- [sops-nix](https://github.com/Mic92/sops-nix) declarative secrets management (age)
- [pollen](https://github.com/noctalia-dev/pollen) Luciole file manager (paired with nixpkgs Niri, `xwayland-satellite`, `greetd` + `tuigreet`, `pinentry-gnome3`, and `qt6ct`)
- [noctalia](https://github.com/noctalia-dev/noctalia) Noctalia v5 desktop shell (built-in polkit agent, launcher calculator, screenshots, lockscreen, idle management, and theming)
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
│   ├── base
│   │   ├── boot.nix
│   │   ├── core.nix
│   │   ├── kernel.nix
│   │   ├── networking.nix
│   │   ├── nix.nix
│   │   ├── sops.nix
│   │   ├── sound.nix
│   │   └── zram.nix
│   ├── desktop
│   │   ├── niri.nix
│   │   ├── noctalia.nix
│   │   └── theme.nix
│   ├── flake-parts
│   │   ├── disko.nix
│   │   ├── git-hooks.nix
│   │   ├── home-manager.nix
│   │   ├── modules.nix
│   │   ├── systems.nix
│   │   └── treefmt.nix
│   ├── flatpak.nix
│   ├── gaming.nix
│   ├── hardware
│   │   ├── arma.nix
│   │   ├── bluetooth.nix
│   │   ├── intel.nix
│   │   ├── librepods.nix
│   │   ├── nvidia.nix
│   │   └── power.nix
│   ├── hosts
│   │   └── israel
│   │       ├── default.nix
│   │       ├── disko.nix
│   │       ├── flatpak.nix
│   │       ├── hardware.nix
│   │       └── niri.nix
│   ├── programs
│   │   ├── direnv.nix
│   │   ├── git.nix
│   │   ├── helix.nix
│   │   ├── kitty.nix
│   │   ├── llms.nix
│   │   ├── obsidian
│   │   │   ├── appearance.nix
│   │   │   ├── core-plugins.nix
│   │   │   ├── default.nix
│   │   │   ├── plugins
│   │   │   │   ├── git.nix
│   │   │   │   ├── style-manager.nix
│   │   │   │   └── templater.nix
│   │   │   ├── scripts
│   │   │   │   └── table_of_contents.js
│   │   │   ├── scripts.nix
│   │   │   ├── themes.nix
│   │   │   └── vaults.nix
│   │   ├── spotify.nix
│   │   ├── zen.nix
│   │   └── zsh.nix
│   └── users
│       └── rushabhp.nix
├── packages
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
