{inputs, ...}: {
  flake.homeModules.pollen = {
    lib,
    pkgs,
    ...
  }: let
    pollenMsg = "pollen-msg";
    terminal = "kitty";
    fileManager = "luciole";
    browser = "zen-twilight";

    workspaceBinds = builtins.listToAttrs (
      builtins.concatLists (
        builtins.genList (
          i: let
            ws = i + 1;
            key = toString (lib.mod ws 10);
          in [
            {
              name = "Mod+${key}";
              value = "workspace-switch --index ${toString ws}";
            }
            {
              name = "Mod+Shift+${key}";
              value = "window-move-to-workspace --index ${toString ws}";
            }
          ]
        )
        10
      )
    );
  in {
    imports = [
      inputs.pollen.homeModules.pollen
      inputs.pollen.homeModules.umbriel
    ];

    home.packages = with pkgs; [
      playerctl
      wl-clipboard
      loupe
      celluloid
      file-roller
      unzip
      p7zip
      papers
      adw-gtk3
      nwg-look
      qt6Packages.qt6ct
      ddcutil
      xdg-user-dirs
      sound-theme-freedesktop
      grim
      slurp
      brightnessctl
      wlsunset
      cava
      # Required by community template hooks
      python3
    ];

    programs.pollen = {
      enable = true;
      package = null; # NixOS already installs Desktop
      settings = {
        theme = {
          mode = "dark";
          source = "wallpaper";
          qt_color_scheme = "pollen-theme";
          templates = {
            enable_builtin_templates = true;
            builtin_ids = [
              "gtk"
              "qt"
              "luciole"
              "calculator"
            ];
            enable_community_templates = true;
            community_ids = [
              "kitty"
              "helix"
              "btop"
            ];
          };
        };

        wallpaper = {
          enabled = true;
          default.path = "${../../../wallpapers/couch-winter-sky.jpg}";
        };

        lockscreen = {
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

    programs.umbriel = {
      enable = true;
      package = null; # NixOS already installs Umbriel
      settings = {
        include.optional.files = [
          "pollen-theme.toml"
          "host.toml"
        ];

        general = {
          mod_key = "Super";
          focus_on_activate = true;
        };

        appearance = {
          border_width = 1;
          corner_radius = 20;
          blur = {
            enabled = true;
            passes = 2;
            radius = 6;
          };
          title_bar.mode = "negotiated";
        };

        input = {
          keyboard = {
            layout = "us";
            numlock_toggle = true;
            repeat_delay = 250;
            repeat_rate = 35;
          };
          touchpad = {
            natural_scroll = true;
            disable_while_typing = true;
            click_method = "clickfinger";
            scroll_factor = 0.7;
          };
          cursor = {
            theme = "Bibata-Modern-Ice";
            size = 24;
          };
        };

        keybinds =
          {
            "Mod+Return" = "spawn ${terminal}";
            "Mod+B" = "spawn ${browser}";
            "Mod+E" = "spawn ${fileManager}";
            "Mod+X" = "spawn ${pollenMsg} panel-toggle session";
            "Mod+Space" = "spawn ${pollenMsg} panel-toggle launcher";
            "Mod+Q" = "window-close";
            "Mod+M" = "session-quit";
            "Mod+V" = "window-toggle-floating";
            "Mod+F" = "window-toggle-fullscreen";
            "Mod+J" = "layout-toggle-split";
            "Mod+O" = "overview-toggle";
            "Mod+Ctrl+L" = "session-lock";

            # Focus movement
            "Mod+Left" = "window-focus-left";
            "Mod+Right" = "window-focus-right";
            "Mod+Up" = "window-focus-up";
            "Mod+Down" = "window-focus-down";

            # Scratchpad
            "Mod+S" = "scratchpad-toggle";
            "Mod+Shift+S" = "window-move-to-scratchpad";

            # Workspace scrolling
            "Mod+WheelDown" = "workspace-next";
            "Mod+WheelUp" = "workspace-previous";

            # Mouse drag/resize
            "Mod+MouseLeft" = "window-move-drag";
            "Mod+MouseRight" = "window-resize-drag";

            # Screenshots
            "Print" = "spawn ${pollenMsg} screenshot-region";

            # Audio & brightness
            "XF86AudioRaiseVolume" = {
              action = "spawn ${pollenMsg} volume-up";
              allow_when_locked = true;
            };
            "XF86AudioLowerVolume" = {
              action = "spawn ${pollenMsg} volume-down";
              allow_when_locked = true;
            };
            "XF86AudioMute" = {
              action = "spawn ${pollenMsg} volume-mute-toggle";
              allow_when_locked = true;
            };
            "XF86AudioMicMute" = {
              action = "spawn ${pollenMsg} mic-mute-toggle";
              allow_when_locked = true;
            };
            "XF86MonBrightnessUp" = {
              action = "spawn ${pollenMsg} brightness-up";
              allow_when_locked = true;
            };
            "XF86MonBrightnessDown" = {
              action = "spawn ${pollenMsg} brightness-down";
              allow_when_locked = true;
            };

            # Media controls
            "XF86AudioNext" = {
              action = "spawn playerctl next";
              allow_when_locked = true;
            };
            "XF86AudioPause" = {
              action = "spawn playerctl play-pause";
              allow_when_locked = true;
            };
            "XF86AudioPlay" = {
              action = "spawn playerctl play-pause";
              allow_when_locked = true;
            };
            "XF86AudioPrev" = {
              action = "spawn playerctl previous";
              allow_when_locked = true;
            };
          }
          // workspaceBinds;

        window_rule = [
          {
            match.title = "^Picture-in-Picture$";
            default_floating = true;
            default_pinned = true;
            default_floating_size = {
              width = 0.25;
              height = 0.25;
            };
          }
          {
            match.app_id = "^org\\.gnome\\.FileRoller$";
            default_floating = true;
          }
        ];
      };
    };
  };
}
