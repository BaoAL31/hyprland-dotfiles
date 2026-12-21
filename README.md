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
  bin/brightness-step       DDC/CI brightness step helper (python3, ddcutil):
                            one relative `setvcp 10 +/- N` per press, non-blocking
                            lock so overlapping key-repeats are dropped, not queued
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
  rule). It sends a single **relative** `setvcp 10 +N/-N` (no read-back) and
  uses a non-blocking lock that drops repeats arriving while the previous
  write is still in flight, so holding the hotkey steps smoothly (~8/s on this
  monitor) and nothing keeps stepping after you release it. It also works with
  relative changes made elsewhere (e.g. scrolling the Waybar brightness
  module), unlike the earlier absolute-value version with its own state file.
  Waybar's brightness module falls back to `brightnessctl` on laptop
  panels. To control a different DDC display: `DDCUTIL_DISPLAY=n` (Waybar
  module only).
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

## Complete configuration reference (changes, configs, preferences)

Everything that has been customised relative to a stock Hyprland/Waybar setup,
grouped by file. The config files themselves are the source of truth; this is
the human-readable inventory.

### Hyprland — `config/hypr/hyprland.lua`

**Monitor** — auto-detect (`output = ""`, `mode = "preferred"`, `scale = "auto"`).
The source machine pinned `HDMI-A-1` at `2560x1440@144`; see the comment in the file.

