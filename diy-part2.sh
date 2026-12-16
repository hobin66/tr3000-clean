#!/usr/bin/env bash
#
# Source patches for the clean Cudy TR3000 v1 ubootmod build.
# The workflow runs this from the OpenWrt source root after package feeds are installed.

set -euo pipefail

TARGET_MAKEFILE="target/linux/mediatek/Makefile"
DEFAULT_SETTINGS_MAKEFILE="package/emortal/default-settings/Makefile"

# Do not pull the ttyd LuCI application into every image.
sed -i 's/ luci-app-ttyd//' "$TARGET_MAKEFILE"

# Do not preinstall any USB network adapter driver (the user explicitly wants these removed).
sed -i 's/kmod-usb-net-rndis //' "$TARGET_MAKEFILE"

# default-settings should pull lightweight LuCI rather than the full LuCI bundle.
sed -i 's/^  DEPENDS:=+luci$/  DEPENDS:=+luci-light/' "$DEFAULT_SETTINGS_MAKEFILE"

if grep -q 'luci-app-ttyd\|kmod-usb-net-rndis' "$TARGET_MAKEFILE"; then
	echo "ERROR: failed to remove the LuCI ttyd / USB network default packages" >&2
	exit 1
fi

if ! grep -q 'DEPENDS:=+luci-light' "$DEFAULT_SETTINGS_MAKEFILE"; then
	echo "ERROR: failed to switch default-settings to LuCI light" >&2
	exit 1
fi

echo "Clean-build source patches applied."
