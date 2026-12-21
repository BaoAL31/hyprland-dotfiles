# Hyprland / Arch desktop dotfiles

A snapshot of a working Hyprland (Lua config) desktop on Arch Linux:
Catppuccin-styled Waybar, fuzzel launcher, kitty, fcitx5, PipeWire audio
tweaks, and the helper scripts the keybinds call.

Everything here is a **plain copy** placed under `$HOME` by `install.sh` —
no symlink managers, no build step.

## Layout

```
config/                 ->  ~/.config/
  hypr/hyprland.lua         Hyprland config (Lua API): monitors, autostart,
                            env, look & feel, animations, gestures, keybinds,
                            window rules
  waybar/                   status bar: config.jsonc, style.css, modules/,
                            scripts/, themes/, assets/
  kitty/kitty.conf          terminal
  fuzzel/fuzzel.ini         app launcher
  fcitx5/                   input method config (default: Unikey / Telex)
  gtk-3.0/settings.ini      Adwaita-dark + Papirus-Dark
  mimeapps.list             default apps (zathura for PDF/ePub, mpv for video,
                            Firefox-on-current-workspace for links)
  mpv/mpv.conf              disable HDR swapchain hint when fullscreening
  pipewire/…                permanent silent sink for CS2 audio (optional)
  wireplumber/…             mute CS2 streams; disable unused HDMI audio (optional)
  xdg-desktop-portal/       portal preference: hyprland + kde file chooser
  pavucontrol.ini
  herdr/config.toml         optional: Herdr keybinds (only if you use Herdr)
local/
  bin/brightness-step       DDC/CI brightness step helper (python3, ddcutil)
  bin/open-link             open a URL in a new Firefox window on the current
                            Hyprland workspace (used by the mimeapps entries)
  share/applications/firefox-current-workspace.desktop
dconf/settings.dconf        cursor size/theme + GTK file chooser prefs
shell/bash_profile.snippet  tty1 -> exec Hyprland autostart block
packages/
  arch-desktop.txt          packages needed for this setup (pacman names)
  arch-explicit-all.txt     full `pacman -Qqe` of the source machine, for reference
install.sh                  copies everything into $HOME, backing up conflicts
```

## What is deliberately NOT included

- `~/.config/herdr/` (runtime state, logs, plugins) and `~/.config/ovis/`
  (accounts, device IDs, relay identity). Only the portable
  `herdr/config.toml` is here.
- Browser profiles, SSH/GPG keys, KeePass databases, OpenCode provider keys,
  `strata/` env files with API keys.
- Personal autostart entries and helper scripts (steam game IDs, CS2 capture
  pipelines, Roblox/Wine auth, Syncthing, etc.).
- Machine-specific paths: the Hyprland monitor block is auto-detect
  (`output = ""`, `mode = "preferred"`) and `brightness-step` is called via
  `~/.local/bin/…` instead of a hardcoded home directory.

## Install

Tested on Arch Linux with Hyprland 0.57 (Lua config), Waybar 0.16, kitty 0.51.

```sh
# 1. Packages (core set)
cd ~/Projects/dotfiles
sudo pacman -S --needed $(cat packages/arch-desktop.txt | tr '\n' ' ')

# 2. Copy configs into place (backs up anything it replaces to
#    ~/.dotfiles-backup-<timestamp>/)
./install.sh            # add --dry-run to preview

# 3. Enable tty1 autostart: add the block from shell/bash_profile.snippet
#    to ~/.bash_profile

# 4. Log out and log in on tty1, or run `Hyprland` from another TTY.
```

`install.sh` writes:

| from repo | to |
|---|---|
| `config/**` | `~/.config/**` |
| `local/bin/**` | `~/.local/bin/**` (keeps +x) |
| `local/share/applications/**` | `~/.local/share/applications/**` |
| `dconf/settings.dconf` | `dconf load /` |

It does **not** touch `~/.bash_profile` — apply the snippet yourself.

If anything looks off after login: `hyprctl reload` picks up config edits;
Hyprland's own errors appear in the terminal it was started from (or
`$XDG_RUNTIME_DIR/hypr/<instance>/hyprland.log`).

## Post-install tweaks to expect

- **Monitor** — the shipped `hl.monitor` block auto-detects. To pin a
  resolution like the original 1440p desktop:
  ```lua
  hl.monitor({ output = "HDMI-A-1", mode = "2560x1440@144", position = "auto", scale = "auto" })
  ```
- **Autostart** — `hl.on("hyprland.start", …)` in `hyprland.lua` launches
  cliphist watchers, waybar, fcitx5, blueman-applet, Firefox and Steam. Remove
  apps you don't want; the Herdr line is commented out.
