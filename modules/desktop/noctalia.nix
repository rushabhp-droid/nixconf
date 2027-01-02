{
  inputs,
  self,
  ...
}: {
  flake.modules.homeManager.desktop = _: {
    imports = [
      inputs.noctalia.homeModules.default
    ];

    home.sessionVariables.QT_QPA_PLATFORMTHEME = "qt6ct";

    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      settings = {
        shell = {
          polkit_agent = true;
          niri_overview_type_to_launch_enabled = true;
          niri_overview_close_on_launch_enabled = true;
        };

        theme = {
          mode = "dark";
          source = "wallpaper";
          templates = {
            enable_builtin_templates = true;
            builtin_ids = [
              "gtk3"
              "gtk4"
              "qt"
              "luciole"
              "niri"
              "kitty"
              "helix"
              "btop"
            ];
            enable_community_templates = true;
            community_ids = [
              "obsidian"
              "zen-browser"
            ];
          };
        };

        wallpaper = {
          enabled = true;
          default.path = "${self + "/wallpapers/couch-winter-sky.jpg"}";
        };

        backdrop = {
          enabled = true;
          blur_intensity = 0.5;
          tint_intensity = 0.3;
        };

        nightlight = {
          enabled = true;
          temperature_day = 6500;
          temperature_night = 4000;
        };

        lockscreen = {
          enabled = true;
          lock_before_suspend = true;
        };

        idle = {
          behavior_order = ["lock" "screen-off" "lock-and-suspend"];
          pre_action_fade_seconds = 2.0;
          behavior = {
            lock = {
              enabled = true;
              timeout = 300.0;
              action = "lock";
            };
            screen-off = {
              enabled = true;
              timeout = 360.0;
              action = "screen_off";
            };
            lock-and-suspend = {
              enabled = true;
              timeout = 900.0;
              action = "lock_and_suspend";
            };
          };
        };
      };
    };
  };
}
