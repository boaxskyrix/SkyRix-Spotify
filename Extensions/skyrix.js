// SkyRix Silver | Eco
;(function () {
  const frames = ['SX_JPEG_PACK'];
  if (frames.length < 2) return; // CSS poster, no animation timer
  const motion = matchMedia('(prefers-reduced-motion: reduce)');
  let index = 0, timer;
  function draw() {
    if (!document.body) return;
    document.body.style.setProperty('--sx-wallpaper-frame', 'url("data:image/jpeg;base64,' + frames[index] + '")');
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
