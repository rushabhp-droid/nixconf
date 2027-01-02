{inputs, ...}: {
  flake.homeModules.noctalia = {pkgs, ...}: {
    imports = [
      inputs.noctalia.homeModules.default
    ];

    home.packages = with pkgs; [
      sound-theme-freedesktop
      grim
      slurp
      brightnessctl
      cava
      # Required by the obsidian community template apply.sh hook
      python3
    ];

    programs.noctalia = {
      enable = true;
      systemd.enable = true;

      settings = {
        bar = {
          order = ["default"];
          default = {
            position = "top";
            background_opacity = 0.65;
            start = ["workspaces"];
            center = ["clock"];
            end = [
              "tray"
              "volume"
              "network"
              "battery"
              "control-center"
            ];
          };
        };
        shell = {
          polkit_agent = true;
        };
        widget = {
          workspaces = {
            type = "workspaces";
            style = "minimal";
            show_labels = true;
            label_source = "id";
          };
          tray = {
            peek = true;
          };
          volume = {
            peek = true;
          };
          network = {
            show_label = false;
            peek = true;
          };
          battery = {
            display_mode = "glyph";
            peek = true;
          };
        };
        theme = {
          mode = "dark";
          source = "wallpaper";
          templates = {
            enable_builtin_templates = true;
            builtin_ids = [
              "gtk3"
              "gtk4"
              "qt6ct"
              "kitty"
              "helix"
              "hyprland"
              "btop"
            ];
            enable_community_templates = true;
            community_ids = [
              "obsidian"
              "spicetify-noctalia"
            ];
          };
        };
        wallpaper = {
          enabled = true;
          directory = "${inputs.wallpapers}";
          default.path = "${inputs.wallpapers}/couch-winter-sky.jpg";
        };
        nightlight = {
          enabled = true;
          temperature_day = 6500;
          temperature_night = 4000;
        };
        lockscreen = {
          enabled = true;
          lock_before_suspend = true;
          blurred_desktop = true;
        };
        idle = {
          behavior_order = ["lock" "screen-off" "suspend"];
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
            suspend = {
              enabled = true;
              timeout = 900.0;
              action = "lock_and_suspend";
              lock_before_suspend = true;
            };
          };
        };
      };
    };
  };
}