**Programs** — `terminal = kitty`, `fileManager = dolphin`, `menu = fuzzel`
(tap `Super_L` alone toggles fuzzel, guarded by `pgrep`, fires on key release so
combos don't trigger it).

**Autostart** (`hl.on("hyprland.start", …)`) — cliphist text + image watchers
(`wl-paste --watch`), `waybar`, `fcitx5 -d -r`, `blueman-applet`, `firefox`,
`steam`. The `kitty --class herdr -e herdr` line is commented out (optional
personal tool).

**Environment variables** — `XCURSOR_SIZE=24`, `HYPRCURSOR_SIZE=24`,
`EDITOR=vim`, `STEAM_FORCE_DESKTOPUI_SCALING=1.2`, and the fcitx5 IM variables
(`GTK_IM_MODULE=fcitx`, `QT_IM_MODULE=fcitx`, `XMODIFIERS=@im=fcitx`,
`SDL_IM_MODULE=fcitx`, `GLFW_IM_MODULE=fcitx`).

**Look and feel**
- Layout `dwindle`; `gaps_in = 0`, `gaps_out = 0`; `border_size = 2`;
  active border white `rgba(ffffffff)`, inactive `rgba(595959aa)`;
  `resize_on_border = false`; `allow_tearing = false`.
- `rounding = 10`, `rounding_power = 2`; `active_opacity = inactive_opacity = 1.0`.
- Shadow on: range 4, render_power 3, colour `0xee1a1a1a`.
- Blur on: size 3, passes 1, vibrancy 0.1696.
- Animations on with custom curves/springs: `easeOutQuint`, `easeInOutCubic`,
  `linear`, `almostLinear`, `quick`, spring `easy` (mass 1, stiffness 238.1191,
  dampening 24.21279333). Window open/close `popin 87%`, workspace fades,
  `zoomFactor` speed 7. **Layer open/close + fade animations are disabled**
  (`layersIn/Out`, `fadeLayersIn/Out`) so fuzzel appears instantly.
- `dwindle.preserve_split = true`; `master.new_status = "master"`;
  `scrolling.fullscreen_on_one_column = true`.

**Misc**
- `force_default_wallpaper = 0`, `disable_hyprland_logo = true`,
  `disable_splash_rendering = true`, `disable_watchdog_warning = true`,
  `background_color = "rgba(000000ff)"`.
- `on_focus_under_fullscreen = 0` — a newly opened tiled window does **not**
  steal focus from a fullscreen/maximised window. A Lua hook on
  `window.open_early` carves out *maximised* windows (`SUPER+F`): a new tile
  un-maximises the old one and tiles normally, while true fullscreen
  (`SUPER+SHIFT+F`) keeps its protection.
- `render_unfocused_fps = 120` — keeps silent-workspace gamescope/CS2 captures
  presenting at full speed (Hyprland's max).
- `cursor.inactive_timeout = 1`.

**Input**
- Keyboard `us` (no variant/options); `follow_mouse = 1`;
  `sensitivity = 0`, `accel_profile = "flat"`, `force_no_accel = true`
  (raw mouse input, no pointer acceleration).
- Touchpad: `natural_scroll = true`.
- Gestures: 3-finger horizontal swipe = switch workspace; 3-finger
  vertical swipe = volume ±0.25 % per delta unit via `wpctl` (capped at 1).

**Keybind changes vs stock Hyprland**
- `SUPER+C` uses the graceful close handshake (`window.close`), **not**
  `window.kill` — closing one Firefox window no longer SIGKILLs every window.
- `SUPER+SHIFT+V` (toggle floating) was removed — everything is always tiled.
- `SUPER+F` toggles **maximised** (cropped) state; `SUPER+SHIFT+F` toggles
  true fullscreen. `SUPER+P` pseudo-tile, `SUPER+J` toggle split.
- `SUPER+V` opens clipboard history (cliphist → fuzzel → `wl-copy`);
  `CTRL+SHIFT+V` is deliberately unbound.
- `SUPER+M` runs `hyprshutdown` if present, otherwise `hyprctl dispatch
  'hl.dsp.exit()'`.
- `SUPER+B` resets waybar (`pkill -USR1 waybar`); `SUPER+E` dolphin;
  `SUPER+R`/`SUPER+D`/tap `Super_L` → fuzzel; `ALT+Z` → fcitx5 toggle;
  `ALT+Tab` cycles windows; `SUPER+S` scratchpad (`special:magic`);
  `SUPER+SHIFT+S` region screenshot to `~/Pictures/Screenshots`.
- Brightness: `SUPER+Page_Up/Down` and `XF86MonBrightnessUp/Down` call
  `~/.local/bin/brightness-step ±5` (DDC/CI).
- Volume: `XF86AudioRaise/Lower/Mute` via `wpctl` (2 % steps, max 100 %),
  `XF86AudioMicMute` toggles source mute, media keys via `playerctl`.
- Full table of every bind is in the *Keybinds* section above.

**Window rules** (all tiling-friendly — **no rule sets `float = true`**)
- `tile-everything` / `tile-everything-title`: force `float = false` for all
  classes/titles, overriding apps' and dialogs' float requests.
- `suppress-maximize-events`: ignores apps' own maximise requests.
- `fix-xwayland-drags`: `no_focus` for unnamed floating XWayland helpers.
- `move-hyprland-run`: `hyprland-run` window stays tiled.
- `herdr-workspace-2` (`^herdr$` → workspace 2); `steam-workspace-3`
  (`^steam$` → workspace 3, silent, no initial focus);
  `steam-games-workspace-3` (`^steam_app_[0-9]+$` → workspace 3, silent, tiled).
- Workspace 9 is the "automation" workspace — all `silent`, `no_initial_focus`,
  tiled:
  `scraper-browsers` (`^scraper-chromium$`), `agent-web-browsers`
  (`^agent-web-browser$`), `cs2-renders`
  (`^(cs2|cs2-.*|Counter-Strike.*|hl2_linux|gamescope)$`, fullscreen,
  `render_unfocused`), `wine-games` (class ends in `exe` or starts with `wine`,
  `render_unfocused`), `roblox-wine` (`.*[Rr]oblox.*`, tiled, no float).
- `hide-swift-voice-indexer`: `steam_proton` windows titled
  `swift-demo-voice-indexer` go to `special:swiftindex` silently so the
  CS2 render pipeline's 1 s Proton window never flashes.

### Waybar — `config/waybar/`

- Dock at the **bottom**, layer `top`, `height = 44`, `width = 0`,
  `margin = 0`, `spacing = 0`, `reload_style_on_change = true`.
- Font `GoogleSansCode Nerd Font`, 17 px, weight 500.
- Theme: imports `themes/catppuccin-mocha.css` (other palettes: frappe, latte,
  macchiato) but the base colours are overridden to a **monochrome dark** set:
  accent `#ffffff`, fg `#e6e6e6`, bg-0 `#0a0a0a`, bg-1 `#141414`,
  bg-2 `#1e1e1e`, bg-3 `#2a2a2a`, border `#666666`; the bar paints `@shadow`
  behind a 3 px-inset `@bg-0` pill. `* { all: initial; }` resets the GTK theme.
- Module layout:
  - **left**: `custom/user`, dividers, `hyprland/workspaces` (persistent 5
    workspaces, scroll to move), `hyprland/window` (rewrites kitty/zsh → "Terminal").
  - **center**: `temperature` (thermal-zone 1, critical at 90 °C),
    `memory` + `cpu` (10 s interval, warning 75 / critical 90),
    `custom/distro` (Arch icon), `idle_inhibitor`, `clock#time` (`%H:%M`) and
    `clock#date` (`%d-%m`, calendar tooltip on click), `network` (click → menu
    script, right-click → off), `bluetooth` (click → enable + blueman-manager,
    right-click → disable), `custom/update` (hourly `scripts/update data`).
  - **right**: `mpris`, grouped `pulseaudio` output + input, `custom/backlight`
    (`scripts/backlight-ddc`, scroll up/down 5 %), `battery` (warning 20 /
    critical 10, desktop notifications with `timeout 2`), `custom/power`
    (click → power menu script).
- Dividers are made with `custom/left#*` / `custom/right#*` powerline glyph
  modules (`modules/custom/dividers.jsonc`).
- Optional modules present but **not enabled** in `config.jsonc`: `tray`,
  `wlr/taskbar`, `group/wireplumber` (commented in the `include` list).
- Scripts in `scripts/`: `backlight` (sysfs), `backlight-ddc` (DDC/CI with
  `brightnessctl` fallback — laptop-capable), `bluetooth`, `network`, `power`,
  `update`, `volume`.

### fuzzel — `config/fuzzel/fuzzel.ini`

GoogleSansCode Nerd Font 16 px, icons enabled, centered overlay, 50 % width,
14 lines, pads 32/16/10, `fzf` match mode over
`filename,name,generic,exec,keywords`, match counter. Catppuccin Mocha colours
(`background 1e1e2ef2`, text `cdd6f4ff`, match `89b4faff`, selection `313244ff`)
with a **cyan border `33ccffee`** (matches the Hyprland accent stop), 2 px
border, 10 px radius, 6 px selection radius. `terminal = kitty -e {cmd}`.

### kitty — `config/kitty/kitty.conf`

- `copy_on_select clipboard` (selection auto-copies).
- `ctrl+c` → `copy_or_interrupt` (copies when text is selected, otherwise
  sends SIGINT — keeps shell/opencode Ctrl+C behaviour).
- `ctrl+v` → `paste_from_clipboard`; `ctrl+shift+v` and `shift+insert` are
  unbound (`no_op`) so Ctrl+V is the single paste key.
- `enable_audio_bell no`.
- `symbol_map U+FF00-U+FFEF "Noto Sans Mono CJK TC"` fallback for fullwidth
  symbols (e.g. ｜).

### fcitx5 — `config/fcitx5/`

Group `Default`, default IM **Unikey** (Vietnamese, `InputMethod=Telex`,
`OutputCharset=Unicode`) with `keyboard-us` as the base layout; notifications
hidden. Toggled with `ALT+Z` (`fcitx5-remote -t`); use `fcitx5-configtool` to
change.

### GTK / dconf — `config/gtk-3.0/settings.ini`, `dconf/settings.dconf`

- GTK theme `Adwaita-dark`, icon theme `Papirus-Dark`,
  `gtk-application-prefer-dark-theme = true`.
- Cursor size 24, theme `default`.
- GTK file chooser: `location-mode = path-bar`, date format `regular`,
  hidden files off, type/size columns on, directories not sorted first,
  sidebar width 167, stored window size 640×347.

### Default applications — `config/mimeapps.list`

- PDF / X-PDF / ePub → `org.pwmt.zathura.desktop` (zathura + mupdf plugin).
- mp4, mkv, webm, mov, avi, mpeg, ogg, m2t → `mpv.desktop`.
- `http`, `https`, `text/html`, `image/png`, `image/jpeg` →
  `firefox-current-workspace.desktop`, a local `.desktop` that runs
  `open-link %u` in a **new Firefox window on the currently focused Hyprland
  workspace** (instead of remote-opening into an MRU window on another
  workspace).
- `text/plain` → gnome TextEditor; Python/shell/Lua/Perl/Ruby/PHP files →
  `nvim.desktop`; `roblox-studio-auth://` → local Roblox Studio auth handler.

### Audio — `config/pipewire/`, `config/wireplumber/`, `pavucontrol.ini`

- `pipewire/pipewire.conf.d/10-cs2-silent-sink.conf`: permanent null sink
  **`cs2_silent`** ("CS2 Silent") so CS2/Wine audio can be routed away and
  muted permanently (CS2 opens several streams per launch that share one
  WirePlumber restore slot, so a plain mute never stuck).
- `wireplumber/…/99-cs2archive-mute-cs2.conf`: sets `mute = true`,
  `channelVolumes = [0, 0]` for `application.name = "cs2"` (recorded WAV
  unaffected).
- `wireplumber/…/50-disable-unused-hdmi.conf`: disables the AMD HDMI/DP audio
  card `alsa_card.pci-0000_2d_00.1` because the monitor has no speakers
  (machine-specific — delete on a machine that uses HDMI audio).
- `pavucontrol.ini`: window 500×400, volume meters shown, hidden channels off.

### mpv — `config/mpv/mpv.conf`

`target-colorspace-hint=no` — stops mpv from switching an HDR-capable display
into HDR when it goes fullscreen (POV exports are SDR BT.709).

### Portals — `config/xdg-desktop-portal/hyprland-portals.conf`

Default portal `hyprland;gtk`; **file chooser** uses `kde;gtk` (KDE file
dialog) rather than the Hyprland/GTK chooser.

### Herdr (optional) — `config/herdr/config.toml`

Keybinds: `prefix+=` split vertical, `alt+arrows` focus pane, and
`remote_image_paste` moved from `ctrl+v` to `ctrl+alt+v` so Ctrl+V reaches the
pane app. Sound files are not shipped (paths point at Herdr's own sounds dir).
Skip the whole folder if you don't use Herdr.

### Packaging changes (diff between the live machine and this repo)

1. `hyprland.lua` monitor block set to auto-detect (was `HDMI-A-1 2560x1440@144`).
2. `brightness-step` calls use `~/.local/bin/brightness-step` (was
   `/home/bao/.local/bin/brightness-step`).
3. `hl.exec_cmd("kitty --class herdr -e herdr")` commented out in autostart.
4. Merged from the laptop side: waybar `battery.jsonc` notifications wrapped
   in `timeout 2`, and `scripts/backlight-ddc` gained the `brightnessctl`
   fallback for laptop panels.
5. `firefox-current-workspace.desktop` uses `Exec=open-link %u` (was an
   absolute `/home/bao/...` path).
6. Upstream `waybar/install` helper script removed (it is unrelated to this
   setup and would overwrite files if run).
7. Excluded personal/stateful files — see *What is deliberately NOT included*.
8. `local/bin/brightness-step` rewritten: the hot path is a single **relative**
   `ddcutil --noverify setvcp 10 +N|-N` with a **non-blocking** lock instead of
   read-state → absolute `setvcp` under a blocking `flock` + 200 ms throttle.
   The old version dropped fast taps inside 200 ms and queued the remaining
   repeat processes, which then kept stepping the monitor after the key was
   released; the new one applies every press immediately (~130 ms round trip
   including python + ddcutil) and drops only repeats that overlap an in-flight
   write. It no longer keeps a brightness value in a state file, so changes
   made from the Waybar scroll module (relative `setvcp`) can't desync it.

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
