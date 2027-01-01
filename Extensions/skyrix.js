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