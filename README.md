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
../nixconf
├── flake.lock
├── flake.nix
├── hosts
│   └── israel
│       ├── config.nix
│       ├── disk-config.nix
│       └── hwd-config.nix
├── lib
│   └── parts.nix
├── modules
│   ├── home
│   └── system
│       └── core
│           └── networking.nix
└── README.md
```
