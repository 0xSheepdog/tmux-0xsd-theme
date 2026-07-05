# 0xsd-tmux-theme

Powerline-styled tmux theme

Structural re-write of my 0xsd-tmux-theme. More modular and adaptable. TPM compatible.

## Requirements

- **tmux >= 2.9** — the theme uses the merged `*-style` options that replaced
  the older `*-fg`/`*-bg`/`*-attr` options removed in tmux 2.9.
- **A Nerd Font** (patched font) — the default Powerline variant renders an
  OS/distro icon from the Nerd Fonts "Font Logos" set in the hostname
  segment. Set `@0xsd_no_patched_font 1` to use the plain-text variant
  instead, which has no font dependency.

## Configuration

Segment layout for the Powerline (default) variant is controlled by two
comma-separated, ordered tmux options:

```tmux
set -g @0xsd_segments_left  "hostname,session"
set -g @0xsd_segments_right "day,time,loadavg"
```

Available segment names: `session`, `hostname`, `day`, `time`, `loadavg`.
List only the segments you want, in the order you want them displayed;
unknown names are skipped. The values above are the defaults. This option
is ignored by the `@0xsd_no_patched_font 1` plain-text variant, which keeps
its fixed layout.

## Installation

### Install using [Tmux Plugin Manager](https://github.com/tmux-plugins/tpm)

1. Add plugin to the list of TPM plugins in `.tmux.conf`:

        set -g @plugin '0xSheepdog/tmux-0xsd-theme#main'

2. Hit `prefix + I` to fetch the plugin and source it. The theme should now be working.

### Install manually

1. Clone repo to local machine:

  git clone https://github.com/0xSheepdog/tmux-0xsd-theme \
    ~/.config/tmux/themes/tmux-0xsd-theme

2. Add this line to the bottom of your `~/.tmux.conf`:

  run-shell "~/.config/tmux/themes/tmux-0xsd-theme/0xsd.tmux"

3. Reload your `~/.tmux.conf`:

  tmux source-file ~/.tmux.conf

## License

MIT
