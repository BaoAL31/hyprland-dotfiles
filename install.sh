#!/usr/bin/env bash
# Install the Hyprland desktop configs from this repo into $HOME.
#
# Usage: ./install.sh [--dry-run]
#
# Existing files are backed up first to ~/.dotfiles-backup-<timestamp>/.
# Nothing in the repo is symlinked; files are plain copies, so edit either
# the repo copy and re-run, or edit ~/.config and copy back into the repo.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="${HOME:?HOME is not set}"
DRY_RUN=0

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    -h|--help) sed -n '2,9p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done

run() {
  if (( DRY_RUN )); then
    printf '[dry-run] %s\n' "$*"
  else
    "$@"
  fi
}

BACKUP="$HOME_DIR/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
BACKED_UP=0

backup_existing() {
  local dest="$1"
  if [[ -e "$dest" || -L "$dest" ]]; then
    if (( DRY_RUN )); then
      printf '[dry-run] back up %s -> %s/\n' "$dest" "$BACKUP"
    else
      local rel="${dest#"$HOME_DIR"/}"
      mkdir -p "$BACKUP/$(dirname "$rel")"
      cp -a "$dest" "$BACKUP/$rel"
    fi
    BACKED_UP=1
  fi
}

# copy_tree <repo-subdir> <destination-root>
copy_tree() {
  local src_root="$1" dest_root="$2" src rel dest
  while IFS= read -r -d '' src; do
    rel="${src#"$src_root"/}"
    dest="$dest_root/$rel"
    backup_existing "$dest"
    run mkdir -p "$(dirname "$dest")"
    run cp -a "$src" "$dest"
  done < <(find "$src_root" -type f -print0 | sort -z)
}

echo "==> Installing configs from $REPO"
copy_tree "$REPO/config" "$HOME_DIR/.config"
copy_tree "$REPO/local/bin" "$HOME_DIR/.local/bin"
copy_tree "$REPO/local/share/applications" "$HOME_DIR/.local/share/applications"

echo "==> Loading dconf settings (cursor + GTK file chooser)"
if command -v dconf >/dev/null 2>&1; then
  if (( DRY_RUN )); then
    printf '[dry-run] dconf load / < %s\n' "$REPO/dconf/settings.dconf"
  else
    dconf load / < "$REPO/dconf/settings.dconf"
  fi
else
  echo "    dconf not found - skipping (install package 'dconf')"
fi

if command -v update-desktop-database >/dev/null 2>&1; then
  run update-desktop-database -q "$HOME_DIR/.local/share/applications" || true
fi

if (( BACKED_UP )); then
  if (( DRY_RUN )); then
    echo "==> Existing files would be backed up to $BACKUP"
  else
    echo "==> Previous files backed up to $BACKUP"
  fi
fi

cat <<'EOF'

==> Next steps
  1. Install packages:
       sudo pacman -S --needed $(cat packages/arch-desktop.txt | tr '\n' ' ')
  2. Add the tty1 autostart block to ~/.bash_profile (see shell/bash_profile.snippet).
  3. Check the AUTOSTART block in ~/.config/hypr/hyprland.lua (edit apps you don't use).
  4. Check the monitor block in ~/.config/hypr/hyprland.lua (default is auto-detect).
  5. Check that ~/.local/bin is on PATH, then log out and start Hyprland.
  6. Verify with: hyprctl reload   (from inside Hyprland)
EOF
