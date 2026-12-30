{lib, ...}: let
  noctCall = "noctalia msg";
  lua = lib.generators.mkLuaInline;
  mainMod = "SUPER";
  terminal = "uwsm app -- kitty";
  fileManager = "uwsm app -- nautilus";
  menu = "${noctCall} panel-toggle launcher";
  browser = "uwsm app -- zen-twilight";

  bind = key: expr: {
    _args = [
      key
      (lua expr)
    ];
  };
  bindOpts = opts: key: expr: {
    _args = [
      key
      (lua expr)
      opts
    ];
  };
  bindl = bindOpts {locked = true;};
  bindel = bindOpts {
    locked = true;
    repeating = true;
  };
  bindm = bindOpts {mouse = true;};
in {
  wayland.windowManager.hyprland.settings.bind =
    [
      (bind "${mainMod} + Return" ''hl.dsp.exec_cmd("${terminal}")'')
      (bind "${mainMod} + B" ''hl.dsp.exec_cmd("${browser}")'')
      (bind "${mainMod} + X" ''hl.dsp.exec_cmd("${noctCall} panel-toggle session")'')
      (bind "${mainMod} + Q" "hl.dsp.window.close()")
      (bind "${mainMod} + M" ''hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")'')
      (bind "${mainMod} + E" ''hl.dsp.exec_cmd("${fileManager}")'')
      (bind "${mainMod} + V" ''hl.dsp.window.float({ action = "toggle" })'')
      (bind "${mainMod} + F" ''hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })'')
      (bind "${mainMod} + Space" ''hl.dsp.exec_cmd("${menu}")'')
      (bind "${mainMod} + P" "hl.dsp.window.pseudo()")
      (bind "${mainMod} + J" ''hl.dsp.layout("togglesplit")'')

      # Move focus with mainMod + arrow keys
      (bind "${mainMod} + left" ''hl.dsp.focus({ direction = "left" })'')
      (bind "${mainMod} + right" ''hl.dsp.focus({ direction = "right" })'')
      (bind "${mainMod} + up" ''hl.dsp.focus({ direction = "up" })'')
      (bind "${mainMod} + down" ''hl.dsp.focus({ direction = "down" })'')

      # Special workspace (scratchpad)
      (bind "${mainMod} + S" ''hl.dsp.workspace.toggle_special("magic")'')
      (bind "${mainMod} + SHIFT + S" ''hl.dsp.window.move({ workspace = "special:magic" })'')

      # Scroll through existing workspaces with mainMod + scroll
      (bind "${mainMod} + mouse_down" ''hl.dsp.focus({ workspace = "e+1" })'')
      (bind "${mainMod} + mouse_up" ''hl.dsp.focus({ workspace = "e-1" })'')

      # Move/resize windows with mainMod + LMB/RMB and dragging
      (bindm "${mainMod} + mouse:272" "hl.dsp.window.drag()")
      (bindm "${mainMod} + mouse:273" "hl.dsp.window.resize()")

      # Screenshots (Noctalia)
      (bind "Print" ''hl.dsp.exec_cmd("${noctCall} screenshot-region")'')

      # Laptop multimedia keys for volume and LCD brightness
      (bindel "XF86AudioRaiseVolume" ''hl.dsp.exec_cmd("${noctCall} volume-up")'')
      (bindel "XF86AudioLowerVolume" ''hl.dsp.exec_cmd("${noctCall} volume-down")'')
      (bindel "XF86AudioMute" ''hl.dsp.exec_cmd("${noctCall} volume-mute")'')
      (bindel "XF86AudioMicMute" ''hl.dsp.exec_cmd("${noctCall} mic-mute")'')
      (bindel "XF86MonBrightnessUp" ''hl.dsp.exec_cmd("${noctCall} brightness-up")'')
      (bindel "XF86MonBrightnessDown" ''hl.dsp.exec_cmd("${noctCall} brightness-down")'')

      # Requires playerctl
      (bindl "XF86AudioNext" ''hl.dsp.exec_cmd("playerctl next")'')
      (bindl "XF86AudioPause" ''hl.dsp.exec_cmd("playerctl play-pause")'')
      (bindl "XF86AudioPlay" ''hl.dsp.exec_cmd("playerctl play-pause")'')
      (bindl "XF86AudioPrev" ''hl.dsp.exec_cmd("playerctl previous")'')
    ]
    # Switch workspaces with mainMod + [0-9]
    # Move active window to a workspace with mainMod + SHIFT + [0-9]
    ++ builtins.concatLists (
      builtins.genList (
        i: let
          ws = i + 1;
          key = toString (lib.mod ws 10);
        in [
          (bind "${mainMod} + ${key}" "hl.dsp.focus({ workspace = ${toString ws} })")
          (bind "${mainMod} + SHIFT + ${key}" "hl.dsp.window.move({ workspace = ${toString ws} })")
        ]
      )
      10
    );
}
