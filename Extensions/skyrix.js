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
(function mountWallpaper() {
  const panel = document.querySelector('.Root__main-view');
  if (!panel) return setTimeout(mountWallpaper, 700);
  if (panel.querySelector('#sx-wallpaper')) return;
  const film = document.createElement('video');
  film.id = 'sx-wallpaper';
  film.setAttribute('aria-hidden','true');
  film.muted = film.defaultMuted = film.loop = film.playsInline = true;
  film.disablePictureInPicture = true;
  const hide = () => panel.classList.remove('sx-film');
  film.addEventListener('error', hide);
  film.addEventListener('playing', () => panel.classList.add('sx-film'));
  const sync = () => {
    if (document.hidden) film.pause();
    else film.play().catch(hide);
  };
  panel.prepend(film);
  film.src = '/skyrix-evelyn.mp4';
  document.addEventListener('visibilitychange', sync);
  sync();
})();