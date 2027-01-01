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
;(function wallpaper() {
  const panel = document.querySelector('.Root__main-view');
  if (!panel) return setTimeout(wallpaper,600);
  if (panel.querySelector('#sx-wallpaper')) return;
  const layer = document.createElement('div');
  layer.id = 'sx-wallpaper';
  layer.setAttribute('aria-hidden','true');
  panel.append(layer);
  const video = document.createElement('video');
  video.muted = video.defaultMuted = video.loop = video.playsInline = true;
  video.disablePictureInPicture = true;
  layer.append(video);
  let fallback = false, timer, frame = 0, stopped = false;
  const count = Number('SX_FRAME_COUNT') || 0;
  function next() {
    if (stopped || document.hidden || !count) return;
    const image = new Image();
    image.onload = () => {
      if (stopped || document.hidden) return;
      layer.replaceChildren(image);
      frame = (frame + 1) % count;
      timer = setTimeout(next, 80);
    };
    image.src = '/skyrix-frames/f' + String(frame+1).padStart(4,'0') + '.jpg';
  }
  function frames() {
    if (fallback || stopped || !count) return;
    fallback = true;
    video.pause();
    next();
  }
  function sync() {
    clearTimeout(timer);
    if (document.hidden) return video.pause();
    if (fallback) return next();
    video.play().catch(() => { if (!document.hidden) frames(); });
    timer = setTimeout(() => { if (!video.currentTime) frames(); },3500);
  }
  video.onerror = frames;
  video.src = '/skyrix-evelyn.mp4';
  document.addEventListener('visibilitychange',sync);
  sync();
  const check = setInterval(() => {
    if (layer.isConnected) return;
    stopped = true;
    clearInterval(check);
    clearTimeout(timer);
    video.pause();
    document.removeEventListener('visibilitychange',sync);
    wallpaper();
  },2000);
})();