// Category filter for the recipe list on the home page.
// A category can be preselected with a link like  /?category=soups
(function () {
  var buttons = document.querySelectorAll('.filter-btn');
  var cards = document.querySelectorAll('#recipes .recipe-card');
  var empty = document.getElementById('no-results');
  if (!buttons.length) return;

  function apply(slug) {
    var shown = 0;
    cards.forEach(function (card) {
      var cats = (card.dataset.categories || '').split(' ');
      var match = !slug || cats.indexOf(slug) !== -1;
      card.hidden = !match;
      if (match) shown++;
    });
    buttons.forEach(function (b) {
      var active = b.dataset.filter === slug;
      b.classList.toggle('active', active);
      b.setAttribute('aria-pressed', active);
    });
    if (empty) empty.hidden = shown > 0;
  }

  function setUrl(slug) {
    var url = new URL(window.location.href);
    if (slug) url.searchParams.set('category', slug);
    else url.searchParams.delete('category');
    history.replaceState(null, '', url);
  }

  buttons.forEach(function (b) {
    b.addEventListener('click', function () {
      apply(b.dataset.filter);
      setUrl(b.dataset.filter);
    });
  });

  var initial = new URLSearchParams(window.location.search).get('category') || '';
  var known = Array.prototype.some.call(buttons, function (b) { return b.dataset.filter === initial; });
  apply(known ? initial : '');
})();
