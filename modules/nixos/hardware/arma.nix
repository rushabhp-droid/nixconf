{inputs, ...}: {
  flake.nixosModules.arma-mouse = {...}: {
    imports = [inputs.armamouse.nixosModules.default];
    programs.armamouse = {
      enable = true;
      service.enable = true;
      settings = {
        app = {
          start_page = "sensor";
          active_profile = "gaming";
          auto_apply_on_connect = true;
        };

        gaming_preset = {
          rate_hz = 4000;
          dpi = [
            800
            1600
            3200
            6400
            16000
            26000
          ];
          active_stage = 2;
          lift_off = "0.7mm";
          debounce = 0;
          motion_sync = false;
          angle_snapping = false;
          ripple_control = false;
        };

        service = {
          poll_interval_secs = 5;
          sync_mode = "apply";
          sync_on_config_change = true;
        };
      };
    };
  };
}
