#!/usr/bin/env bash
# Emit a Nerd Fonts "Font Logos" glyph identifying the running OS/distro.
#
# Test overrides (used by scripts/os_icon_test.sh, not needed for normal use):
#   OS_OVERRIDE  - fakes the result of `uname -s`
#   OSREL_FILE   - fakes the path read instead of /etc/os-release

ICON_LINUX=$'\xef\x8c\x9a'    # U+F31A generic Linux / Tux (fallback)
ICON_ARCH=$'\xef\x8c\x83'     # U+F303
ICON_DEBIAN=$'\xef\x8c\x86'   # U+F306
ICON_UBUNTU=$'\xef\x8c\x9b'   # U+F31B
ICON_FEDORA=$'\xef\x8c\x8a'   # U+F30A
ICON_RHEL=$'\xef\x8c\x96'     # U+F316
ICON_CENTOS=$'\xef\x8c\x84'   # U+F304
ICON_ROCKY=$'\xef\x8c\xab'    # U+F32B
ICON_ALMA=$'\xef\x8c\x9d'     # U+F31D
ICON_MAC=$'\xef\x8c\x82'      # U+F302
ICON_FREEBSD=$'\xef\x8c\x8c'  # U+F30C

uname_s="${OS_OVERRIDE:-$(uname -s)}"
osrel="${OSREL_FILE:-/etc/os-release}"

case "$uname_s" in
  Darwin)  printf '%s' "$ICON_MAC";     exit 0 ;;
  FreeBSD) printf '%s' "$ICON_FREEBSD"; exit 0 ;;
esac

if [ -r "$osrel" ]; then
  # shellcheck disable=SC1090
  . "$osrel"
  case "$ID" in
    arch)             printf '%s' "$ICON_ARCH";    exit 0 ;;
    debian)           printf '%s' "$ICON_DEBIAN";  exit 0 ;;
    ubuntu)           printf '%s' "$ICON_UBUNTU";  exit 0 ;;
    fedora)           printf '%s' "$ICON_FEDORA";  exit 0 ;;
    rhel|redhat)      printf '%s' "$ICON_RHEL";    exit 0 ;;
    centos)           printf '%s' "$ICON_CENTOS";  exit 0 ;;
    rocky)            printf '%s' "$ICON_ROCKY";   exit 0 ;;
    almalinux|alma)   printf '%s' "$ICON_ALMA";    exit 0 ;;
  esac
  case " $ID_LIKE " in
    *rhel*|*fedora*|*centos*) printf '%s' "$ICON_RHEL";   exit 0 ;;
    *debian*)                 printf '%s' "$ICON_DEBIAN"; exit 0 ;;
    *arch*)                   printf '%s' "$ICON_ARCH";   exit 0 ;;
  esac
fi

printf '%s' "$ICON_LINUX"
