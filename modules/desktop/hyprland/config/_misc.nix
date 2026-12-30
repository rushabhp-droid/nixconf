_: {
  wayland.windowManager.hyprland.settings.config = {
    misc = {
      disable_hyprland_logo = true;
      disable_splash_rendering = true;
      mouse_move_enables_dpms = true;
      key_press_enables_dpms = true;
      on_focus_under_fullscreen = 2;
      allow_session_lock_restore = true;
      session_lock_xray = true;
      initial_workspace_tracking = false;
      focus_on_activate = true;
    };

    xwayland = {
      force_zero_scaling = true;
    };
  };
}
