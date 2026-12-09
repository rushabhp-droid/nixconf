_: {
  flake.homeModules.hyprland = _: {
    wayland.windowManager.hyprland = {
      enable = true;
      withUWSM = true;
    };
  };
}
