# SkyRix X Corp · Silver V2

A black and silver desktop theme for Spotify on Windows, powered by [Spicetify](https://github.com/spicetify/cli). Includes a sidebar wordmark, metallic playback controls, album cards and a glass player dock and a Marketplace indicator in the wide sidebar. The extension only tracks which view is open.

## Windows standalone edition

Install [Spotify for Windows](https://www.spotify.com/download/windows/) from the website. Sign in, play a track and quit Spotify first. Setup checks the default standalone folder (`%APPDATA%\Spotify`) and changes Spicetify's Spotify and preferences paths after confirmation. Store-only installations are unsupported.

Open Spotify normally. No extra shortcut is created. Older shortcuts are left alone. If an update resets the theme, try `spicetify auto`. Restore keeps standalone paths when the standalone executable exists.

## Full-window Evelyn background

One continuous wallpaper covers the library, main view, right sidebar, search and player in both modes. It scales to fill the window, cropping edges as needed. Fullscreen video hides the wallpaper.

Setup automatically downloads [Evelyn](evelyn.3840x2160.mp4) from GitHub (17.5 MB), verifies its SHA-256 checksum and reuses the verified copy on later installs. A different existing video is backed up in the Spicetify config folder. Choose **Enter** for Eco (47 frames, 4 fps, pauses when unfocused, hidden or reduced motion is enabled) or **Y** for Still (one CSS image, no animation timer). Neither mode starts a helper process. No local converter is required. Run the installer to populate the extension and poster templates.

## Quick installation

Review [install.ps1](install.ps1) first. This command runs the current main branch directly in regular Windows PowerShell. The theme and extension are embedded in the installer.

```powershell
iwr -useb https://raw.githubusercontent.com/devnandom24-stack/SkyRix-Spotify/main/install.ps1 | iex
```

## Install from ZIP

1. Install Spotify desktop, sign in and play a track first.
2. Download this repository using **Code → Download ZIP**. Extract all files. Open a regular PowerShell window in the folder containing install.ps1.
3. Review the script and run `.\install.ps1`. If Spicetify is missing, the launcher offers to download and run its [current upstream installer](https://github.com/spicetify/cli/blob/main/install.ps1). Choose Marketplace there if desired. Existing Spicetify installs keep their current apps.
4. Confirm the theme change. Spotify may restart. Keep SkyRix selected to retain its styling.

## Switch back

Run `.\install.ps1 -Restore` from the same folder. This replaces your Spicetify configuration with the snapshot taken before the first theme application, including any settings changed since then. Save later changes separately first. Theme files and Spicetify remain installed.

## Credits

Independent customization by SkyRix X Corp. Spotify, Spicetify and Marketplace retain their original ownership and attribution. This project does not replace native app icons, account screens or third-party credits. Appearance depends on your desktop client and Marketplace versions.
