#!/bin/bash
# Install or update the existing copy in place. Never force-kill a power monitor.
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin

verify_lidkeep() {
  local app="$1" plist="$1/Contents/Info.plist"
  [[ -d "$app" && ! -L "$app" && -f "$plist" && ! -L "$plist" &&
     "$(plutil -extract CFBundleIdentifier raw "$plist")" == io.github.lidkeep.LidKeep &&
     "$(plutil -extract CFBundleExecutable raw "$plist")" == LidKeep &&
     -x "$app/Contents/MacOS/LidKeep" ]] || return 1
  codesign --verify --deep --strict "$app"
}

quit_lidkeep_for_update() {
  # Use the app's normal Quit path. It cancels scans and waits for sleep restoration.
  /usr/bin/osascript -l JavaScript - "$1" <<'JS'
ObjC.import('AppKit')
function run(argv) {
    const matches = $.NSRunningApplication.runningApplicationsWithBundleIdentifier('io.github.lidkeep.LidKeep')
    const active = []
    for (let i = 0; i < matches.count; i++) {
        const app = matches.objectAtIndex(i)
        if (app.terminated) continue
        if (app.bundleURL.path.js !== argv[0] ||
            app.executableURL.path.js !== argv[0] + '/Contents/MacOS/LidKeep') {
            throw Error('A different copy of LidKeep is running. Nothing was replaced.')
        }
        active.push(app)
    }
    for (const app of active) {
        if (!app.terminate) throw Error('LidKeep declined to quit. Nothing was replaced.')
    }
    for (let i = 0; i < 300; i++) {
        if (active.every(app => app.terminated)) return
        $.NSRunLoop.currentRunLoop.runUntilDate($.NSDate.dateWithTimeIntervalSinceNow(0.1))
    }
    throw Error('LidKeep is still busy or waiting for sleep restoration. Nothing was replaced.')
}
JS
  [[ "$(pmset -g | awk '$1=="SleepDisabled" {print $2; found=1} $1=="disablesleep" {legacy=$2} END {if (!found) print legacy}')" == 0 ]] || {
    echo "Normal sleep could not be verified. The existing copy is unchanged." >&2
    return 1
  }
}

install_lidkeep() (
  set -euo pipefail
  local version=1.2.1
  local digest=5e4016c2c4b8965388d5666b6c6e86c085e93ea5a683b441d31f8709479273de
  # EXIT runs after Bash releases function locals. Keep rollback paths in this subshell.
  source="${1:-}"
  apps="${HOME:?}/Applications"
  local url="https://github.com/nbatada/lidkeep/releases/download/v$version/LidKeep-v$version-macOS.zip"
  if [[ "$(uname -s)" != Darwin || "$(sysctl -n hw.optional.arm64 2>/dev/null)" != 1 || "$(sw_vers -productVersion | cut -d. -f1)" -lt 13 ]]; then
    echo "LidKeep requires an Apple silicon Mac running macOS 13 or later." >&2
    exit 1
  fi
  (( EUID != 0 )) || { echo "Run the installer as your normal user without sudo." >&2; exit 1; }
  if [[ -n "$source" && -n "${2:-}" ]]; then
    apps="$2"
  elif [[ -e /Applications/LidKeep.app || -L /Applications/LidKeep.app ]]; then
    [[ ! -e "$apps/LidKeep.app" && ! -L "$apps/LidKeep.app" ]] || {
      echo "Two installed copies found. Neither was replaced." >&2; exit 1;
    }
    apps=/Applications
  fi
  target="$apps/LidKeep.app"
  mkdir -p "$apps"
  if [[ -e "$target" || -L "$target" ]]; then
    verify_lidkeep "$target" || { echo "Cannot verify $target. Nothing was replaced." >&2; exit 1; }
    if [[ -z "$source" ]]; then
      current="$(plutil -extract CFBundleShortVersionString raw "$target/Contents/Info.plist")"
      if awk -v a="$current" -v b="$version" 'BEGIN {
        if (a !~ /^[0-9]+[.][0-9]+[.][0-9]+$/) exit 0
        split(a,x,"."); split(b,y,".")
        for (i=1;i<=3;i++) if (x[i]+0 != y[i]+0) exit (x[i]+0 > y[i]+0 ? 0 : 1)
        exit 0
      }'; then
        echo "Keeping the existing LidKeep $current."
        open "$target"
        exit 0
      fi
    fi
  fi

  work="$(mktemp -d "$apps/.lidkeep-install.XXXXXX")"
  cleanup_install() {
    if [[ -d "$work/previous.app" ]]; then
      if [[ ! -e "$target" && ! -L "$target" ]]; then
        mv -n "$work/previous.app" "$target" && open -g "$target"
      fi
      if [[ -d "$work/previous.app" ]]; then
        echo "Previous copy preserved in $work/previous.app" >&2
        return
      fi
    fi
    rm -rf "$work"
  }
  trap cleanup_install EXIT
  trap 'exit 1' INT HUP TERM
  if [[ -n "$source" ]]; then
    ditto "$source" "$work/LidKeep.app"
    version="$(plutil -extract CFBundleShortVersionString raw "$source/Contents/Info.plist")"
  else
    echo "Downloading LidKeep v${version}…"
    curl -qfsSL --proto '=https' --proto-redir '=https' "$url" -o "$work/app.zip"
    [[ "$(shasum -a 256 "$work/app.zip" | cut -d' ' -f1)" == "$digest" ]] || {
      echo "Download verification failed. Nothing was replaced." >&2; exit 1;
    }
    ditto -x -k "$work/app.zip" "$work"
  fi
  verify_lidkeep "$work/LidKeep.app" || { echo "Invalid app. Nothing was replaced." >&2; exit 1; }
  [[ "$(plutil -extract CFBundleShortVersionString raw "$work/LidKeep.app/Contents/Info.plist")" == "$version" ]] || exit 1
  if [[ -e "$target" || -L "$target" ]]; then
    verify_lidkeep "$target" || exit 1
    previous_id="$(stat -f '%d:%i' "$target")"
    echo 'Stopping LidKeep file work and quitting the previous copy…'
    quit_lidkeep_for_update "$target"
    verify_lidkeep "$target" || exit 1
    [[ "$(stat -f '%d:%i' "$target")" == "$previous_id" ]] || { echo "LidKeep changed during installation." >&2; exit 1; }
    if ! mv "$target" "$work/previous.app"; then
      open -g "$target"
      exit 1
    fi
  elif pgrep -x -u "$UID" LidKeep >/dev/null; then
    echo "A different copy of LidKeep is running. No duplicate was installed." >&2
    exit 1
  fi
  mv -n "$work/LidKeep.app" "$apps/"
  [[ ! -e "$work/LidKeep.app" ]] || exit 1
  if ! verify_lidkeep "$target" || ! open "$target"; then
    mv "$target" "$work/failed.app"
    echo "LidKeep did not open. Restoring the previous copy if available." >&2
    exit 1
  fi
  if [[ -d "$work/previous.app" ]]; then mv "$work/previous.app" "$work/replaced.app"; fi
  echo "Installed LidKeep v$version in $apps."
)

# The local build and the one-line download use the same replacement procedure.
if [[ -z "${BASH_SOURCE[0]:-}" || "${BASH_SOURCE[0]}" == "$0" ]]; then
  install_lidkeep
fi
