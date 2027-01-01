# SkyRix X Corp | Windows
[CmdletBinding()]
param([switch]$Restore)
& {
param([switch]$Restore)
$ErrorActionPreference = 'Stop'
Write-Host '  S K Y R I X   X   C O R P   /   SILVER  ' -ForegroundColor White -BackgroundColor Black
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
/* SkyRix X Corp | Silver */
:root, body, .encore-dark-theme {
  --background-base:#0c0d10!important;
  --background-elevated-base:#191b20!important;
  --background-highlight:#24262c!important;
  --essential-bright-accent:#e0e4eb!important;
  --text-bright-accent:#f3f4f7!important;
  --background-bright-accent:#e0e4eb!important;
  --sx-metal:linear-gradient(110deg,#949aa5,#fff 38%,#b8bdc6 63%,#f4f5f7);
}
.Root__nav-bar, .Root__main-view, .Root__right-sidebar {
  border:1px solid #ffffff14;
  border-radius:14px;
  background:#0c0d10;
}
.Root__nav-bar::before, .Root__now-playing-bar::before,
.sx-market .Root__main-view::before {
  display:block;
  content:"SKYRIX  X  CORP";
  font:800 11px/30px "Segoe UI",sans-serif;
  letter-spacing:.24em;
  text-align:center;
  background:var(--sx-metal);
  background-clip:text;
  -webkit-background-clip:text;
  color:transparent;
  pointer-events:none;
  white-space:nowrap;
}
.Root__nav-bar::before {flex:none;overflow:hidden;container-type:inline-size}
.Root__nav-bar {container-type:inline-size}
@container (max-width:155px){.Root__nav-bar::before{content:"SX"}}
.sx-market .Root__main-view :is(article,[class*="marketplace-card"]) {
  border:1px solid #ffffff25;border-radius:14px;background:#17191d;
}
.Root__now-playing-bar {
  position:relative;
  background:linear-gradient(110deg,#17191e,#08090b 60%,#15171b);
  border-top:1px solid #ffffff26;
}
.Root__now-playing-bar::before {
  position:absolute; inset:0 0 auto; height:2px;
  background:var(--sx-metal);content:"";
}
.main-home-homeHeader, .main-actionBarBackground-background {
  background:linear-gradient(155deg,#393c43,#0c0d10 85%)!important;
}
.main-card-card, [data-testid="card-container"], .marketplace-card {
  background:linear-gradient(145deg,#1e2025,#101114)!important;
  border:1px solid #ffffff12;
  border-radius:14px!important;
  transition:transform .18s ease,border-color .18s ease;
}
:is(.main-card-card,[data-testid="card-container"],.marketplace-card):hover {
  transform:translateY(-3px);border-color:#ffffff56;
}
[data-testid="control-button-playpause"], [data-testid="play-button"] > span {
  background:var(--sx-metal)!important;color:#090a0c!important;
}
.main-trackList-trackListRow:hover {background:#ffffff0e!important;border-radius:8px}
.sx-market .Root__main-view {
  background:radial-gradient(ellipse at top right,#30333a,transparent 55%),#0c0d10;
}
.sx-market .Root__main-view::before {
  content:"SKYRIX X CORP   /   MARKETPLACE";
  text-align:left;line-height:36px;margin-left:20px;flex:none;
}
@media(max-width:850px){.Root__nav-bar::before{content:"SX"}}
@media(prefers-reduced-motion:reduce){
  :is(.marketplace-card,.main-card-card,[data-testid="card-container"]):hover{transform:none;transition:none}
}

'@
    'Extensions\skyrix.js' = @'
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
$cli = Get-Command spicetify.exe -ErrorAction SilentlyContinue
if (!$cli -and !$Restore) {
    $url = 'https://raw.githubusercontent.com/spicetify/cli/main/install.ps1'
    Write-Host $url
    if ((Read-Host 'Run the upstream installer with optional Marketplace? [y/N]') -ne 'y') { return }
    $tmp = Join-Path $env:TEMP ("sx-" + [guid]::NewGuid() + ".ps1")
    try {
        Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $tmp
        & powershell.exe -NoProfile -File $tmp
        if ($LASTEXITCODE) { throw 'Upstream installer stopped.' }
    } finally { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }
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
    Invoke-SkyRixCli apply
    Write-Host 'Previous configuration reapplied.'
    return
}
$assets = $bundle.Keys
if ((Read-Host 'Apply SkyRix X Corp Silver and restart Spotify? [y/N]') -ne 'y') { return }
if (!(Test-Path -LiteralPath $backup)) { Copy-Item -LiteralPath $config -Destination $backup }
try {
    Write-Progress -Activity 'SkyRix X Corp' -Status 'Installing Silver' -PercentComplete 30
    foreach ($item in $assets) {
        $dest = Join-Path $root $item
        New-Item -ItemType Directory -Path (Split-Path $dest) -Force | Out-Null
        [IO.File]::WriteAllText($dest, $bundle[$item])
    }
    Invoke-SkyRixCli config current_theme SkyRix color_scheme Silver inject_css 1 replace_colors 1
    Invoke-SkyRixCli config extensions skyrix.js
    Write-Progress -Activity 'SkyRix X Corp' -Status 'Applying theme' -PercentComplete 75
    Invoke-SkyRixCli backup apply
    Write-Host '  SkyRix X Corp | Silver applied  ' -ForegroundColor White -BackgroundColor Black
} finally { Write-Progress -Activity 'SkyRix X Corp' -Completed }

} -Restore:$Restore
