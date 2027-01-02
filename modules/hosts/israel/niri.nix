_: {
  flake.modules.nixos.host-israel = _: {
    home-manager.sharedModules = [
      (_: {
        xdg.configFile."niri/host.kdl".text = ''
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
