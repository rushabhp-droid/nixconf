# nixconf

Another NixOS Configuration based on the [dendritic pattern](https://github.com/mightyiam/dendritic).

> NOTE: I am a complete beginner in the nix-language.

## Devices

- israel: MSI Katana 15 HX B14WEK (main laptop)
- telaviv: Alternate RIG

## Flake Modules Used

- [flake-parts](https://flake.parts)
- [import-tree](https://import-tree.denful.dev/) recursively import all the .nix files in a directory
- [disko](https://github.com/nix-community/disko) declarative disk configuration
- [treefmt-nix](https://github.com/numtide/treefmt-nix) handles the formatting (run: `nix fmt`)
- [home-manager](https://nix-community.github.io/home-manager/) declarative home

## Project Tree

```
nixconf
├── flake.lock
├── flake.nix
├── modules
│   ├── flake-parts
│   │   ├── git-hooks.nix
│   │   ├── systems.nix
│   │   └── treefmt.nix
│   ├── home
│   │   ├── desktop
│   │   └── programs
│   ├── hosts
│   │   ├── israel
│   │   │   ├── configuration.nix
│   │   │   ├── default.nix
│   │   │   ├── disko.nix
│   │   │   └── hardware.nix
│   │   └── telaviv
│   │       ├── configuration.nix
│   │       └── default.nix
│   └── nixos
│       ├── core
│       │   ├── boot.nix
│       │   ├── default.nix
│       │   ├── networking.nix
│       │   ├── nix.nix
│       │   └── sound.nix
│       ├── flatpak.nix
│       ├── hardware
│       │   ├── bluetooth.nix
│       │   ├── intel.nix
│       │   ├── nvidia
│       │   │   └── default.nix
│       │   └── power.nix
│       ├── users
│       │   └── rushabhp.nix
│       └── zram.nix
└── README.md
```
