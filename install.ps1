# SkyRix X Corp | Windows
[CmdletBinding()]
param([switch]$Restore)
& {
param([switch]$Restore)
$ErrorActionPreference = 'Stop'
Write-Host '  S K Y R I X   X   C O R P   /   SILVER V2  ' -ForegroundColor White -BackgroundColor Black
Write-Host '  Spotify desktop customization powered by Spicetify' -ForegroundColor Gray
$bundle = @{
    'Themes\SkyRix\color.ini' = @'
[Silver]
text = F5F6F8
subtext = B6BBC3
main = 0C0D10
sidebar = 07080A
player = 101114
card = 191B20
shadow = 000000
selected-row = E0E4EB
button = DCE0E7
button-active = FFFFFF
button-disabled = 666A72
tab-active = 32353C
notification = 343841
notification-error = 883A48
misc = BCC1CB
highlight = 272930
highlight-elevated = 363941
main-elevated = 181A1F
playback-bar = E6E9EF
background-base = 0C0D10
background-highlight = 202227
background-press = 07080A
bright-accent = E6E9EF
essential-base = F5F6F8
essential-subdued = B6BBC3
text-base = F5F6F8
text-subdued = B6BBC3

'@
    'Themes\SkyRix\user.css' = @'
/* SkyRix X Corp | Silver 2 */
:root, body, .encore-dark-theme {
 --background-base:#0a0b0d!important;
 --background-elevated-base:#191b20!important;
 --background-highlight:#24262c!important;
 --essential-bright-accent:#e0e4eb!important;
 --text-bright-accent:#f3f4f7!important;
 --background-bright-accent:#e0e4eb!important;
 --sx-metal:linear-gradient(115deg,#979da7,#fff 36%,#adb4bf 68%,#f4f5f7);
}
.Root__nav-bar,.Root__main-view,.Root__right-sidebar {
 border-radius:16px;
 box-shadow:inset 0 0 0 1px #ffffff14;
 background:#0a0b0d;
}
.Root__nav-bar {container-type:inline-size}
.Root__nav-bar::before {
 content:"SKYRIX X CORP";
 display:block;flex:none;overflow:hidden;white-space:nowrap;
 background:var(--sx-metal);background-clip:text;-webkit-background-clip:text;
 color:transparent;text-align:center;
 font:800 15px/42px "Segoe UI",sans-serif;letter-spacing:.19em;
}
@container (min-width:320px){
 .sx-market .Root__nav-bar::before{content:"SKYRIX X CORP  /  MARKET";font-size:13px}
}
@container (max-width:195px){.Root__nav-bar::before{content:"SX"}}
.sx-market .Root__main-view,.main-home-homeHeader {
 background:radial-gradient(ellipse at 50% -15%,#393d46,transparent 57%),#0b0c0f!important;
}
/* The frame belongs only to the outer card, never its labels. */
:is(.main-card-card,[data-testid="card-container"],.sx-market .marketplace-card,.sx-market article:has(img)){
 background:linear-gradient(160deg,#24272d,#111216 58%,#090a0c)!important;
 border:0!important;border-radius:17px!important;
 box-shadow:inset 0 1px #ffffff30,0 6px 18px #0003;
 transition:transform .18s ease;
}
:is(.marketplace-card,.main-card-card,[data-testid="card-container"]) img{
 border-radius:11px;
}
.Root__now-playing-bar{
 border-radius:22px;
 background:linear-gradient(178deg,#ffffff15,transparent 44%),linear-gradient(110deg,#23252bdd,#0a0b0eee 45%,#191b20ee)!important;

 box-shadow:inset 0 1px #ffffff4d,inset 0 -1px #ffffff12,0 -8px 28px #0004;
}
.Root__now-playing-bar .main-nowPlayingBar-nowPlayingBar{background:transparent!important}
.Root__now-playing-bar img{border-radius:10px;box-shadow:0 4px 14px #0007}
.Root__now-playing-bar button{transition:transform .2s ease,color .2s ease}
[data-testid="control-button-playpause"],[data-testid="play-button"]>span{
 background:var(--sx-metal)!important;color:#090a0c!important;
 box-shadow:0 0 0 4px #ffffff0d,0 4px 14px #0006;
}
.Root__now-playing-bar button[aria-checked="true"]::after{
 background:#fff;box-shadow:0 0 6px #ffffffaa;
}
.main-trackList-trackListRow:hover{background:#ffffff0e!important;border-radius:8px}
@media(hover:hover) and (prefers-reduced-motion:no-preference){
 :is(.main-card-card,[data-testid="card-container"],.sx-market .marketplace-card,.sx-market article:has(img)):hover{
  transform:translateY(-3px);box-shadow:inset 0 1px #ffffff80,0 12px 24px #0007;
 }
 .Root__now-playing-bar button:not(:disabled):hover{transform:translateY(-2px) scale(1.08);color:white}

}

.sx-stage {isolation:isolate;overflow:hidden}
#sx-wallpaper {
 position:absolute!important;inset:0!important;width:100%;height:100%;
 pointer-events:none!important;z-index:50!important;
 background:center center / cover no-repeat;
 mix-blend-mode:screen;opacity:.42;border-radius:inherit;
}
.Root__main-view {position:relative}
.Root__main-view:not(:has(#sx-wallpaper))::after {
 content:"";position:absolute;inset:0;pointer-events:none;z-index:40;
 background:center / cover no-repeat url("data:image/jpeg;base64,SX_POSTER");
 opacity:.38;mix-blend-mode:screen;
}

'@
    'Extensions\skyrix.js' = @'
// SkyRix Silver | Eco
;(function () {
  const frames = ['SX_JPEG_PACK'];
  if (frames.length < 2) return; // CSS poster, no animation timer
  const layer = document.createElement('div');
  layer.id = 'sx-wallpaper';
  layer.setAttribute('aria-hidden','true');
  const motion = matchMedia('(prefers-reduced-motion: reduce)');
  let index = 0, timer, panel;
  function draw() {
    if (!panel?.isConnected || layer.parentNode !== panel) {
      panel = document.querySelector('.Root__main-view') || document.querySelector('main')?.parentElement;
      if (!panel) return;
      panel.classList.add('sx-stage');
      panel.appendChild(layer);
    }
    layer.style.backgroundImage = 'url("data:image/jpeg;base64,' + frames[index] + '")';
    index = (index + 1) % frames.length;
  }
  function sync() {
    clearInterval(timer);
    if (document.hidden || !document.hasFocus() || motion.matches) return;
    draw();
    timer = setInterval(draw, 250);
  }
  document.addEventListener('visibilitychange', sync);
  window.addEventListener('focus', sync);
  window.addEventListener('blur', () => clearInterval(timer));
  motion.addEventListener('change', sync);
  sync();
})();
// SkyRix X Corp | client identity
(function start() {
  const history = window.Spicetify?.Platform?.History;
  if (!history?.listen || !document.body) return setTimeout(start, 600);
  const update = () => {
    document.body.classList.toggle('sx-market', /^\/marketplace(?:\/|$)/.test(history.location.pathname));
  };
  history.listen(update);
  update();
})();
'@
}
$spotify = Join-Path $env:APPDATA 'Spotify'
$prefs = Join-Path $spotify 'prefs'
if (!$Restore) {
    foreach ($file in 'Spotify.exe','prefs') {
        if (!(Test-Path -LiteralPath (Join-Path $spotify $file) -PathType Leaf)) {
            throw "Missing $spotify\$file. Install Spotify from spotify.com, sign in, play a track and quit Spotify. No SkyRix changes made."
        }
    }
    $packed = Test-Path -LiteralPath (Join-Path $spotify 'Apps\xpui.spa') -PathType Leaf
    if (!$packed -and !(Test-Path -LiteralPath (Join-Path $spotify 'Apps\xpui\index.html') -PathType Leaf)) {
        throw 'Spotify UI is missing. Neither xpui.spa nor the extracted xpui folder was found.'
    }
    Write-Host "Standalone Spotify found at $spotify"
}
$cli = Get-Command spicetify.exe -ErrorAction SilentlyContinue
if (!$cli) { $cli = Get-Command "$env:LOCALAPPDATA\spicetify\spicetify.exe" -ErrorAction SilentlyContinue }
if (!$cli -and !$Restore) {
    $url = 'https://raw.githubusercontent.com/spicetify/cli/main/install.ps1'
    Write-Host $url
    if ((Read-Host 'Run the upstream installer with optional Marketplace? [y/N]') -ne 'y') { return }
    # Use Spicetify's interactive installer directly, without a temporary script file.
    $response = Invoke-WebRequest -UseBasicParsing -Uri $url
    if ([string]::IsNullOrWhiteSpace($response.Content)) { throw 'Empty Spicetify installer response.' }
    & ([scriptblock]::Create($response.Content))
    $cli = Get-Command spicetify.exe -ErrorAction SilentlyContinue
    if (!$cli) { $cli = Get-Command "$env:LOCALAPPDATA\spicetify\spicetify.exe" -ErrorAction SilentlyContinue }
}
if (!$cli) { throw 'Spicetify is unavailable. Reopen PowerShell after installing it.' }
function Invoke-SkyRixCli {
    & $cli.Source @args
    if ($LASTEXITCODE) { throw "Spicetify failed running $args" }
}
$config = (Invoke-SkyRixCli -c | Select-Object -Last 1).Trim()
if (!(Test-Path -LiteralPath $config -PathType Leaf)) { throw 'Cannot locate config-xpui.ini.' }
$root = Split-Path $config
$backup = "$config.before-skyrix"
if ($Restore) {
    if (!(Test-Path -LiteralPath $backup)) { throw 'No saved SkyRix configuration.' }
    Copy-Item -LiteralPath $backup -Destination $config -Force
    if (Test-Path -LiteralPath (Join-Path $spotify 'Spotify.exe')) {
        Invoke-SkyRixCli config spotify_path $spotify prefs_path $prefs
    }
    Invoke-SkyRixCli apply
    Write-Host 'Previous configuration reapplied.'
    return
}
$hasBackup = Test-Path -LiteralPath (Join-Path $root 'Backup\xpui.spa') -PathType Leaf
if (!$packed -and !$hasBackup) { throw 'Extracted UI found without its Spicetify backup. Restore the original Spotify files before continuing.' }
$assets = $bundle.Keys
if ((Read-Host 'Apply SkyRix X Corp Silver and restart Spotify? [y/N]') -ne 'y') { return }
if (!(Test-Path -LiteralPath $backup)) { Copy-Item -LiteralPath $config -Destination $backup }
$oldPaths = Get-Content -LiteralPath $config | Where-Object { $_ -match '^\s*spotify_path\s*=' }
$migrate = (($oldPaths -replace '^\s*spotify_path\s*=\s*','') -join '').Trim().TrimEnd('\') -ne $spotify
Invoke-SkyRixCli config spotify_path $spotify prefs_path $prefs
try {
    Write-Progress -Activity 'SkyRix X Corp' -Status 'Installing Silver' -PercentComplete 30
    foreach ($item in $assets) {
        $dest = Join-Path $root $item
        New-Item -ItemType Directory -Path (Split-Path $dest) -Force | Out-Null
        [IO.File]::WriteAllText($dest, $bundle[$item])
    }
    $assetDir = Join-Path $root 'Themes\SkyRix\assets'
    $film = Join-Path $assetDir 'skyrix-evelyn.mp4'
    $expected = 'B98B01A1AE35C7D8B64B25954035018870430D4132572E55508640110EE76811'
    $videoUrl = 'https://raw.githubusercontent.com/devnandom24-stack/SkyRix-Spotify/509c0dc77e81faf10bac6439127d92c0b8b6a409/evelyn.3840x2160.mp4'
    if (!(Test-Path -LiteralPath $film -PathType Leaf) -or (Get-FileHash -LiteralPath $film -Algorithm SHA256).Hash -ne $expected) {
        New-Item -ItemType Directory -Force -Path $assetDir | Out-Null
        $tempVideo = Join-Path $assetDir ([guid]::NewGuid().ToString() + '.part')
        try {
            Write-Host 'Downloading Evelyn wallpaper from GitHub (17.5 MB)...'
            Invoke-WebRequest -UseBasicParsing -Uri $videoUrl -OutFile $tempVideo -ErrorAction Stop
            if ((Get-FileHash -LiteralPath $tempVideo -Algorithm SHA256).Hash -ne $expected) {
                throw 'Wallpaper verification failed. Please retry.'
            }
            if (Test-Path -LiteralPath $film) {
                $saved = Join-Path $root ('previous-wallpaper-' + [guid]::NewGuid() + '.mp4')
                Copy-Item -LiteralPath $film -Destination $saved
                Write-Host "Previous wallpaper saved at $saved"
            }
            Move-Item -LiteralPath $tempVideo -Destination $film -Force
        } finally {
            Remove-Item -LiteralPath $tempVideo -Force -ErrorAction SilentlyContinue
        }
    }
    Write-Host 'Evelyn wallpaper verified.'
    $pack = Join-Path $root 'skyrix-evelyn-frames.txt'
    $digest = '130CB78EAD22FCCCB11D59A317FBB3C9688637A38D5D27DE9B97BCF799A980A9'
    if (!(Test-Path -LiteralPath $pack) -or (Get-FileHash -LiteralPath $pack -Algorithm SHA256).Hash -ne $digest) {
        $tmpPack = "$pack.$([guid]::NewGuid()).part"
        try {
            Invoke-WebRequest -UseBasicParsing -Uri 'https://raw.githubusercontent.com/devnandom24-stack/SkyRix-Spotify/b541ebca1158d98492ceadef225fea0eba584f65/assets/evelyn-frames.txt' -OutFile $tmpPack -ErrorAction Stop
            if ((Get-FileHash -LiteralPath $tmpPack -Algorithm SHA256).Hash -ne $digest) { throw 'Invalid wallpaper frame pack. Retry the installer.' }
            Move-Item -LiteralPath $tmpPack -Destination $pack -Force
        } finally { Remove-Item -LiteralPath $tmpPack -ErrorAction SilentlyContinue }
    }
    $staticMode = (Read-Host 'Use a still wallpaper for minimum usage? [y/N, Enter for Eco animation]') -eq 'y'
    $pictures = [IO.File]::ReadAllLines($pack)
    if ($pictures.Count -ne 140) { throw 'Incomplete wallpaper.' }
    $selected = if ($staticMode) { '' } else { $pictures[(0..46 | ForEach-Object { $_ * 3 })] -join "','" }
    $ext = 'Extensions\skyrix.js'
    $style = 'Themes\SkyRix\user.css'
    [IO.File]::WriteAllText((Join-Path $root $ext),$bundle[$ext].Replace('SX_JPEG_PACK',$selected))
    [IO.File]::WriteAllText((Join-Path $root $style),$bundle[$style].Replace('SX_POSTER',$pictures[0]))
    if ($staticMode) { Write-Host 'Evelyn Still: no wallpaper timer' }
    else { Write-Host 'Evelyn Eco: 47 frames, 4 fps, paused in background' }
    Invoke-SkyRixCli config overwrite_assets 1
    Invoke-SkyRixCli config current_theme SkyRix color_scheme Silver inject_css 1 replace_colors 1
    Invoke-SkyRixCli config extensions skyrix.js
    Write-Progress -Activity 'SkyRix X Corp' -Status 'Applying theme' -PercentComplete 75
    if ($packed -and ($migrate -or !$hasBackup)) {
        Invoke-SkyRixCli backup apply
    } else {
        Invoke-SkyRixCli apply
    }
    Write-Host 'Use your normal Spotify shortcut. No extra shortcut needed.'
    Write-Host '  SkyRix X Corp | Silver applied  ' -ForegroundColor White -BackgroundColor Black
} finally { Write-Progress -Activity 'SkyRix X Corp' -Completed }

} -Restore:$Restore
