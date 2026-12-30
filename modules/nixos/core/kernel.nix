{inputs, ...}: {
  flake.nixosModules.cachyos-kernel = {pkgs, ...}: {
    nixpkgs.overlays = [
      inputs.nix-cachyos-kernel.overlays.pinned
    ];

    boot = {
      kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
      # Ensure bpf LSM hooks are enabled (required by services.cardwired)
      kernelParams = [
        "lsm=landlock,lockdown,yama,integrity,apparmor,bpf"
      ];
    };
  };
}
