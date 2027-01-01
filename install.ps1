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

#sx-settings section[hidden]{display:none!important}
#sx-about{perspective:900px}
.sx-profile{position:relative;isolation:isolate;overflow:hidden;text-align:center;padding:24px 14px;border-radius:20px;border:1px solid #ffffff40;background:radial-gradient(ellipse at 50% 15%,#383941,transparent 54%),linear-gradient(140deg,#1a1b1f,#050506 70%,#17181b);transition:transform .21s ease-out}
.sx-profile:before{content:"";position:absolute;inset:0;z-index:-1;background:linear-gradient(110deg,transparent 32%,#ffffff12 49%,transparent 65%);transform:translateX(-110%)}
.sx-ring{margin:22px auto 18px;width:114px;height:114px;position:relative;display:grid;place-items:center}
.sx-ring:before{content:"";position:absolute;inset:0;border-radius:50%;background:conic-gradient(#fff,#4d515a,#111,#fff,#656871,#16171b,#fff)}
.sx-ring img{position:relative;border-radius:50%;object-fit:cover;outline:3px solid #090a0c}
#sx-about h2{font-size:29px;letter-spacing:-1px;color:#eee;background:linear-gradient(110deg,#a9adb5,#fff,#aaaeb6,#fff,#a9adb5) 0 0/200% 100%;background-clip:text;-webkit-background-clip:text;-webkit-text-fill-color:transparent}
#sx-about p{margin:5px 0 20px;color:#c1c4cc}
.sx-id{font:12px/1.5 Consolas,monospace;color:#aaaeb6;user-select:text}
.sx-profile a{display:flex;align-items:center;justify-content:center;gap:10px;margin:16px 6px 0;padding:12px;border-radius:32px;background:linear-gradient(115deg,#aeb4bc,#fff,#b8bec7);color:#090a0c;text-decoration:none;font-weight:700}
@keyframes sxSpin{to{transform:rotate(360deg)}}
@keyframes sxFloat{50%{transform:translateY(-4px)}}
@keyframes sxShine{0%,55%{transform:translateX(-110%)}100%{transform:translateX(110%)}}
@keyframes sxText{to{background-position:200% 0}}
@keyframes sxAppear{from{opacity:0;transform:translateY(6px)}}
@media(prefers-reduced-motion:no-preference){
 #sx-profile-panel[open] #sx-about{animation:sxAppear .3s ease-out}
 .sx-ring:before{animation:sxSpin 7s linear infinite}
 .sx-ring{animation:sxFloat 4s ease-in-out infinite}
 .sx-profile:before{animation:sxShine 7s ease infinite}
 #sx-about h2{animation:sxText 6s linear infinite}
 .sx-profile a,.sx-profile a span{transition:transform .2s}
 .sx-profile a:hover{transform:translateY(-2px)}
 .sx-profile a:hover span{transform:translate(2px,-2px)}
}

#sx-profile-panel{position:fixed;inset:68px 16px auto auto;margin:0;width:min(348px,calc(100vw - 32px));box-sizing:border-box;max-height:calc(100vh - 84px);overflow:auto;background:#0c0d10;color:#eee;border:1px solid #ffffff35;border-radius:22px;padding:16px;box-shadow:0 20px 45px #0008}
#sx-profile-panel::backdrop{background:#0003}
#sx-profile-panel strong{display:block;letter-spacing:.18em;font-size:11px;line-height:32px;margin:0 0 14px 5px}
#sx-profile-panel button,#sx-info-fallback{border:0;border-radius:50%;color:white;background:#292a30;width:32px;height:32px;cursor:pointer;font-size:20px}
#sx-profile-panel button{float:right}
#sx-info-fallback{position:fixed;right:155px;top:14px;z-index:1101;-webkit-app-region:no-drag}
#sx-about small{font-size:10px;letter-spacing:.25em}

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
  // About lives apart from the wallpaper controls.
  const profile=document.createElement('dialog');
  profile.id='sx-profile-panel';
  profile.setAttribute('aria-label','About SkyRix');
  profile.innerHTML='<button type="button" aria-label="Close About">&times;</button><strong>ABOUT SKYRIX X CORP</strong><section id="sx-about"></section>';
  document.body.append(profile);
  const about=profile.querySelector('section');
  const reduce=matchMedia('(prefers-reduced-motion: reduce)');
  function showAbout(){
    if(profile.open) return;
    about.innerHTML='<article class="sx-profile"><small>DEVELOPER</small><div class="sx-ring"><img width="104" height="104" alt="Boa Hancock" src="data:image/webp;base64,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"></div><h2>Boa Hancock</h2><p>Developed by Boa Hancock</p><div class="sx-id">Discord ID &nbsp; 1559999421129818133</div><a href="https://discord.com/users/1559999421129818133" target="_blank" rel="noopener noreferrer">Contact on Discord <span aria-hidden="true">&#8599;</span></a></article>';
    profile.showModal();
  }
  profile.querySelector('button').onclick=()=>profile.close();
  profile.addEventListener('close',()=>about.replaceChildren());
  const info='<svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7.5v.3"/></svg>';
  function addAbout(){
    try {
      new window.Spicetify.Topbar.Button('About SkyRix',info,showAbout,false,true);
    } catch {
      const b=document.createElement('button');
      b.id='sx-info-fallback';
      b.title='About SkyRix';
      b.setAttribute('aria-label',b.title);
      b.innerHTML=info;
      b.onclick=showAbout;
      document.body.append(b);
    }
  }
  about.onpointermove=e=>{
    if(reduce.matches || e.pointerType!=='mouse' || !about.firstChild)return;
    const r=about.getBoundingClientRect();
    about.firstChild.style.transform='rotateX('+(0.5-(e.clientY-r.top)/r.height)*7+'deg) rotateY('+((e.clientX-r.left)/r.width-0.5)*9+'deg)';
  };
  about.onpointerleave=()=>{if(about.firstChild)about.firstChild.style.transform='none'};
  function openPanel(){
    if(dialog.open) return;
    if(typeof dialog.showModal==='function') dialog.showModal();
    else dialog.setAttribute('open','');
  }
  dialog.querySelector('form').onsubmit=e=>{
    e.preventDefault();
    if(dialog.close) dialog.close(); else {dialog.removeAttribute('open')}
  };
  let tries=0;
  function attach(){
    if(window.Spicetify?.Topbar?.Button){
      addAbout();
      try { new window.Spicetify.Topbar.Button('SkyRix background',icon,openPanel); return; }
      catch { /* Use the floating control below. */ }
    } else if(++tries<12){ setTimeout(attach,500); return; }
    if(!window.Spicetify?.Topbar?.Button) addAbout();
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
