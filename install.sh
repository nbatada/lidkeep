#!/bin/bash
# First installation for the current user. No sudo or power-setting changes.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin

main() {
  local version=1.2.0
  local digest=db157b63ec8ec0ce8a2d5ff5507eb75e69f00d31a0c1bbc23fb70b7003647794
  local apps="${HOME:?}/Applications" existing
  local url="https://github.com/nbatada/lidkeep/releases/download/v$version/LidKeep-v$version-macOS.zip"

  if [[ "$(uname -s)" != Darwin || "$(sysctl -n hw.optional.arm64 2>/dev/null)" != 1 || "$(sw_vers -productVersion | cut -d. -f1)" -lt 13 ]]; then
    echo "LidKeep requires an Apple silicon Mac running macOS 13 or later." >&2
    exit 1
  fi
  if (( EUID == 0 )); then
    echo "Run this installer as your normal user without sudo." >&2
    exit 1
  fi
  for existing in /Applications/LidKeep.app "$apps/LidKeep.app"; do
    if [[ -e "$existing" || -L "$existing" ]]; then
      echo "LidKeep already exists at $existing. Open it from Finder."
      exit 0
    fi
  done
  if pgrep -u "$UID" -x LidKeep >/dev/null; then
    echo "LidKeep is already running. No changes made."
    exit 0
  fi

  mkdir -p "$apps"
  work="$(mktemp -d "$apps/.lidkeep.XXXXXX")"
  trap 'rm -rf "$work"' EXIT
  echo "Downloading LidKeep v${version}..."
  curl -qfsSL --proto '=https' --proto-redir '=https' "$url" -o "$work/app.zip"
  if [[ "$(shasum -a 256 "$work/app.zip" | cut -d' ' -f1)" != "$digest" ]]; then
    echo "Checksum mismatch. LidKeep was not installed." >&2
    exit 1
  fi
  ditto -x -k "$work/app.zip" "$work"
  codesign --verify --deep --strict "$work/LidKeep.app"
  plist="$work/LidKeep.app/Contents/Info.plist"
  [[ "$(plutil -extract CFBundleIdentifier raw "$plist")" == io.github.lidkeep.LidKeep &&
     "$(plutil -extract CFBundleShortVersionString raw "$plist")" == "$version" ]] || {
    echo "Unexpected app or version. LidKeep was not installed." >&2
    exit 1
  }
  mv -n "$work/LidKeep.app" "$apps/"
  [[ ! -e "$work/LidKeep.app" ]] || { echo "Destination already exists." >&2; exit 1; }
  echo "Installed in $apps. Look for SLEEP or AWAKE in the menu bar."
  open "$apps/LidKeep.app"
}

main
