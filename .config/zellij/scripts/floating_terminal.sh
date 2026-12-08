#!/usr/bin/env bash
set -euo pipefail

# 右側に縦並びで配置するスロット (x=70%, width=30%, height=30%)
SLOTS=("0%" "33%" "66%")
TARGET_X="70%"
WIDTH="30%"
HEIGHT="30%"

# dump-layout から現在開いているフローティングペインの使用中スロットを判定
# ランチャー自身 (width 1%) や他ペインを除外するため、pinned かつ width >= 20 のみ対象にする
used_slots=""
if layout=$(zellij action dump-layout 2>/dev/null); then
  used_slots=$(printf '%s\n' "$layout" | awk '
    /swap_floating_layout/ { in_swap=1 }
    !in_swap && /floating_panes \{/ { in_floating=1; pane_y=-1; pane_h=18; pane_w=0; is_pinned=0; next }
    in_floating {
      if (/^[ \t]*\}/) {
        if (pane_y >= 0) {
          if (is_pinned && pane_w >= 20) {
            if (pane_y < pane_h) {
              print 0
            } else if (pane_y < pane_h * 2 + 2) {
              print 1
            } else {
              print 2
            }
          }
          pane_y = -1
        } else {
          in_floating = 0
        }
        next
      }
      if ($1 == "pane") { pane_y = -1; pane_h = 18; pane_w = 0; is_pinned = 0 }
      if ($1 == "y" && $2 ~ /^[0-9]+$/) { pane_y = $2 + 0 }
      if ($1 == "height" && $2 ~ /^[0-9]+$/) { pane_h = $2 + 0 }
      if ($1 == "width" && $2 ~ /^[0-9]+$/) { pane_w = $2 + 0 }
      if ($1 == "pinned" && $2 == "true") { is_pinned = 1 }
    }
  ')
fi

chosen_y=""
for i in "${!SLOTS[@]}"; do
  if ! printf '%s\n' "$used_slots" | grep -qx "$i"; then
    chosen_y="${SLOTS[$i]}"
    break
  fi
done

if [[ -z "$chosen_y" ]]; then
  chosen_y="${SLOTS[0]}"
fi

exec zellij run \
  --floating \
  --pinned true \
  --close-on-exit \
  --x "$TARGET_X" \
  --y "$chosen_y" \
  --width "$WIDTH" \
  --height "$HEIGHT" \
  -- zsh
