{inputs, ...}: {
  flake.modules.nixos.desktop = {
    config,
    lib,
    pkgs,
    ...
  }: let
    packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs.niri = {
      enable = true;
      useNautilus = false;
    };

    environment.systemPackages = [
      packages.luciole
      pkgs.xwayland-satellite # X11 app support (Steam, Wine/Proton, etc.)
      pkgs.kitty # Terminal opened by Super + Return
      pkgs.gpu-screen-recorder # Screen recording and replay
      pkgs.libheif # HEIF/AVIF CLI tools
      pkgs.libheif.out # HEIF/AVIF thumbnailer entry for Luciole
    ];

    services.displayManager.defaultSession = "niri";
    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings.default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --asterisks --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions";
        user = "greeter";
      };
    };

    # programs.niri already adds xdg-desktop-portal-gnome (screencast) and
    # wayland-session.nix adds xdg-desktop-portal-gtk.
    xdg.portal = {
      extraPortals = [
        packages.luciole
      ];
      config.niri."org.freedesktop.impl.portal.FileChooser" = lib.mkForce [
        "luciole"
        "gtk"
      ];
    };

    services.gvfs.enable = true; # Network folders and phones in Luciole
    services.udisks2.enable = true; # USB drives in Luciole
    services.gnome.gnome-keyring.enable = true;
    hardware.i2c.enable = true;

    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      noto-fonts
      noto-fonts-color-emoji
    ];

    programs.gnupg.agent = {
      enable = true;
      pinentryPackage = pkgs.pinentry-gnome3;
    };
  };

  flake.modules.homeManager.desktop = {
    config,
    lib,
    pkgs,
    ...
  }: let
    terminal = "kitty";
    fileManager = "luciole";
    browser = "zen-twilight";
    cursorTheme = config.home.pointerCursor.name;
    cursorSize = toString config.home.pointerCursor.size;

    workspaceBinds = lib.concatStringsSep "\n" (
      builtins.concatLists (
        builtins.genList (
          i: let
            ws = i + 1;
            key = toString (lib.mod ws 10);
          in [
            "    Mod+${key} { focus-workspace ${toString ws}; }"
            "    Mod+Shift+${key} { move-column-to-workspace ${toString ws}; }"
          ]
        )
        10
      )
    );
  in {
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
      cava
      # Required by community template hooks
      python3
    ];

    xdg.configFile."niri/config.kdl".text = ''
      hotkey-overlay {
          skip-at-startup
      }

      input {
          keyboard {
              xkb {
                  layout "us"
              }
              repeat-delay 250
              repeat-rate 35
              numlock
          }

          touchpad {
              natural-scroll
              dwt
              click-method "clickfinger"
              scroll-factor 0.7
          }
      }

      cursor {
          xcursor-theme "${cursorTheme}"
          xcursor-size ${cursorSize}
      }

      layout {
          border {
              on
              width 1
          }
          focus-ring {
              off
          }
      }

      debug {
          // Allows notification actions and window activation from Noctalia.
          honor-xdg-activation-with-invalid-serial
      }

      blur {
          passes 2
          offset 3.0
          noise 0.03
          saturation 1.0
      }

      // Rounded corners for all windows.
      window-rule {
          geometry-corner-radius 20
          clip-to-geometry true
      }

      // Noctalia Settings floating window.
      window-rule {
          match app-id="^dev\\.noctalia\\.Noctalia$"
          open-floating true
          default-column-width { fixed 1080; }
          default-window-height { fixed 920; }
      }

      window-rule {
          match title="^Picture-in-Picture$"
          open-floating true
          default-column-width { proportion 0.25; }
          default-window-height { proportion 0.25; }
      }

      window-rule {
          match app-id="^org\\.gnome\\.FileRoller$"
          open-floating true
      }

      // Blurred Noctalia wallpaper in Niri overview backdrop.
      layer-rule {
          match namespace="^noctalia-backdrop"
          place-within-backdrop true
      }

      // Noctalia surface blur without xray sampling.
      layer-rule {
          match namespace="^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$"
          background-effect {
              xray false
          }
      }

      layer-rule {
          match namespace="^noctalia-window-switcher$"
          background-effect {
              blur true
              xray false
          }
      }

      binds {
          Mod+Return { spawn "${terminal}"; }
          Mod+B { spawn "${browser}"; }
          Mod+E { spawn "${fileManager}"; }
          Mod+X { spawn "noctalia" "msg" "panel-toggle" "session"; }
          Mod+Space { spawn "noctalia" "msg" "panel-toggle" "launcher"; }
          Mod+Shift+Comma { spawn "noctalia" "msg" "settings-toggle"; }
          Mod+Q { close-window; }
          Mod+M { quit; }
          Mod+V { toggle-window-floating; }
          Mod+F { fullscreen-window; }
          Mod+Shift+F { maximize-column; }
          Mod+R { switch-preset-column-width; }
          Mod+Minus { set-column-width "-10%"; }
          Mod+Equal { set-column-width "+10%"; }
          Mod+BracketLeft { consume-or-expel-window-left; }
          Mod+BracketRight { consume-or-expel-window-right; }
          Mod+Tab { focus-workspace-previous; }
          Mod+O { toggle-overview; }
          Mod+Ctrl+L { spawn "noctalia" "msg" "session" "lock"; }

          Alt+Tab { spawn "noctalia" "msg" "window-switcher" "hold"; }
          Alt+Shift+Tab { spawn "noctalia" "msg" "window-switcher" "hold" "all" "reverse"; }

          // Focus movement
          Mod+Left { focus-column-left; }
          Mod+Right { focus-column-right; }
          Mod+Up { focus-window-up; }
          Mod+Down { focus-window-down; }

          // Window / column movement
          Mod+Shift+Left { move-column-left; }
          Mod+Shift+Right { move-column-right; }
          Mod+Shift+Up { move-window-up; }
          Mod+Shift+Down { move-window-down; }

          // Workspace scrolling
          Mod+WheelScrollDown cooldown-ms=150 { focus-workspace-down; }
          Mod+WheelScrollUp cooldown-ms=150 { focus-workspace-up; }

          // Screenshots
          Print { spawn "noctalia" "msg" "screenshot-region"; }

          // Audio & brightness
          XF86AudioRaiseVolume allow-when-locked=true { spawn "noctalia" "msg" "volume-up"; }
          XF86AudioLowerVolume allow-when-locked=true { spawn "noctalia" "msg" "volume-down"; }
          XF86AudioMute allow-when-locked=true { spawn "noctalia" "msg" "volume-mute"; }
          XF86AudioMicMute allow-when-locked=true { spawn "noctalia" "msg" "mic-mute"; }
          XF86MonBrightnessUp allow-when-locked=true { spawn "noctalia" "msg" "brightness-up"; }
          XF86MonBrightnessDown allow-when-locked=true { spawn "noctalia" "msg" "brightness-down"; }

          // Media controls
          XF86AudioNext allow-when-locked=true { spawn "playerctl" "next"; }
          XF86AudioPause allow-when-locked=true { spawn "playerctl" "play-pause"; }
          XF86AudioPlay allow-when-locked=true { spawn "playerctl" "play-pause"; }
          XF86AudioPrev allow-when-locked=true { spawn "playerctl" "previous"; }

      ${workspaceBinds}
      }

      include optional=true "noctalia.kdl"
      include optional=true "host.kdl"
    '';
  };
}
