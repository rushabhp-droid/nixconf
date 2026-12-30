_: let
  noctaliaNamespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$";
in {
  wayland.windowManager.hyprland.settings = {
    window_rule = [
      {
        name = "float-noctalia";
        match = {
          class = "dev.noctalia.Noctalia";
        };
        float = true;
        size = "monitor_w*0.5625 monitor_h*0.85";
      }
      {
        # Ignore maximize requests from all apps.
        name = "suppress-maximize-events";
        match = {
          class = ".*";
        };
        suppress_event = "maximize";
      }
      {
        # Fix some dragging issues with XWayland
        name = "fix-xwayland-drags";
        match = {
          class = "^$";
          title = "^$";
          xwayland = true;
          float = true;
          fullscreen = false;
          pin = false;
        };
        no_focus = true;
      }
      {
        name = "move-hyprland-run";
        match = {
          class = "hyprland-run";
        };
        move = "20 monitor_h-120";
        float = true;
      }
      {
        name = "pip";
        match = {
          title = "^Picture-in-Picture$";
        };
        float = true;
        pin = true;
        size = "monitor_w*0.25 monitor_h*0.25";
      }
      {
        name = "float-file-roller";
        match = {
          class = "^(org\\.gnome\\.FileRoller)$";
        };
        float = true;
        center = true;
      }
      {
        name = "float-portal-dialogs";
        match = {
          class = "^(xdg-desktop-portal-gtk)$";
        };
        float = true;
        center = true;
      }
    ];

    layer_rule = [
      {
        name = "noctalia-no-anim";
        match = {
          namespace = noctaliaNamespace;
        };
        no_anim = true;
      }
      {
        name = "noctalia-blur";
        match = {
          namespace = noctaliaNamespace;
        };
        ignore_alpha = 0.5;
        blur = true;
        blur_popups = true;
      }
    ];
  };
}
