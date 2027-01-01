// SkyRix | local wallpaper
;(function start(){
  if (!window.Spicetify?.Topbar?.Button || !document.body) return setTimeout(start,500);
  if (document.getElementById('sx-settings')) return;
  const dialog=document.createElement('dialog');
  dialog.id='sx-settings';
  dialog.setAttribute('aria-label','SkyRix background');
  dialog.innerHTML='<form method="dialog"><button aria-label="Close">×</button></form><small>SKYRIX X CORP</small><h2>Background</h2><p>Choose a local image or muted video. Your file stays on this device.</p><input hidden type="file" accept=".jpg,.jpeg,.png,.webp,.gif,.avif,.bmp,.mp4,.webm"><button id="sx-choose">Choose file</button> <button id="sx-remove">Remove background</button><p role="status">Plain Silver</p>';
  document.body.append(dialog);
  const input=dialog.querySelector('input'), status=dialog.querySelector('[role=status]');
  let current, serial=0;
  const database=new Promise((resolve,reject)=>{
    const req=indexedDB.open('SkyRixWallpaper',1);
    req.onupgradeneeded=()=>req.result.createObjectStore('media');
    req.onsuccess=()=>resolve(req.result);
    req.onerror=()=>reject(req.error);
  });
  async function storage(action,value){
    const db=await database;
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
  function sync(){
    if (!current?.play) return;
    if (document.hidden || !document.hasFocus()) current.pause();
    else current.play().catch(()=>{status.textContent='Playback paused. Choose a supported video or image.'});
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
    ++serial;release(current);current=null;status.textContent='Plain Silver';
    try {await storage('delete')} catch {status.textContent='Cleared for this session only.'}
  };
  const icon='<svg width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"><rect x="3" y="4" width="18" height="16" rx="3"/><circle cx="8.5" cy="9" r="1.5"/><path d="m4 17 5-4 3 2 4-5 5 6"/></svg>';
  new Spicetify.Topbar.Button('SkyRix background',icon,()=>dialog.showModal());
  storage('get').then(file=>{if(file && !serial) apply(file,false)}).catch(()=>{});
  const history=Spicetify.Platform?.History;
  const update=()=>document.body.classList.toggle('sx-market',/^\/marketplace(?:\/|$)/.test(history?.location?.pathname));
  history?.listen?.(update);update();
})();