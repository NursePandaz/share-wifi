#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p dist
stage=$(mktemp -d dist/.share-wifi.XXXXXXXX)
trap 'rm -rf -- "$stage"' EXIT
trap 'exit 1' HUP INT TERM

root="$stage/root"
install -d -m 755 "$root" "$root/DEBIAN"
install -m 644 control "$root/DEBIAN/control"
install -Dm 644 wifi-share.py "$root/usr/share/share-wifi/wifi-share.py"
install -Dm 644 share-wifi.desktop "$root/usr/share/applications/share-wifi.desktop"
install -Dm 644 org.sharewifi.policy "$root/usr/share/polkit-1/actions/org.sharewifi.policy"
install -Dm 755 share-wifi "$root/usr/bin/share-wifi"
dpkg-deb --root-owner-group --build "$root" "$stage/share-wifi.deb"
mv -fT "$stage/share-wifi.deb" dist/share-wifi_1.2.0_all.deb
