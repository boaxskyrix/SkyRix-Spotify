# SkyRix X Corp · Silver V2

A black and silver desktop theme for Spotify on Windows, powered by [Spicetify](https://github.com/spicetify/cli). Includes a sidebar wordmark, metallic playback controls, album cards and a glass player dock and a Marketplace indicator in the wide sidebar. The extension manages your local wallpaper and Marketplace indicator.

## Windows standalone edition

Install [Spotify for Windows](https://www.spotify.com/download/windows/) from the website. Sign in, play a track and quit Spotify first. Setup checks Roaming, Local and the default Scoop Spotify folder and changes Spicetify's Spotify and preferences paths after confirmation. Store-only installations are unsupported.

Open Spotify normally. No extra shortcut is created. Older shortcuts are left alone. If an update resets the theme, try `spicetify auto`. Restore keeps standalone paths when the standalone executable exists.

Use Windows PowerShell 5.1 or PowerShell 7 on Windows. For custom locations set `$env:SKYRIX_SPOTIFY_DIR` to the folder containing Spotify.exe and Apps, and optionally `$env:SKYRIX_PREFS` to the full prefs filename before running setup. If the toolbar changes, use **Ctrl+Alt+B** in Spotify to open background settings.

## Local backgrounds

Silver starts without a wallpaper. Click the picture icon in the top bar near Marketplace, then **Choose file**. Select JPG, JPEG, PNG, WebP, GIF, AVIF, BMP, MP4 or WebM. Codec support depends on Spotify. Videos loop muted and pause when the app loses focus. The selected file is stored locally in Spotify’s IndexedDB when available. **Remove background** clears the selection. Clearing app data also resets it.

### Adjustments

Use the sliders to preview brightness, blur, opacity, contrast, saturation and video speed. Choose Fill window or Show all. Settings persist locally across backgrounds. Reset adjustments keeps your selected file. Leave blur at zero to minimize extra graphics work.

## Performance

Saved media loads after startup. Video backgrounds pause during scrolling, when hidden, out of focus, fullscreen or at zero opacity. Use **Disable background to save resources** in the picture menu to unload media without deleting your selection. Re-enable it there or choose another file. Blur and animated backgrounds can increase graphics usage.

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
