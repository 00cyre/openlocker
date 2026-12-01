<p align="center">
  <img src="docs/assets/hero.svg" alt="OpenLocker — private apps, private tabs. Touch ID for your Mac and Chrome." width="100%">
</p>

<p align="center">
  <a href="https://github.com/00cyre/openlocker/releases/download/v0.1.14/OpenLocker-0.1.14-macOS.dmg"><img src="docs/assets/download.svg" alt="Download OpenLocker for macOS — Apple Silicon and Intel" width="310"></a>
</p>

<p align="center">
  <a href="https://github.com/00cyre/openlocker/releases/tag/v0.1.14">Release notes</a> ·
  <a href="#see-it-in-action">Demo</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="docs/INSTALL.md">Installation help</a> ·
  <a href="docs/DEVELOPMENT.md">Build from source</a>
</p>

<p align="center">
  <a href="https://github.com/00cyre/openlocker/actions/workflows/ci.yml"><img src="https://github.com/00cyre/openlocker/actions/workflows/ci.yml/badge.svg" alt="Build and tests"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-526943" alt="MIT license"></a>
  <img src="https://img.shields.io/badge/macOS-13%2B-334b35" alt="macOS 13 or later">
  <img src="https://img.shields.io/badge/Chrome-120%2B-334b35" alt="Chrome 120 or later">
</p>

**OpenLocker puts your Mac apps and Chrome websites behind Touch ID.** Pick what you want to keep private, then use your fingerprint or your Mac's login password to get back in. No account. No cloud. No password to remember.

| On your Mac | In Chrome |
| :--- | :--- |
| Click the menu-bar icon → **Lock an app** → click a window. | Click the toolbar icon → **Lock this site**. |
| Protects the whole app, including its other windows. | Protects the domain and its subdomains. |
| Stays unlocked across app switches and minimizing. Relocks after **5 minutes without using that app**. | Stays unlocked across tabs and windows. Relocks after **5 minutes without using that site**. |
| Touch ID to unlock, stop protecting, or quit OpenLocker. | Touch ID to unlock or remove a protected domain. |

## See it in action

<p align="center">
  <a href="https://github.com/00cyre/openlocker/releases/download/v0.1.6/OpenLocker-demo.mp4"><img src="docs/assets/demo.gif" alt="OpenLocker demo: protect a website or Mac app, unlock with Touch ID, and relock after five minutes of inactivity." width="960"></a>
</p>

<p align="center">
  A 38-second illustrated walkthrough of 0.1.6 with ElevenLabs narration, made with HyperFrames.<br>
  <a href="https://github.com/00cyre/openlocker/releases/download/v0.1.6/OpenLocker-demo.mp4">Watch with sound · 1080p</a> · <a href="docs/demo">Edit the HyperFrames project</a>
</p>

## Get started

**macOS 13+ · Touch ID or your Mac login password · Apple Silicon or Intel**<br>
Chrome 120+ is needed only for website locking.

