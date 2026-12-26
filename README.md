# LidKeep for Mac

Keep your MacBook running with the lid closed. LidKeep lives in the menu bar.

**[Download LidKeep v1.2.0 for Mac (.dmg)](https://github.com/nbatada/lidkeep/releases/download/v1.2.0/LidKeep-v1.2.0-macOS.dmg)** · [ZIP instead](https://github.com/nbatada/lidkeep/releases/download/v1.2.0/LidKeep-v1.2.0-macOS.zip)

Requires an Apple silicon Mac with macOS 13 or later. The first power change requires administrator approval for this account and app build.

**This app is ad-hoc signed. It has no Developer ID signature or Apple notarization.** macOS may block the first launch.

**On first launch**, macOS may ask about notifications and access to Downloads. LidKeep checks file names, sizes and dates in Downloads, git, data and projects under your home folder. It reads file contents for duplicate comparisons only when you choose **Find duplicates**.

## Install from Terminal

For a first install, copy this one line into Terminal and press Return. It runs the [installer for v1.2.0](https://github.com/nbatada/lidkeep/blob/badedd526d826160a31d3f217a91757f40b6e25a/install.sh). Review it before running if you’re unsure.

```bash
curl -qfsSL --proto '=https' https://raw.githubusercontent.com/nbatada/lidkeep/badedd526d826160a31d3f217a91757f40b6e25a/install.sh | /bin/bash
```

The installer checks the ZIP’s SHA-256 checksum and the app’s ad-hoc signature, installs LidKeep in `~/Applications` and opens it. It leaves an existing installation or running copy alone. Look for **💤 SLEEP** or **🟢 AWAKE** in the menu bar.

## Install with Finder

[Check your download](#check-your-download) before opening it.

1. Double-click **LidKeep-v1.2.0-macOS.dmg** in Downloads.
2. Drag **LidKeep** onto the **Applications** shortcut in the window.
3. Open **LidKeep** from **Applications**. Look for **💤 SLEEP** or **🟢 AWAKE** in the menu bar.

**Using the ZIP?** Double-click the ZIP, then drag **LidKeep** to **Applications**. Open it as in step 3.

## Upgrade an older copy

If the menu bar shows AWAKE, select **TURN OFF** (or **KEEP AWAKE** in v1.0.0). Confirm **💤 SLEEP**, then quit LidKeep. Use the DMG to replace the old copy in its existing Applications folder. If you installed from Terminal, use **Finder → Go → Go to Folder** and enter `~/Applications`. Check that the menu shows `v26dec_5`.

## If macOS blocks the first launch

If macOS says it can’t verify the developer, continue only if you trust the source and the checksum passed. The Terminal installer checks it automatically.

1. After trying to open LidKeep, go to **System Settings → Privacy & Security**.
2. Scroll down to **Security** and choose **Open Anyway** for LidKeep.
3. Confirm **Open**.

If macOS warns of malware or damage, stop. See [Apple’s first-launch guidance](https://support.apple.com/en-us/102445).

## Check your download

Save the file in **Downloads**. Paste the matching line into **Terminal**. Continue only if the result ends in `OK`. This checks that the file matches the release. It cannot verify the developer’s identity.

**DMG**

```bash
cd ~/Downloads && echo '3c56b25f5243281fd73428682dd2055ee9c7a2e59ab0e0da2b9e60182e346f03  LidKeep-v1.2.0-macOS.dmg' | shasum -a 256 -c -
```

**ZIP**

```bash
cd ~/Downloads && echo 'db157b63ec8ec0ce8a2d5ff5507eb75e69f00d31a0c1bbc23fb70b7003647794  LidKeep-v1.2.0-macOS.zip' | shasum -a 256 -c -
```

If the check fails, stop and download a fresh copy from the [release page](https://github.com/nbatada/lidkeep/releases/tag/v1.2.0).

## Use

1. Click the menu bar status and choose **TURN ON** or **TURN ON FOR 1 HOUR**. For a custom timer, choose **TURN ON FOR…** and select 1 to 24 hours.
2. On first use, approve the local power service. It lets this build change sleep settings and timers without repeated password prompts. Wait for **🟢 AWAKE** before closing the lid.
3. Select **TURN OFF** when finished. Check for **💤 SLEEP** before packing your MacBook. **Never put an awake MacBook in a bag.**

A different build or account, service repair or emergency sleep restoration may require another administrator approval. LidKeep never saves your password.

LidKeep uses a temporary monitor to restore normal sleep at 10% battery or lower during sessions it starts. AWAKE reports the macOS sleep setting. If you see **10% battery cutoff: unverified**, use **TURN OFF** and confirm **💤 SLEEP** before relying on normal sleep.

**Largest memory users** shows which apps and processes use the most memory. Force Quit can discard unsaved work. **Find large files…** lets you review files by size, folder and duplicate status. Review the paths before confirming removal. **Delete permanently…** bypasses Trash and cannot be undone. Deleting a synced file may remove it from other devices.

LidKeep has no telemetry or account. Report security issues privately through **Security → Advisories → Report a vulnerability** on GitHub.

[MIT license](LICENSE)
