#!/usr/bin/env bash

# flow icons isn't in zed's registry, so this script will download the premium set (requires a license key) and then install it in zed as a dev extension

set -euo pipefail

dir="${XDG_DATA_HOME:-$HOME/.local/share}/flow-icons-zed"
[ -d "$dir" ] || git clone https://github.com/BenjaminHalko/flow-icons-zed.git "$dir"

printf 'Paste your Flow Icons license key, then press Enter: '
IFS= read -rs key
echo
if [ ${#key} -lt 8 ]; then
  echo "Only ${#key} characters, looks cut off. Nothing downloaded."
  exit 1
fi

FLOW_ICONS_LICENSE="$key" node "$dir/update-icons.cjs"
echo "Finished! In Zed run 'zed: install dev extension' and pick $dir"