1. **[Download OpenLocker](https://github.com/00cyre/openlocker/releases/download/v0.1.14/OpenLocker-0.1.14-macOS.dmg)**, open the disk, and launch **Install OpenLocker**.
2. Click **Install OpenLocker**. The Mac app, Chrome extension, and Touch ID helper are installed for your user. No Terminal, Xcode, or admin password.
3. Choose your setup:

   - **Mac apps:** click **Open OpenLocker**. Use its menu-bar icon, choose **Lock an app**, and allow Accessibility when asked. Click a window to protect its app.
   - **Chrome websites:** choose **Install Chrome extension…** in the Mac app (or **Copy folder path & open Chrome** in the installer). Turn on **Developer mode**, click **Load unpacked**, then press **⇧⌘G** and paste the copied path. Pin the extension.

> **About the one-click installer:** the button above downloads a ready-to-run installer. It installs all local components with one button. macOS still asks you to approve Accessibility, and Chrome requires the final **Load unpacked** step until a Chrome Web Store version exists.
>
> **Signing:** `0.1.14` uses a persistent self-signed identity, not Apple notarization. Updates reuse the same identity to retain Accessibility approval. Upgrading from `0.1.0` needs one renewal, guided by the app. macOS may block its first launch. See [installation help](docs/INSTALL.md#macos-blocked-the-installer) for Apple's approval steps; the installer never disables Gatekeeper.

Prefer a ZIP? [Download the Mac installer ZIP](https://github.com/00cyre/openlocker/releases/download/v0.1.14/OpenLocker-0.1.14-macOS.zip). [Checksums](https://github.com/00cyre/openlocker/releases/download/v0.1.14/SHA256SUMS.txt) are included with the release.

## Automatic unlock and updates

Locked Chrome tabs keep their saved page title and Chrome’s stored site icon. Click, type, or scroll inside the lock page to bring up Touch ID; switching tabs or returning to Chrome stays quiet. Browser shortcuts and **Manage protected sites** do not prompt. If an older lock page has no saved title, its domain and path identify it until you unlock it once.

Opening a locked Mac app still brings up Touch ID automatically. Cancel to keep it locked; use the visible button to retry.

Each protected app and website has its own **five-minute inactivity timer**. Returning within five minutes or interacting with it restarts only its timer. Using another app or website does not keep it unlocked. After five minutes without using that app or site, it relocks even while you continue working elsewhere. Website timers are shared across tabs for the same unlocked domain. Returning after expiry requires Touch ID again. **Lock all now**, locking your Mac, and restarting the relevant component still revoke access immediately.

OpenLocker follows your system light or dark appearance, including the Chrome lock page, popup, settings, Mac dialogs, and installer. No theme switch is needed.

Enable **Automatically install updates** in the Mac menu to keep OpenLocker current. It checks at launch and every six hours, then installs a verified newer release after the Mac has been idle for five minutes. It waits while you're unlocking or setting up an app, and checks again before restarting. Automatic updates run without a Touch ID prompt. This option is off until you enable it; failed attempts retry later.

Both the Mac menu and the extension also offer **Update to…** for an immediate update. If apps are protected, Touch ID confirms a manual Mac update. Source-loaded extensions must first switch to the folder prepared by **Install Chrome extension…**. Mac app updates install the Chrome extension files too. If Chrome is still running an older version, OpenLocker shows a reload reminder and **Open extension settings** opens its Chrome settings in a new tab. Click **Reload** there, keeping the extension installed, and refresh already-open webpages when ready. Reload in every Chrome profile where you use OpenLocker.

Updates preserve your protected websites and app list. The extension keeps a local recovery journal for locked tabs, including duplicate URLs, tab positions, and pinned tabs. Button-driven updates retain those tabs in place; manual Chrome reloads restore lock pages that Chrome closes. The Mac updater remembers which protected apps were running and restarts only OpenLocker.

## Quietly local

- **Your fingerprint and password stay with macOS.** OpenLocker receives only the authentication result. Choose **Use Password…** in the prompt to unlock with your Mac login password instead of Touch ID.
- **Your choices stay on your Mac.** Protected apps and domains are stored locally. No telemetry, accounts, or subscriptions. Update checks fetch public GitHub release information; installation requires your action.
- **No destructive locking.** Mac apps stay in place behind input-blocking blur panels. Chrome locking replaces the open page, so save browser drafts first.
- **You're in control.** Lock everything immediately from either menu. Mac app locking runs while the menu-bar app is open; **Start at login** is optional.

## What this protects

OpenLocker is a **convenience privacy lock**, not an OS security boundary. The Mac app reacts to window/focus events, so a window can briefly appear before its blur panel is positioned. Mission Control, app-switcher previews, notifications, and other macOS surfaces may show app content. Unusual windows, Spaces, and full-screen transitions may not be covered reliably.

Someone who can stop OpenLocker, disable the Chrome extension, edit local files, or use another browser/profile can bypass it. It does not encrypt app data or prevent app launches. Any fingerprint enrolled for your macOS user can authenticate.

Chrome's internal pages, the Web Store, incognito, and other profiles are outside the extension's scope. Locked domains may also block embeds in other tabs. [Full privacy details](PRIVACY.md) · [Security model](SECURITY.md)

## Under the hood

Plain JavaScript for Chrome. Swift and AppKit on the Mac. Apple's `LocalAuthentication` for Touch ID. Zero npm dependencies.

```sh
npm test                  # Chrome policy and worker tests
npm run check             # Manifest, syntax, and asset validation
npm run build:installer   # Universal Mac app + helper + graphical installer
npm run test:mac          # Mac lock policy, relocking, and stale-auth tests
npm run test:installer    # Isolated install/upgrade and artifact checks
npm run test:native       # Native messaging protocol checks
```

[Developer guide](docs/DEVELOPMENT.md) · [Manual acceptance tests](docs/TESTING.md) · [Report an issue](https://github.com/00cyre/openlocker/issues)

Automated checks validate the lock policies, protocol, installation, and builds. Physical fingerprint authentication and real-app minimize/focus behavior still require the manual acceptance tests.

---

<p align="center">Made for a little more privacy on your own Mac.<br><a href="LICENSE">MIT licensed</a> · <a href="https://github.com/00cyre">00cyre</a></p>
