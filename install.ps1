# SkyRix X Corp | Windows
[CmdletBinding()]
param([switch]$Restore)
& {
param([switch]$Restore)
$ErrorActionPreference = 'Stop'
Write-Host '  S K Y R I X   X   C O R P   /   SILVER / LOCAL BACKGROUNDS  ' -ForegroundColor White -BackgroundColor Black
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
:is(.main-card-card,[data-testid="card-container"],.sx-market .marketplace-card){
 background:#151619!important;
 border:0!important;border-radius:17px!important;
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

[data-testid="control-button-playpause"],[data-testid="play-button"]>span{
 background:var(--sx-metal)!important;color:#090a0c!important;
 box-shadow:0 0 0 4px #ffffff0d,0 4px 14px #0006;
}
.Root__now-playing-bar button[aria-checked="true"]::after{
 background:#fff;box-shadow:0 0 6px #ffffffaa;
}
.main-trackList-trackListRow:hover{background:#ffffff0e!important;border-radius:8px}

#sx-media {
 position:fixed!important;inset:0;width:100%;height:100%;object-fit:cover;
 pointer-events:none!important;z-index:1000;opacity:.38;mix-blend-mode:screen;
}
:fullscreen #sx-media {display:none}
#sx-settings {
 margin:auto;width:min(390px,90vw);padding:26px;color:#f8f8fa;background:#131417;
 border:1px solid #ffffff30;border-radius:20px;box-shadow:0 16px 70px #0009;
}
#sx-settings::backdrop {background:#0002}
#sx-settings small {letter-spacing:.24em;color:#bbbfc7}
#sx-settings h2 {font-size:26px;margin:9px 0}
#sx-settings p {color:#bfc3cd;font-size:14px;margin:12px 0;overflow-wrap:anywhere}
#sx-settings button {border:0;border-radius:32px;padding:10px 14px;background:#303137;color:white;cursor:pointer}
#sx-settings form {float:right}
#sx-settings #sx-choose {background:#eee;color:#101114}
#sx-settings button:hover {filter:brightness(1.2)}

#sx-settings {max-height:90vh;overflow-y:auto;box-sizing:border-box}
#sx-settings [role=status] {max-height:3em;overflow:auto}
#sx-controls {border-top:1px solid #ffffff20;padding-top:10px}
#sx-controls label {display:grid;grid-template-columns:85px minmax(0,1fr) 52px;gap:9px;align-items:center;font-size:13px;min-height:34px}
#sx-controls input {width:100%;margin:0;accent-color:#dfe5ec;cursor:pointer}
#sx-controls input:disabled {opacity:.35;cursor:default}
#sx-controls output {text-align:right;font-variant-numeric:tabular-nums;color:#d3d6dc}
#sx-controls select {grid-column:2/4;background:#222327;color:white;border:1px solid #ffffff30;border-radius:8px;padding:6px}
#sx-controls button {margin-top:12px}
@media(min-width:900px){#sx-settings{margin-right:3vw}}

#sx-settings #sx-power{margin-bottom:12px;font-size:13px}
#sx-controls[hidden]{display:none!important}

#sx-fallback{position:fixed;right:16px;bottom:108px;z-index:1100;border:1px solid #737782;border-radius:50%;width:40px;height:40px;background:#151619;color:white;cursor:pointer}
#sx-settings[open]{display:block;position:fixed;inset:0;z-index:1200;max-width:calc(100vw - 24px)}
@media(max-width:460px),(max-height:560px){
 #sx-settings{padding:14px;max-height:85vh;margin:auto}
 #sx-controls label{grid-template-columns:76px minmax(0,1fr) 46px;gap:4px}
 #sx-settings button{padding:8px 10px;margin-bottom:3px}
}

'@
    'Extensions\skyrix.js' = @'
// SkyRix | local wallpaper
;(function start(){
  if (!document.body) return setTimeout(start,500);
  if (document.getElementById('sx-settings')) return;
  const dialog=document.createElement('dialog');
  dialog.id='sx-settings';
  dialog.setAttribute('aria-label','SkyRix background');
  dialog.innerHTML='<form method="dialog"><button aria-label="Close">×</button></form><small>SKYRIX X CORP</small><h2>Background</h2><p>Choose a local image or muted video. Your file stays on this device.</p><input hidden type="file" accept=".jpg,.jpeg,.png,.webp,.gif,.avif,.bmp,.mp4,.webm"><button id="sx-choose">Choose file</button> <button id="sx-remove">Remove background</button><p role="status">Plain Silver</p>';
  document.body.append(dialog);
  const input=dialog.querySelector('input'), status=dialog.querySelector('[role=status]');
  let current, serial=0;
  const key='skyrix.wallpaper.controls.v1';
  const specs=[
    ['Brightness',0,180,100,'%'],['Blur',0,16,0,'px'],
    ['Opacity',0,100,38,'%'],['Contrast',50,180,100,'%'],
    ['Saturation',0,200,100,'%'],['Speed',25,200,100,'%']
  ];
  const controls=document.createElement('section');
  controls.id='sx-controls';
  controls.innerHTML=specs.map(([name,min,max])=>
    '<label>'+name+'<input type="range" name="'+name+'" min="'+min+'" max="'+max+'"><output></output></label>'
  ).join('')+'<label>Fit<select name="fit"><option value="cover">Fill window</option><option value="contain">Show all</option></select></label><button type="button">Reset adjustments</button>';
  dialog.append(controls);
  const toggle=document.createElement('button');
  toggle.id='sx-power';
  dialog.insertBefore(toggle,controls);
  let disabled=false, scrolling=false, resume;
  try { disabled=localStorage.getItem('skyrix.wallpaper.off')==='1' } catch {}
  function label(){
    toggle.textContent=disabled?'Enable saved background':'Disable background to save resources';
    controls.hidden=disabled;
    if(disabled) status.textContent='Background off. Your selection is kept.';
  }
  label();
  function persistPower(){
    try {localStorage.setItem('skyrix.wallpaper.off',disabled?'1':'0')} catch {}
    label();
  }
  toggle.onclick=()=>{
    disabled=!disabled;
    ++serial;
    if(disabled){release(current);current=null}
    else {status.textContent='Plain Silver';restore()}
    persistPower();
  };
  const sliders=Array.from(controls.querySelectorAll('input'));
  const fit=controls.querySelector('select');
  function render(){
    const values=sliders.map((el,i)=>{
      el.nextElementSibling.textContent=el.value+specs[i][4];
      return Number(el.value);
    });
    const [light,blur,alpha,contrast,saturation,speed]=values;
    sliders[5].disabled=current?.tagName!=='VIDEO';
    if (!current) return;
    current.style.opacity=alpha/100;
    current.style.objectFit=fit.value;
    current.style.filter=[
      light!==100 && 'brightness('+light+'%)',
      blur && 'blur('+blur+'px)',
      contrast!==100 && 'contrast('+contrast+'%)',
      saturation!==100 && 'saturate('+saturation+'%)'
    ].filter(Boolean).join(' ') || 'none';
    if (!sliders[5].disabled) current.playbackRate=speed/100;
  }
  function fill(settings){
    sliders.forEach((el,i)=>{
      const value=settings?.[el.name];
      el.value=Number.isFinite(value)?value:specs[i][3];
    });
    fit.value=settings?.fit==='contain'?'contain':'cover';
    render();
  }
  function saveControls(){
    const settings={fit:fit.value};
    sliders.forEach(el=>settings[el.name]=Number(el.value));
    try { localStorage.setItem(key,JSON.stringify(settings)) }
    catch { status.textContent='Adjustments are available for this session only.' }
  }
  let scheduled;
  controls.oninput=()=>{
    if(!scheduled) scheduled=requestAnimationFrame(()=>{scheduled=0;render();sync()});
  };
  controls.onchange=()=>{render();sync();saveControls()};
  controls.querySelector('button').onclick=()=>{fill({});sync();saveControls()};
  let saved;
  try {saved=JSON.parse(localStorage.getItem(key))} catch {}
  fill(saved);
  let database;
  function openDB(){if(database) return database; return database = new Promise((resolve,reject)=>{
    const req=indexedDB.open('SkyRixWallpaper',1);
    req.onupgradeneeded=()=>req.result.createObjectStore('media');
    req.onsuccess=()=>resolve(req.result);
    req.onerror=()=>reject(req.error);
  });
  }
  async function storage(action,value){
    const db=await openDB();
    return new Promise((resolve,reject)=>{
      const tx=db.transaction('media',action==='get'?'readonly':'readwrite');
      const store=tx.objectStore('media');
      const req=action==='put'?store.put(value,'selection'):store[action]('selection');
      tx.oncomplete=()=>resolve(req.result);
      tx.onabort=()=>reject(tx.error);
    });
  }
  function release(item){
    if (!item) return;
    item.pause?.();
    item.remove();
    URL.revokeObjectURL(item.src);
    item.removeAttribute('src');
    item.load?.();
  }
  function onScroll(){
    if(!current?.play || (current.paused && !scrolling)) return;
    if(!scrolling){scrolling=true;current.pause()}
    clearTimeout(resume);
    resume=setTimeout(()=>{scrolling=false;sync()},300);
  }
  document.addEventListener('scroll',onScroll,{capture:true,passive:true});
  document.addEventListener('fullscreenchange',sync);
  function sync(){
    if (!current?.play) return;
    if (scrolling || document.fullscreenElement || current.style.opacity==='0' || document.hidden || !document.hasFocus()) current.pause();
    else if(current.paused) current.play().catch(error=>{if(error.name==='AbortError') return;status.textContent='Playback paused. Choose a supported video or image.'});
  }
  window.addEventListener('focus',sync);
  window.addEventListener('blur',()=>current?.pause?.());
  document.addEventListener('visibilitychange',sync);
  async function apply(file,save){
    const id=++serial;
    const video=/\.(mp4|webm)$/i.test(file.name);
    if (!video && !/\.(jpe?g|png|webp|gif|avif|bmp)$/i.test(file.name)){
      status.textContent='Choose an image, MP4 or WebM.';return;
    }
    const media=document.createElement(video?'video':'img');
    media.id='sx-media';
    media.setAttribute('aria-hidden','true');
    if (video) {
      media.defaultMuted=media.muted=media.loop=media.playsInline=true;
      media.disablePictureInPicture=true;
      media.preload='auto';
    }
    status.textContent='Loading…';
    try {
      await new Promise((resolve,reject)=>{
        media[video?'onloadeddata':'onload']=resolve;
        media.onerror=reject;
        media.src=URL.createObjectURL(file);
      });
    } catch {
      release(media);
      if (id===serial) status.textContent='Spotify cannot open this file. Try WebM or a JPG/PNG image.';
      return;
    }
    if (id!==serial) {release(media);return}
    release(current);
    current=media;
    if(disabled){disabled=false;persistPower()}
    render();
    document.body.append(media);
    status.textContent=file.name;
    sync();
    if (save) try {await storage('put',file)} catch {
      if(id===serial) status.textContent='Applied for this session only. Local storage unavailable or full.';
    }
  }
  dialog.querySelector('#sx-choose').onclick=()=>input.click();
  input.onchange=()=>{const file=input.files[0];input.value='';if(file) apply(file,true)};
  dialog.querySelector('#sx-remove').onclick=async()=>{
    ++serial;release(current);current=null;disabled=false;persistPower();render();status.textContent='Plain Silver';
    try {await storage('delete')} catch {status.textContent='Cleared for this session only.'}
  };
  const icon='<svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"><rect x="3" y="4" width="18" height="16" rx="3"/><circle cx="8.5" cy="9" r="1.5"/><path d="m4 17 5-4 3 2 4-5 5 6"/></svg>';
  function openPanel(){
    if(dialog.open) return;
    if(typeof dialog.showModal==='function') dialog.showModal();
    else dialog.setAttribute('open','');
  }
  dialog.querySelector('form').onsubmit=e=>{
    e.preventDefault();
    if(dialog.close) dialog.close(); else dialog.removeAttribute('open');
  };
  let tries=0;
  function attach(){
    if(window.Spicetify?.Topbar?.Button){
      try { new window.Spicetify.Topbar.Button('SkyRix background',icon,openPanel); return; }
      catch { /* Use the floating control below. */ }
    } else if(++tries<12){ setTimeout(attach,500); return; }
    const button=document.createElement('button');
    button.id='sx-fallback';
    button.title='SkyRix background';
    button.setAttribute('aria-label',button.title);
    button.innerHTML=icon;
    button.onclick=openPanel;
    document.body.append(button);
  }
  attach();
  window.addEventListener('keydown',e=>{
    if(e.ctrlKey && e.altKey && e.code==='KeyB' && !e.repeat) openPanel();
  });
  function restore(){
    const id=serial;
    storage('get').then(file=>{if(file && id===serial && !disabled) apply(file,false)}).catch(()=>{});
  }
  if(!disabled){
    const startId=serial;
    const load=()=>{if(startId===serial && !disabled) restore()};
    if(window.requestIdleCallback) window.requestIdleCallback(load,{timeout:1500});
    else setTimeout(load,300);
  }
  const history=window.Spicetify?.Platform?.History;
  const update=()=>document.body.classList.toggle('sx-market',/^\/marketplace(?:\/|$)/.test(history?.location?.pathname));
  if(history?.listen) history.listen(update);
  update();
})();
'@
}
if ($env:OS -ne 'Windows_NT' -or $PSVersionTable.PSVersion -lt [version]'5.1') {
    throw 'Use Windows PowerShell 5.1 or PowerShell 7 on Windows.'
}
$standard = Join-Path $env:APPDATA 'Spotify'
$paths = @($standard, (Join-Path $env:LOCALAPPDATA 'Spotify'), (Join-Path $env:USERPROFILE 'scoop\apps\spotify\current'))
if ($env:SKYRIX_SPOTIFY_DIR) { $paths = @($env:SKYRIX_SPOTIFY_DIR.Trim('"')) }
$spotify = $null
foreach ($path in $paths) {
    if ((Test-Path -LiteralPath (Join-Path $path 'Spotify.exe') -PathType Leaf) -and
        ((Test-Path -LiteralPath (Join-Path $path 'Apps\xpui.spa') -PathType Leaf) -or
         (Test-Path -LiteralPath (Join-Path $path 'Apps\xpui\index.html') -PathType Leaf))) {
        $spotify = (Get-Item -LiteralPath $path).FullName
        break
    }
}
if (!$spotify) {
    if (!$Restore) { throw 'Standalone Spotify not found. Set SKYRIX_SPOTIFY_DIR to the folder containing Spotify.exe and Apps, or install Spotify from spotify.com.' }
    $spotify = $standard
}
$prefs = Join-Path $spotify 'prefs'
if (!(Test-Path -LiteralPath $prefs -PathType Leaf)) { $prefs = Join-Path $standard 'prefs' }
if ($env:SKYRIX_PREFS) { $prefs = $env:SKYRIX_PREFS.Trim('"') }
if (!$Restore) {
    if (!(Test-Path -LiteralPath $prefs -PathType Leaf)) { throw 'Sign in to Spotify, play a track and exit. For custom installs set SKYRIX_PREFS to your prefs file.' }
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
    $scriptText = $response.Content
    if ($scriptText -is [byte[]]) { $scriptText = [Text.Encoding]::UTF8.GetString($scriptText) }
    if ([string]::IsNullOrWhiteSpace($scriptText)) { throw 'Empty Spicetify installer response.' }
    & ([scriptblock]::Create($scriptText))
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
    if ((Test-Path -LiteralPath (Join-Path $spotify 'Spotify.exe')) -and (Test-Path -LiteralPath $prefs -PathType Leaf)) {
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
    Invoke-SkyRixCli config overwrite_assets 0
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
