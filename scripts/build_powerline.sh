#!/usr/bin/env bash
# Assemble a Powerline-style status-bar side (left or right) from an
# ordered, user-configurable list of known segments.
#
# Usage: build_powerline.sh <left|right> <csv-segments> <os_icon_script_path>
#
# Prints the assembled tmux format string for the requested side. Tmux
# tokens inside segment content (#S, #h, %Y-%m-%d, #(...)) are left
# un-expanded so tmux itself re-expands them on every status refresh.

side="$1"
segments_csv="$2"
os_icon="$3"

# --- palette: reuse the values 0xsd_common.conf already set in the tmux
# global environment, with literal fallbacks so this script also works
# standalone (outside a running tmux session) for testing.
eval "$(tmux show-environment -g 2>/dev/null | grep '^darkplus_' | sed -E 's/^([a-z_]+)=(.*)$/\1="\2"/')"
: "${darkplus_primary:=colour32}"
: "${darkplus_lighter:=colour231}"
: "${darkplus_light:=colour244}"
: "${darkplus_dark:=colour237}"
: "${darkplus_darker:=colour236}"

BAR_BG="$darkplus_darker"
ACCENT="$darkplus_light"

# --- separator glyphs, isolated behind names so a future
# @0xsd_separator_style option can swap the glyph set without touching the
# transition-math below. Classic Powerline triangles/chevrons for now.
SOLID_R=$'\xee\x82\xb2'   # U+E0B2 solid left-pointing triangle (leads a right-side segment)
THIN_R=$'\xee\x82\xb3'    # U+E0B3 thin left chevron (same-bg neighbor, right side)
SOLID_L=$'\xee\x82\xb0'   # U+E0B0 solid right-pointing triangle (trails a left-side segment)
THIN_L=$'\xee\x82\xb1'    # U+E0B1 thin right chevron (same-bg neighbor, left side)
ATTR='nobold,noitalics,nounderscore'

# --- per-segment lookups (case-based: Bash 3.2 has no associative arrays)
seg_bg() {
  case "$1" in
    session|hostname) printf '%s' "$darkplus_primary" ;;
    *)                printf '%s' "$darkplus_dark" ;;
  esac
}

seg_content() {
  case "$1" in
    session)
      printf '#[fg=%s,bg=%s,bold] #S ' "$darkplus_lighter" "$darkplus_primary" ;;
    hostname)
      printf '#[fg=%s,bg=%s,bold] #(%s) #h ' "$darkplus_lighter" "$darkplus_primary" "$os_icon" ;;
    day)
      printf '#[fg=white,bg=%s] %%Y-%%m-%%d ' "$darkplus_dark" ;;
    time)
      printf '#[fg=white,bg=%s] %%H:%%M ' "$darkplus_dark" ;;
    loadavg)
      printf '#[fg=white,bg=%s] \xe2\x89\xa3 #(cut -d'"'"' '"'"' -f1,2,3 < /proc/loadavg) ' "$darkplus_dark" ;;
    *)
      return 1 ;;
  esac
}

# --- filter the CSV list down to segments valid for this side, preserving order
IFS=',' read -r -a all_segments <<< "$segments_csv"
kept=()
for s in "${all_segments[@]}"; do
  s="${s// /}"
  [ -z "$s" ] && continue
  if ! seg_content "$s" >/dev/null 2>&1; then
    echo "0xsd: unknown segment '$s' (skipped)" >&2
    continue
  fi
  kept+=("$s")
done

[ ${#kept[@]} -eq 0 ] && exit 0

out=''
if [ "$side" = "right" ]; then
  prev_bg="$BAR_BG"
  for s in "${kept[@]}"; do
    bg="$(seg_bg "$s")"
    if [ "$bg" = "$prev_bg" ]; then
      out+="#[fg=$ACCENT,bg=$bg,$ATTR]$THIN_R"
    else
      out+="#[fg=$bg,bg=$prev_bg,$ATTR]$SOLID_R"
    fi
    out+="$(seg_content "$s")"
    prev_bg="$bg"
  done
else
  n=${#kept[@]}
  for ((i = 0; i < n; i++)); do
    s="${kept[$i]}"
    bg="$(seg_bg "$s")"
    if [ $((i + 1)) -lt "$n" ]; then
      next_bg="$(seg_bg "${kept[$((i + 1))]}")"
    else
      next_bg="$BAR_BG"
    fi
    out+="$(seg_content "$s")"
    if [ "$bg" = "$next_bg" ]; then
      out+="#[fg=$ACCENT,bg=$bg,$ATTR]$THIN_L"
    else
      out+="#[fg=$bg,bg=$next_bg,$ATTR]$SOLID_L"
    fi
  done
fi

printf '%s' "$out"
