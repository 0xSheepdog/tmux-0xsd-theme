#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
_0XSD_THEME_COMMON_CONFIG_FILE="0xsd_common.conf"
_0XSD_DEFAULT_THEME="0xsd_default.conf"
_0XSD_NO_PATCHED_FONT_THEME="0xsd_no_patched_font.conf"
_0XSD_NO_PATCHED_FONT_OPTION="@0xsd_no_patched_font"
_0XSD_SEGMENTS_LEFT_OPTION="@0xsd_segments_left"
_0XSD_SEGMENTS_RIGHT_OPTION="@0xsd_segments_right"
_0XSD_SEGMENTS_LEFT_DEFAULT="hostname,session"
_0XSD_SEGMENTS_RIGHT_DEFAULT="day,time,loadavg"

main() {
  tmux source-file "$CURRENT_DIR/$_0XSD_THEME_COMMON_CONFIG_FILE"

  local no_patched_font=$(tmux show-option -gqv "$_0XSD_NO_PATCHED_FONT_OPTION")

  local theme_file="$_0XSD_DEFAULT_THEME"
  if [ "$no_patched_font" == "1" ]; then
    theme_file="$_0XSD_NO_PATCHED_FONT_THEME"
  fi
  tmux source-file "$CURRENT_DIR/$theme_file"

  if [ "$no_patched_font" != "1" ]; then
    local seg_left=$(tmux show-option -gqv "$_0XSD_SEGMENTS_LEFT_OPTION")
    local seg_right=$(tmux show-option -gqv "$_0XSD_SEGMENTS_RIGHT_OPTION")
    [ -z "$seg_left" ] && seg_left="$_0XSD_SEGMENTS_LEFT_DEFAULT"
    [ -z "$seg_right" ] && seg_right="$_0XSD_SEGMENTS_RIGHT_DEFAULT"

    local os_icon="$CURRENT_DIR/scripts/os_icon.sh"
    local build="$CURRENT_DIR/scripts/build_powerline.sh"

    tmux set -g status-left "$("$build" left "$seg_left" "$os_icon")"
    tmux set -g status-right "#{prefix_highlight} $("$build" right "$seg_right" "$os_icon")"
  fi

  unset CURRENT_DIR
  unset _0XSD_THEME_COMMON_CONFIG_FILE
  unset _0XSD_DEFAULT_THEME
  unset _0XSD_NO_PATCHED_FONT_THEME
  unset _0XSD_NO_PATCHED_FONT_OPTION
  unset _0XSD_SEGMENTS_LEFT_OPTION
  unset _0XSD_SEGMENTS_RIGHT_OPTION
  unset _0XSD_SEGMENTS_LEFT_DEFAULT
  unset _0XSD_SEGMENTS_RIGHT_DEFAULT
}

main
