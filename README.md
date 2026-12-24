# Install LidKeep

LidKeep keeps your MacBook running with the lid closed. It lives in the menu bar.

**LidKeep v1.0.0 requires an Apple silicon Mac running macOS 13 or later.**
You need administrator approval to change the sleep setting. You do not need Xcode.

**This release is ad-hoc signed. It has no Developer ID signature or Apple notarization.**
The check below confirms that the ZIP matches the release. It cannot verify the developer’s identity.

## Install

1. [Download the LidKeep ZIP](https://github.com/nbatada/lidkeep/releases/download/v1.0.0/LidKeep-v1.0.0-macOS.zip) to **Downloads**. If Safari unzips it automatically, use **Download Linked File As…** on the link to save the ZIP.
2. Open **Terminal** and paste this line to check the ZIP.

   ```bash
   cd ~/Downloads && echo 'a95210a1fd63f9cb1298a2349cd30c61a2b6c38d032b88add6ed529a8c24b906  LidKeep-v1.0.0-macOS.zip' | shasum -a 256 -c -
   ```

   Continue only if you see `LidKeep-v1.0.0-macOS.zip: OK`. If the check fails, stop and download a fresh copy from the [release page](https://github.com/nbatada/lidkeep/releases/tag/v1.0.0).
3. Double-click the verified ZIP in **Downloads**.
4. Drag **LidKeep** to **Applications**.
5. Open **LidKeep** from **Applications**. Look for **💤 SLEEP** or **🟢 AWAKE** in the menu bar.

If macOS says it can’t verify the developer, proceed only if you trust the verified download. Go to **System Settings → Privacy & Security → Open Anyway**, then confirm **Open**. If macOS warns of malware or damage, stop. See [Apple’s first-launch guidance](https://support.apple.com/en-us/102445).

## Use

Click the menu bar status and select **KEEP AWAKE**. Approve the macOS administrator prompt for the power helper. Wait for **🟢 AWAKE** before closing the lid.

Select **KEEP AWAKE** again to restore normal sleep. Check for **💤 SLEEP** before putting your MacBook in a bag. **Never pack an awake MacBook.**

LidKeep restores normal sleep at 10% battery or lower during sessions it starts. It has no telemetry or account. Report security issues privately through **Security → Advisories → Report a vulnerability** on GitHub.

[MIT license](LICENSE)
