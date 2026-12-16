# Cudy TR3000 v1 clean ubootmod 112M build

Builds a trimmed ImmortalWrt 24.10 image for the **Cudy TR3000 v1** using the
`ubootmod` / **112M** MTD layout. Built on GitHub Actions from the
`padavanonly/immortalwrt-mt798x-6.6` source at commit
`c7b9308b29a040cf6b17dffdbce83848107553d2` (version string
`r33657-c7b9308b29`).

## What is kept

- Base OpenWrt/ImmortalWrt system, storage and USB support (no USB NIC drivers)
- Kernel modules required for WireGuard and OpenClash:
  `kmod-wireguard`, `kmod-tun`, `kmod-inet-diag`, `kmod-nft-tproxy`,
  `kmod-ipt-tproxy`, plus the target's normal kernel module set
- LuCI light, firewall UI, bootstrap theme, zh-CN base/firewall translations
- LuCI Wi-Fi configuration for the MediaTek driver (`luci-app-mtwifi-cfg`) and
  the LuCI package manager (`luci-app-package-manager`)
- OpenSSH userland from the reference configuration: `openssh-keygen` and
  `openssh-sftp-server` (Dropbear remains the SSH server; the OpenSSH server is
  not included)
- The MediaTek vendor Wi-Fi stack (`kmod-mt_wifi`, `mtwifi-cfg`, `wifi-dats`,
  `wpad-openssl`, `iw`, `iwinfo`)

## What is removed / not preinstalled

- All `kmod-usb-net-*` USB network adapter drivers
- OpenClash, Passwall, ttyd, EQoS, TurboACC, wrtbwmon, Bandix, Aurora and
  similar user-facing apps
- `kmod-mtd-rw` and OpenClash's userspace dependencies
- Optional diagnostic userland: `htop`, `nano`, `tcpdump`

WireGuard/OpenClash userspace can be installed after flashing, for example:

```sh
opkg update
opkg install wireguard-tools luci-proto-wireguard
```

OpenClash itself is not in the official feeds; its ipk/feed must be added
separately.

## Build

Actions → **Build TR3000 clean ubootmod 112M** → **Run workflow**.

The resulting artifact is `tr3000-clean-ubootmod-112m` and contains:

- `immortalwrt-mediatek-filogic-cudy_tr3000-v1-ubootmod-squashfs-sysupgrade.bin`
- the matching package manifest (when generated)
- `build-info.txt`
- `SHA256SUMS`

## Flashing

Use the **U-Boot web recovery** page at `http://192.168.1.1`:

1. Hold the reset button while powering on until the LED blinks.
2. Connect a PC to the router LAN, open `http://192.168.1.1`.
3. Select the **112m** MTD layout. Do **not** select `default` (64M) or `122m`.
4. Upload the `*cudy_tr3000-v1-ubootmod-squashfs-sysupgrade.bin` file.
5. Do not touch the U-Boot/BL2/GPT/Factory update options.

The resulting UBI rootfs uses the 112M layout; the sysupgrade image is for this
layout only.
