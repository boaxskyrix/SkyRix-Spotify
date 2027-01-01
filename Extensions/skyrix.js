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