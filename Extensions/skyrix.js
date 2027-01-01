// SkyRix Silver | offline animated wallpaper
;(function () {
  const frames = ['SX_JPEG_PACK'];
  const layer = document.createElement('div');
  layer.id = 'sx-wallpaper';
  layer.setAttribute('aria-hidden','true');
  let index = 0;
  function show() {
    if (document.hidden) return;
    const panel = document.querySelector('.Root__main-view') || document.querySelector('main')?.parentElement;
    if (!panel) return;
    if (layer.parentNode !== panel) {
      panel.classList.add('sx-stage');
      panel.appendChild(layer);
    }
    if (frames.length > 1) {
      layer.style.backgroundImage = 'url("data:image/jpeg;base64,' + frames[index] + '")';
      index = (index + 1) % frames.length;
    }
  }
  show();
  setInterval(show, 1000 / 12);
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
