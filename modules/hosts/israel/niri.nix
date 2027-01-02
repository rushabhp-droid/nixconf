_: {
  flake.modules.nixos.host-israel = _: {
    home-manager.sharedModules = [
      (_: {
        xdg.configFile."niri/host.kdl".text = ''
          debug {
              // Pin Niri's renderer to the Intel iGPU so the NVIDIA dGPU can stay in D3cold.
              render-drm-device "/dev/dri/by-path/pci-0000:00:02.0-render"
          }

          output "eDP-1" {
              mode "1920x1080@144"
              position x=0 y=0
              scale 1.0
          }
        '';
      })
    ];
  };
}
