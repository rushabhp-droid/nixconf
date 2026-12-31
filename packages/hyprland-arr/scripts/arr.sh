#!/usr/bin/env bash

last_state=""
output_regex="${HYPR_ARR_OUTPUT_REGEX:-^eDP-}"

apply_rate() {
  local state
  if busctl get-property org.freedesktop.UPower /org/freedesktop/UPower org.freedesktop.UPower OnBattery | grep -q "true"; then
    state="bat"
  else
    state="ac"
  fi

  if [ "$state" = "$last_state" ]; then
    return 0
  fi

  local monitors_json
  if ! monitors_json="$(hyprctl monitors -j)"; then
    return 1
  fi

  local commands
  commands="$(
    jq -r --arg state "$state" --arg re "$output_regex" '
      .[]
      | select(.disabled == false and (.name | test($re)))
      | (if (.transform % 2) == 1 then "\(.height)x\(.width)" else "\(.width)x\(.height)" end) as $res
      | ($res + "@") as $prefix
      | ([
          .availableModes[]
          | select(startswith($prefix))
          | capture("^(?<res>[^@]+)@(?<hz>[0-9]+(?:\\.[0-9]+)?)Hz$")
          | { mode: "\(.res)@\(.hz)", hz: (.hz | tonumber) }
        ] | sort_by(.hz)) as $modes
      | select(($modes | length) > 1)
      | (if $state == "bat" then $modes[0] else $modes[-1] end) as $target
      | select(((.refreshRate - $target.hz) | fabs) >= 0.5)
      | "hl.monitor({output = '\''\(.name)'\'', mode = '\''\($target.mode)'\'', position = '\''\(.x)x\(.y)'\'', scale = \(.scale)})"
    ' <<< "$monitors_json"
  )" || return 1

  if [ -n "$commands" ]; then
    while IFS= read -r cmd; do
      [ -n "$cmd" ] || continue
      hyprctl repl "$cmd" || return 1
    done <<< "$commands"
  fi

  last_state="$state"
}

# Apply immediately at login (handles booting directly on battery)
apply_rate || true

# Re-check whenever UPower emits a change, only acting if AC/BAT state changed
while IFS= read -r _; do
  apply_rate || true
done < <(stdbuf -oL upower --monitor)
