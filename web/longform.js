(() => {
  const layout = document.querySelector('.essay-layout');
  if (!layout) return;
  function reveal() {
    const target = document.getElementById(location.hash.slice(1));
    const supplement = target?.closest('details.supplement');
    if (supplement && !supplement.open) {
      supplement.open = true;
      (target.matches('.chapter') ? supplement : target).scrollIntoView();
    }
    // Only the pre-existing evidence anchors have an English equivalent.
    if (!target?.matches('.company-step, .chapter')) {
      document.querySelectorAll('.language-switch').forEach(a => { a.hash = ''; });
    }
  }
  reveal();
  window.addEventListener('hashchange', reveal);
})();
