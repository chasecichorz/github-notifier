#!/bin/sh
# Installs GitHub Notifier for your own account. No administrator needed.
#   ./install.sh            install, and start it at every login
#   ./install.sh --remove   take it away again (your settings are kept)
set -eu
here=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin"
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
auto="${XDG_CONFIG_HOME:-$HOME/.config}/autostart"

if [ "${1:-}" = "--remove" ]; then
  "$bin/github-notifier" --quit 2>/dev/null || true
  rm -f "$bin/github-notifier" "$apps/github-notifier.desktop" "$auto/github-notifier.desktop"
  echo "GitHub Notifier was removed. Your settings are still in ~/.config/github-notifier."
  exit 0
fi

for need in python3 gh; do
  command -v "$need" >/dev/null 2>&1 || { echo "Please install $need first."; exit 1; }
done
python3 -c 'import gi; gi.require_version("Gtk", "3.0"); from gi.repository import Gtk' 2>/dev/null || {
  echo "Please install GTK 3 for Python first. It is called python3-gi on Debian and Ubuntu,"
  echo "python3-gobject on Fedora, and python-gobject on Arch."
  exit 1
}
mkdir -p "$bin" "$apps" "$auto"
install -m 755 "$here/github-notifier" "$bin/github-notifier"
install -m 644 "$here/data/github-notifier.desktop" "$apps/github-notifier.desktop"
sed "s|^Exec=github-notifier|Exec=$bin/github-notifier|" \
  "$here/data/github-notifier-autostart.desktop" > "$auto/github-notifier.desktop"
sed -i "s|^Exec=github-notifier|Exec=$bin/github-notifier|" "$apps/github-notifier.desktop"
echo "Installed. It starts by itself the next time you log in."
echo "To start it now, run: $bin/github-notifier"
gh auth status >/dev/null 2>&1 || echo 'You are not signed in to GitHub yet. Run: gh auth login'
