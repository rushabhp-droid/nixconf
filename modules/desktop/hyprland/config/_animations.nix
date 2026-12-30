_: let
  mkBezier = name: p1: p2: {
    _args = [
      name
      {
        type = "bezier";
        points = [p1 p2];
      }
    ];
  };
  mkAnim = args: {enabled = true;} // args;
in {
  wayland.windowManager.hyprland.settings = {
    config.animations = {
      enabled = true;
    };

    curve = [
      (mkBezier "emphasizedDecel" [0.05 0.7] [0.1 1])
      (mkBezier "emphasizedAccel" [0.3 0] [0.8 0.15])
      (mkBezier "standardDecel" [0 0] [0 1])
      (mkBezier "menu_decel" [0.1 1] [0 1])
      (mkBezier "menu_accel" [0.52 0.03] [0.72 0.08])
      (mkBezier "stall" [1 (-0.1)] [0.7 0.85])
    ];

    animation = map mkAnim [
      # Windows
      {
        leaf = "windowsIn";
        speed = 3;
        bezier = "emphasizedDecel";
        style = "popin 80%";
      }
      {
        leaf = "fadeIn";
        speed = 3;
        bezier = "emphasizedDecel";
      }
      {
        leaf = "windowsOut";
        speed = 2;
        bezier = "emphasizedDecel";
        style = "popin 90%";
      }
      {
        leaf = "fadeOut";
        speed = 2;
        bezier = "emphasizedDecel";
      }
      {
        leaf = "windowsMove";
        speed = 3;
        bezier = "emphasizedDecel";
        style = "slide";
      }
      {
        leaf = "border";
        speed = 10;
        bezier = "emphasizedDecel";
      }

      # Layers
      {
        leaf = "layersIn";
        speed = 2.7;
        bezier = "emphasizedDecel";
        style = "popin 93%";
      }
      {
        leaf = "layersOut";
        speed = 2.4;
        bezier = "menu_accel";
        style = "popin 94%";
      }

      # Fade
      {
        leaf = "fadeLayersIn";
        speed = 0.5;
        bezier = "menu_decel";
      }
      {
        leaf = "fadeLayersOut";
        speed = 2.7;
        bezier = "stall";
      }

      # Workspaces
      {
        leaf = "workspaces";
        speed = 7;
        bezier = "menu_decel";
        style = "slide";
      }
      {
        leaf = "specialWorkspaceIn";
        speed = 2.8;
        bezier = "emphasizedDecel";
        style = "slidevert";
      }
      {
        leaf = "specialWorkspaceOut";
        speed = 1.2;
        bezier = "emphasizedAccel";
        style = "slidevert";
      }

      # Zoom
      {
        leaf = "zoomFactor";
        speed = 3;
        bezier = "standardDecel";
      }
    ];
  };
}
