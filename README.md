# Kitty Terminal Setup Guide

This guide is for Linux users who want to install kitty and use this config.

## 1) Download this repo

Open a terminal and run:

```bash
git clone https://github.com/tuilaHiu/Kitty_terminal-config-.git
cd kitty-config
```

Replace `<REPO_URL>` with the link to this repository.

## 2) Install kitty on Linux

This command is for Ubuntu / Debian Linux:

```bash
sudo apt update
sudo apt install kitty
```

If you use another Linux distribution, install kitty with your package manager.

## 3) Put the config in the kitty folder

Create the kitty config folder:

```bash
mkdir -p ~/.config/kitty/themes
```

Copy the config files:

```bash
cp -a ./kitty.conf ~/.config/kitty/kitty.conf
cp -a ./themes/catppuccin-mocha.conf ~/.config/kitty/themes/catppuccin-mocha.conf
```

After that, kitty will read the config from:

```text
~/.config/kitty/kitty.conf
```

Start kitty:

```bash
kitty
```

If kitty is already open, reload the config with:

```text
Ctrl+Shift+F5
```

## 4) Key shortcut guide

This config uses:

```conf
kitty_mod ctrl+shift
```

That means any shortcut written as `kitty_mod+...` is pressed with `Ctrl+Shift+...`.

### Current shortcuts in this config

| Shortcut | Action |
| --- | --- |
| `F1` | Open a new window in the current folder |
| `F2` | Open `vi` in the current folder |

### Example `Ctrl+Shift` shortcuts you can add

```conf
map kitty_mod+t new_tab
map kitty_mod+w close_tab
map kitty_mod+enter new_window_with_cwd
map kitty_mod+l next_layout
map kitty_mod+plus change_font_size all +2.0
map kitty_mod+minus change_font_size all -2.0
```

These mean:

- `Ctrl+Shift+T` opens a new tab
- `Ctrl+Shift+W` closes the current tab
- `Ctrl+Shift+Enter` opens a new window in the current folder
- `Ctrl+Shift+L` changes the layout
- `Ctrl+Shift++` makes the font bigger
- `Ctrl+Shift+-` makes the font smaller
- `Ctrl + Shift + ]/[` switch Kitty panes
- `Ctrl + Shift + r` Resize the panes

## Notes

- `Hack Nerd Font` should be installed for the best look.
- `~/Pictures/wm-dark.png` must exist if you want the background image.
- The theme file is in `themes/catppuccin-mocha.conf`.

## Reference

- kitty config docs: https://sw.kovidgoyal.net/kitty/conf/
- kitty install docs: https://sw.kovidgoyal.net/kitty/binary/
