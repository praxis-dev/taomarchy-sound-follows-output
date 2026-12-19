#!/usr/bin/env bash
# Install or remove sound-follows-output for the current user.
#   ./install.sh            install
#   ./install.sh --remove   remove
# Apps pick the change up at their next start.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
dir="${XDG_CONFIG_HOME:-$HOME/.config}/pipewire/client.conf.d"
link="$dir/taomarchy-sound-follows-output.conf"

if [[ "${1:-}" == "--remove" ]]; then
  rm -f "$link"
  echo "Removed. Restart the apps that play sound."
  exit 0
fi

mkdir -p "$dir"
ln -sfn "$here/sound-follows-output.conf" "$link"
echo "Installed. Restart the apps that play sound."
