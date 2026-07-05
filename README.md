# 0xsd-tmux-theme

Powerline-styled tmux theme

Structural re-write of my 0xsd-tmux-theme. More modular and adaptable. TPM compatible.

## Requirements

TBD

## Installation

### Install using [Tmux Plugin Manager](https://github.com/tmux-plugins/tpm)

1. Add plugin to the list of TPM plugins in `.tmux.conf`:

        set -g @plugin '0xSheepdog/tmux-0xsd-theme#main'

2. Hit `prefix + I` to fetch the plugin and source it. The theme should now be working.

### Install manually

1. Clone repo to local machine:

  git clone https://github.com/0xSheepdog/tmux-0xsd-theme \
    ~/.config/tmux/themes/0xsd-tmux-theme

2. Add this line to the bottom of your `~/.tmux.conf`:

  run-shell "~/.config/tmux/themes/tmux-0xsd-theme/0xsd.tmux"

3. Reload your `~/.tmux.conf`:

  tmux source-file ~/.tmux.conf

## License

MIT