- **Keybinds** — complete list (also see the `BINDS` section of `hyprland.lua`,
  which is the source of truth). `SUPER` (the Windows key) is the main modifier:

  | Bind | Action |
  |---|---|
  | `SUPER+Q` | open kitty |
  | `SUPER+R` / `SUPER+D` / tap `Super_L` | fuzzel launcher (tap toggles) |
  | `SUPER+E` | dolphin file manager |
  | `SUPER+V` | clipboard history picker (cliphist + fuzzel) |
  | `SUPER+C` | close window |
  | `SUPER+M` | exit Hyprland (`hyprshutdown` if installed, else `hyprctl dispatch exit`) |
  | `SUPER+B` | reload waybar (`pkill -USR1 waybar`) |
  | `SUPER+F` | toggle maximize |
  | `SUPER+SHIFT+F` | toggle fullscreen |
  | `SUPER+P` | toggle pseudo-tile |
  | `SUPER+J` | toggle split (dwindle) |
  | `SUPER+arrows` | move focus |
  | `SUPER+SHIFT+arrows` | move window |
  | `SUPER+ALT+arrows` | resize window (40 px, repeat) |
  | `SUPER+ALT` + LMB / RMB | drag move / resize window |
  | `SUPER+1..0` | switch workspace 1–10 |
  | `SUPER+SHIFT+1..0` | move window to workspace 1–10 |
  | `CTRL+SUPER+left/right` | previous / next workspace |
  | `CTRL+SHIFT+SUPER+left/right` | move window to previous / next workspace |
  | `SUPER+mouse wheel down/up` | next / previous workspace |
  | `SUPER+S` | toggle scratchpad (`special:magic`) |
  | `SUPER+ALT+S` | move window to scratchpad |
  | `SUPER+SHIFT+S` | region screenshot → `~/Pictures/Screenshots` (hyprshot) |
  | `ALT+Tab` | cycle windows |
  | `ALT+Z` | toggle fcitx5 input method |
  | `SUPER+Page_Up` / `SUPER+Page_Down` | brightness ±5 (`brightness-step`) |
  | `XF86AudioRaise/Lower/Mute` | volume via `wpctl` |
  | `XF86AudioMicMute` | toggle mic mute |
  | `XF86AudioNext/Prev/Play/Pause` | media via `playerctl` |
  | `XF86MonBrightnessUp/Down` | brightness ±5 (`brightness-step`) |

  Also included: kitty key overrides in `config/kitty/kitty.conf`
  (`Ctrl+C` copy-or-interrupt, `Ctrl+V` paste, `copy_on_select`), and
  optionally Herdr keybinds in `config/herdr/config.toml`.
- **Brightness** — `brightness-step` uses `ddcutil` (DDC/CI over I2C); make
  sure your user can access `/dev/i2c-*` (usually the `i2c` group, or a udev
  rule). Waybar's brightness module falls back to `brightnessctl` on laptop
  panels. To control a different DDC display: `DDCUTIL_DISPLAY=n`.
- **Input method** — fcitx5 is configured with Unikey (Vietnamese, Telex) as
  the default IM. Change or remove via `fcitx5-configtool`.
- **CS2 / audio rules** — `pipewire/…/10-cs2-silent-sink.conf` and the two
  `wireplumber/…/*.conf` files are optional game-audio tweaks; delete them if
  you don't need a silent CS2 sink or an unused HDMI audio device hidden.
- **`mimeapps.list`** points at a few `.desktop` files that may not exist on a
  fresh system (`nvim.desktop`, `roblox-studio-auth.desktop`). Missing entries
  are ignored; edit to taste.
- **Missing theme assets** — the GTK theme is plain `Adwaita-dark` and icons
  `Papirus-Dark` (in `packages/arch-desktop.txt`). Waybar uses Nerd Font
  glyphs from `ttf-nerd-fonts-symbols` / `ttf-googlesanscode-nerd`.

## Updating the repo from the live machine

Files are copies, so after changing `~/.config/...` on the machine, copy the
changed file back into `config/...` and commit. For example:

```sh
cp ~/.config/hypr/hyprland.lua ~/Projects/dotfiles/config/hypr/hyprland.lua
git -C ~/Projects/dotfiles add -A && git -C ~/Projects/dotfiles commit -m "update hypr config"
```

## Host-specific files intentionally left out

These live on the source machine and do not travel well:
`~/.config/opencode/`, `~/.config/keepassxc/`, `~/.config/mozilla/`,
`~/.config/autostart/` (personal app paths), `~/.config/snapserver/`,
`~/.config/strata/`, and `~/.local/share/applications/` entries for games,
Cursor, AppImages and Roblox.
