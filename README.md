# LidKeep for Mac

Keep your MacBook running with the lid closed. LidKeep lives in the menu bar.

**[Download LidKeep v1.2.1 for Mac (.dmg)](https://github.com/nbatada/lidkeep/releases/download/v1.2.1/LidKeep-v1.2.1-macOS.dmg)** · [ZIP instead](https://github.com/nbatada/lidkeep/releases/download/v1.2.1/LidKeep-v1.2.1-macOS.zip)

Requires an Apple silicon Mac with macOS 13 or later. The first power change requires administrator approval for this account and app build.

**This app is ad-hoc signed. It has no Developer ID signature or Apple notarization.** macOS may block the first launch.

## Install or update from Terminal

Keep the lid open during the update. Copy this line into Terminal and press Return. You can [read the installer](https://github.com/nbatada/lidkeep/blob/7b6cc85129babab6ac03faf7cf0e0b8a2b7407a3/install.sh) first.

```bash
curl -qfsSL --proto '=https' https://raw.githubusercontent.com/nbatada/lidkeep/7b6cc85129babab6ac03faf7cf0e0b8a2b7407a3/install.sh | /bin/bash
```

The installer verifies the ZIP and app signature before asking an older LidKeep to quit. Quitting ends its awake session and stops its scans. The installer checks that normal sleep is enabled, replaces the old copy in its Applications folder and opens v1.2.1. A new installation goes in `~/Applications`. Look for **LidKeep v26dec_8** at the bottom of the menu.

If LidKeep cannot quit safely, the installer leaves it in place. If two installed copies exist, choose which one to keep before retrying. Running the command again keeps the same or a newer version.

## First launch

When you first change the sleep setting, macOS asks for administrator approval for this build. Normal ON, OFF and timer changes then work without repeated prompts.

macOS may separately ask about notifications or Downloads. You can deny folder access and still use KEEP AWAKE. The large-file scanner checks names, sizes and dates in Downloads, git, data and projects under your home folder. Choose **Stop scanning** to leave it off across restarts. **Find duplicates** reads file contents only when you request a comparison.

## Install with Finder

[Check your download](#check-your-download) before opening it.

1. Double-click **LidKeep-v1.2.1-macOS.dmg** in Downloads.
2. Drag **LidKeep** onto the **Applications** shortcut in the window.
3. Open **LidKeep** from **Applications**. Look for **💤 SLEEP** or **🟢 AWAKE** in the menu bar.

**Using the ZIP?** Double-click the ZIP, then drag **LidKeep** to **Applications**. Open it as in step 3.

### Updating manually in Finder

If the menu bar shows AWAKE, select **TURN OFF** (or **KEEP AWAKE** in v1.0.0). Confirm **💤 SLEEP**, then quit LidKeep. Use the DMG to replace the old copy in its existing Applications folder. If you installed from Terminal, use **Finder → Go → Go to Folder** and enter `~/Applications`. Check that the menu shows `v26dec_8`.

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
cd ~/Downloads && echo 'c89e5a8f06e61aa69962ba4f7342b8226967e51fcaea4846532683dcbf27af68  LidKeep-v1.2.1-macOS.dmg' | shasum -a 256 -c -
```

**ZIP**

```bash
cd ~/Downloads && echo '5e4016c2c4b8965388d5666b6c6e86c085e93ea5a683b441d31f8709479273de  LidKeep-v1.2.1-macOS.zip' | shasum -a 256 -c -
```

If the check fails, stop and download a fresh copy from the [release page](https://github.com/nbatada/lidkeep/releases/tag/v1.2.1).

## Use

1. Click the menu bar status and choose **TURN ON** or **Turn on for 1 hour**. For a custom timer, choose **Choose duration…** and select 1 to 24 hours.
2. Wait for **🟢 AWAKE** before closing the lid.
3. Select **TURN OFF** when finished. Check for **💤 SLEEP** before packing your MacBook. **Never put an awake MacBook in a bag.**

A different build or account, service repair or emergency sleep restoration may require another administrator approval. LidKeep never saves your password.

LidKeep uses a temporary monitor to restore normal sleep at 10% battery or lower during sessions it starts. AWAKE reports the macOS sleep setting. If you see **10% battery cutoff: unverified**, use **TURN OFF** and confirm **💤 SLEEP** before relying on normal sleep.

**Review memory use…** shows which apps and processes use the most memory. Force Quit can discard unsaved work. **Review large files…** lets you review files by size, folder and duplicate status. Review the paths before confirming removal. **Delete permanently…** bypasses Trash and cannot be undone. Deleting a synced file may remove it from other devices.

LidKeep has no telemetry or account. Report security issues privately through **Security → Advisories → Report a vulnerability** on GitHub.

[MIT license](LICENSE)
