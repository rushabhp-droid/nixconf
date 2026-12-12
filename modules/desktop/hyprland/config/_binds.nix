{lib, ...}: let
  noctCall = "noctalia msg";
  lua = lib.generators.mkLuaInline;
  mainMod = "SUPER";
  terminal = "uwsm app -- kitty";
  fileManager = "uwsm app -- nautilus";
  menu = "${noctCall} panel-toggle launcher";
  browser = "uwsm app -- zen-twilight";
in {
  wayland.windowManager.hyprland.settings.bind =
    [
      {
        _args = [
          "${mainMod} + Return"
          (lua ''hl.dsp.exec_cmd("${terminal}")'')
        ];
      }
      {
        _args = [
          "${mainMod} + B"
          (lua ''hl.dsp.exec_cmd("${browser}")'')
        ];
      }
      {
        _args = [
          "${mainMod} + X"
          (lua ''hl.dsp.exec_cmd("${noctCall} panel-toggle session")'')
        ];
      }
      {
        _args = [
          "${mainMod} + Q"
          (lua "hl.dsp.window.close()")
        ];
      }
      {
        _args = [
          "${mainMod} + M"
          (lua ''hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")'')
        ];
      }
      {
        _args = [
          "${mainMod} + E"
          (lua ''hl.dsp.exec_cmd("${fileManager}")'')
        ];
      }
      {
        _args = [
          "${mainMod} + V"
          (lua ''hl.dsp.window.float({ action = "toggle" })'')
        ];
      }
      {
        _args = [
          "${mainMod} + F"
          (lua ''hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })'')
        ];
      }
      {
        _args = [
          "${mainMod} + Space"
          (lua ''hl.dsp.exec_cmd("${menu}")'')
        ];
      }
      {
        _args = [
          "${mainMod} + P"
          (lua "hl.dsp.window.pseudo()")
        ];
      }
      {
        _args = [
          "${mainMod} + J"
          (lua ''hl.dsp.layout("togglesplit")'')
        ];
      }

      # Move focus with mainMod + arrow keys
      {
        _args = [
          "${mainMod} + left"
          (lua ''hl.dsp.focus({ direction = "left" })'')
        ];
      }
      {
        _args = [
          "${mainMod} + right"
          (lua ''hl.dsp.focus({ direction = "right" })'')
        ];
      }
      {
        _args = [
          "${mainMod} + up"
          (lua ''hl.dsp.focus({ direction = "up" })'')
        ];
      }
      {
        _args = [
          "${mainMod} + down"
          (lua ''hl.dsp.focus({ direction = "down" })'')
        ];
      }

      # Special workspace (scratchpad)
      {
        _args = [
          "${mainMod} + S"
          (lua ''hl.dsp.workspace.toggle_special("magic")'')
        ];
      }
      {
        _args = [
          "${mainMod} + SHIFT + S"
          (lua ''hl.dsp.window.move({ workspace = "special:magic" })'')
        ];
      }

      # Scroll through existing workspaces with mainMod + scroll
      {
        _args = [
          "${mainMod} + mouse_down"
          (lua ''hl.dsp.focus({ workspace = "e+1" })'')
        ];
      }
      {
        _args = [
          "${mainMod} + mouse_up"
          (lua ''hl.dsp.focus({ workspace = "e-1" })'')
        ];
      }

      # Move/resize windows with mainMod + LMB/RMB and dragging
      {
        _args = [
          "${mainMod} + mouse:272"
          (lua "hl.dsp.window.drag()")
          {mouse = true;}
        ];
      }
      {
        _args = [
          "${mainMod} + mouse:273"
          (lua "hl.dsp.window.resize()")
          {mouse = true;}
        ];
      }

      # Screenshots (Noctalia)
      {
        _args = [
          "Print"
          (lua ''hl.dsp.exec_cmd("${noctCall} screenshot-region")'')
        ];
      }

      # Laptop multimedia keys for volume and LCD brightness
      {
        _args = [
          "XF86AudioRaiseVolume"
          (lua ''hl.dsp.exec_cmd("${noctCall} volume-up")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86AudioLowerVolume"
          (lua ''hl.dsp.exec_cmd("${noctCall} volume-down")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86AudioMute"
          (lua ''hl.dsp.exec_cmd("${noctCall} volume-mute")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86AudioMicMute"
          (lua ''hl.dsp.exec_cmd("${noctCall} mic-mute")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86MonBrightnessUp"
          (lua ''hl.dsp.exec_cmd("${noctCall} brightness-up")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }
      {
        _args = [
          "XF86MonBrightnessDown"
          (lua ''hl.dsp.exec_cmd("${noctCall} brightness-down")'')
          {
            locked = true;
            repeating = true;
          }
        ];
      }

      # Requires playerctl
      {
        _args = [
          "XF86AudioNext"
          (lua ''hl.dsp.exec_cmd("playerctl next")'')
          {locked = true;}
        ];
      }
      {
        _args = [
          "XF86AudioPause"
          (lua ''hl.dsp.exec_cmd("playerctl play-pause")'')
          {locked = true;}
        ];
      }
      {
        _args = [
          "XF86AudioPlay"
          (lua ''hl.dsp.exec_cmd("playerctl play-pause")'')
          {locked = true;}
        ];
      }
      {
        _args = [
          "XF86AudioPrev"
          (lua ''hl.dsp.exec_cmd("playerctl previous")'')
          {locked = true;}
        ];
      }
    ]
    # Switch workspaces with mainMod + [0-9]
    # Move active window to a workspace with mainMod + SHIFT + [0-9]
    ++ builtins.concatLists (
      builtins.genList (
        i: let
          ws = i + 1;
          key = toString (lib.mod ws 10);
        in [
          {
            _args = [
              "${mainMod} + ${key}"
              (lua "hl.dsp.focus({ workspace = ${toString ws} })")
            ];
          }
          {
            _args = [
              "${mainMod} + SHIFT + ${key}"
              (lua "hl.dsp.window.move({ workspace = ${toString ws} })")
            ];
          }
        ]
      )
      10
    );
}
