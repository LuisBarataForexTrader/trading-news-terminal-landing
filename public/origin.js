// Primeira visita: guarda de onde a pessoa veio (so o dominio) e a campanha. O registo em /login envia-o com a conta.
(function () {
  try {
    var S = localStorage, p = new URLSearchParams(location.search);
    ['utm_source', 'utm_medium', 'utm_campaign'].forEach(function (k) {
      var v = p.get(k);
      if (v && !S.getItem('tnt_' + k)) S.setItem('tnt_' + k, v.slice(0, 120));
    });
    if (!S.getItem('tnt_ref') && document.referrer) {
      var h = new URL(document.referrer).hostname.replace(/^www\./, '');
      if (h && h.indexOf('tradingnewsterminal.com') < 0) S.setItem('tnt_ref', h.slice(0, 255));
    }
  } catch (_) {}
})();
