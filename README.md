# nixconf

Another NixOS Configuration based on the [dendritic pattern](https://github.com/mightyiam/dendritic).

> NOTE: I am a complete beginner in the nix-language.

## Devices

- israel - MSI Katana 15 HX B14WEK (main laptop)

## Flake Modules Used

- [flake-parts](https://flake.parts)
- [import-tree](https://import-tree.denful.dev/)
- [home-manager](https://nix-community.github.io/home-manager/)

## Project Tree

```
nixconf
├── flake.lock
├── flake.nix
├── modules
│   ├── flake-parts
│   │   ├── systems.nix
│   │   └── treefmt.nix
│   ├── home
│   ├── hosts
│   │   └── israel
│   │       ├── configuration.nix
│   │       ├── default.nix
│   │       ├── disko.nix
│   │       └── hardware.nix
│   └── nixos
│       ├── core
│       │   ├── boot.nix
│       │   ├── networking.nix
│       │   ├── nix.nix
│       │   └── sound.nix
│       ├── hardware
│       │   ├── bluetooth.nix
│       │   ├── nvidia
│       │   │   └── default.nix
│       │   └── power.nix
│       └── users
│           └── rushabhp.nix
└── README.md
```
