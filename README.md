# LidKeep for Mac

Keep your MacBook running with the lid closed. LidKeep lives in the menu bar.

**[Download LidKeep v1.0.0 for Mac (.dmg)](https://github.com/nbatada/lidkeep/releases/download/v1.0.0/LidKeep-v1.0.0-macOS.dmg)** · [ZIP instead](https://github.com/nbatada/lidkeep/releases/download/v1.0.0/LidKeep-v1.0.0-macOS.zip)

Requires an Apple silicon Mac with macOS 13 or later. Changing the sleep setting requires administrator approval.

**This app is ad-hoc signed. It has no Developer ID signature or Apple notarization.** macOS may block the first launch. [Check your download](#check-your-download) before opening it.

## Install

1. Double-click **LidKeep-v1.0.0-macOS.dmg** in Downloads.
2. Drag **LidKeep** onto the **Applications** shortcut in the window.
3. Open **LidKeep** from **Applications**. Look for **💤 SLEEP** or **🟢 AWAKE** in the menu bar.

**Using the ZIP?** Double-click the ZIP, then drag **LidKeep** to **Applications**. Open it as in step 3.

You can also launch the installed app from Terminal with one command.

```bash
open /Applications/LidKeep.app
```

## If macOS blocks the first launch

If macOS says it can’t verify the developer, proceed only if the download passed the check below and you trust the source.

1. After trying to open LidKeep, go to **System Settings → Privacy & Security**.
2. Scroll down to **Security** and choose **Open Anyway** for LidKeep.
3. Confirm **Open**.

If macOS warns of malware or damage, stop. See [Apple’s first-launch guidance](https://support.apple.com/en-us/102445).

## Check your download

Save the file in **Downloads**. Paste the matching line into **Terminal**. Continue only if the result ends in `OK`. This checks that the file matches the release. It cannot verify the developer’s identity.

**DMG**

```bash
cd ~/Downloads && echo '0cfe535181cad9c21e574e0314453173681ae3fd79322cc043f954f9315cda57  LidKeep-v1.0.0-macOS.dmg' | shasum -a 256 -c -
```

**ZIP**

```bash
cd ~/Downloads && echo 'a95210a1fd63f9cb1298a2349cd30c61a2b6c38d032b88add6ed529a8c24b906  LidKeep-v1.0.0-macOS.zip' | shasum -a 256 -c -
```

If the check fails, stop and download a fresh copy from the [release page](https://github.com/nbatada/lidkeep/releases/tag/v1.0.0).

## Use

Click the menu bar status and select **KEEP AWAKE**. Approve the macOS administrator prompt for the power helper. Wait for **🟢 AWAKE** before closing the lid.

Select **KEEP AWAKE** again to restore normal sleep. Check for **💤 SLEEP** before putting your MacBook in a bag. **Never pack an awake MacBook.**

LidKeep restores normal sleep at 10% battery or lower during sessions it starts. It has no telemetry or account. Report security issues privately through **Security → Advisories → Report a vulnerability** on GitHub.

[MIT license](LICENSE)
