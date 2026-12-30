# nixconf

Another NixOS Configuration based on the [dendritic pattern](https://github.com/mightyiam/dendritic).

> NOTE: I am a complete beginner in the nix-language.

## Devices

- israel: MSI Katana 15 HX B14WEK (main laptop)

## Install

```sh
# Clone the config
nix-shell -p git --run "git clone https://codeberg.org/kryptoaries/nixconf.git /tmp/nixconf"
cd /tmp/nixconf

# Disk Partitioning
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- \
  --mode destroy,format,mount \
  --flake .#israel

# Install NixOS
sudo nixos-install --flake .#israel --accept-flake-config
```

## Flake Modules Used

- [flake-parts](https://flake.parts) distributed framework for writing Nix Flakes.
- [import-tree](https://import-tree.denful.dev/) recursively import all the .nix files in a directory
- [disko](https://github.com/nix-community/disko) declarative disk configuration
- [treefmt-nix](https://github.com/numtide/treefmt-nix) handles the formatting (run: `nix fmt`)
- [home-manager](https://nix-community.github.io/home-manager/) declarative home
- [sops-nix](https://github.com/Mic92/sops-nix) atomic secret provisioning
- [librepods-next](https://github.com/rushabhp-droid/librepods-next) AirPods manager for Linux (native PipeWire, TOML config)

## Project Tree

```
nixconf
├── .gitignore
├── .sops.yaml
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
│   │       ├── git.nix
│   │       ├── helix.nix
│   │       ├── kitty.nix
│   │       ├── librepods.nix
│   │       ├── llms.nix
│   │       ├── obsidian.nix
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
│       │   ├── secrets.nix
│       │   └── sound.nix
│       ├── flatpak.nix
│       ├── gaming.nix
│       ├── hardware
│       │   ├── arma.nix
│       │   ├── bluetooth.nix
│       │   ├── intel.nix
│       │   ├── nvidia
│       │   │   └── default.nix
│       │   └── power.nix
│       ├── users
│       │   └── rushabhp.nix
│       └── zram.nix
├── packages
│   ├── obsidian-git
│   │   └── default.nix
│   └── templater-obsidian
│       └── default.nix
├── README.md
├── secrets
│   └── secrets.yaml
└── wallpapers
    └── office-computer.png
```
