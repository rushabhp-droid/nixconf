_: {
  wayland.windowManager.hyprland.settings.config = {
    general = {
      gaps_in = 4;
      gaps_out = 5;
      border_size = 1;
      resize_on_border = false;
      allow_tearing = false;
      layout = "dwindle";
    };

    decoration = {
      rounding = 20;
      rounding_power = 2;

      active_opacity = 1.0;
      inactive_opacity = 0.85;

      shadow = {
        enabled = true;
        range = 4;
        render_power = 3;
        color = "0xee1a1a1a";
      };

      blur = {
        enabled = true;
        size = 7;
        passes = 3;
        vibrancy = 0.1696;
      };
    };
  };
}
