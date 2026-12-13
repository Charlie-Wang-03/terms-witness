(() => {
  const root = document.documentElement;
  const themeButtons = [...document.querySelectorAll('[data-theme-toggle]')];
  const themeOrder = ['system', 'light', 'dark'];
  let theme = 'system';
  try {
    const saved = localStorage.getItem('termswitness-theme');
    if (themeOrder.includes(saved)) theme = saved;
  } catch (_) { /* Storage may be unavailable. */ }
  function applyTheme() {
    if (theme === 'system') root.removeAttribute('data-theme');
    else root.dataset.theme = theme;
    for (const button of themeButtons) {
      button.textContent = `${button.dataset.label}: ${button.dataset[theme]}`;
      button.setAttribute('aria-label', button.textContent);
    }
  }
  applyTheme();
  for (const button of themeButtons) button.addEventListener('click', () => {
    theme = themeOrder[(themeOrder.indexOf(theme) + 1) % themeOrder.length];
    try { localStorage.setItem('termswitness-theme', theme); } catch (_) { /* Local preference only. */ }
    applyTheme();
  });

  const progress = document.querySelector('[data-reading-progress]');
  if (progress) {
    let queued = false;
    function updateProgress() {
      const scrollable = document.documentElement.scrollHeight - window.innerHeight;
      progress.style.width = `${scrollable > 0 ? Math.min(100, Math.max(0, window.scrollY / scrollable * 100)) : 100}%`;
      queued = false;
    }
    function queueProgress() {
      if (!queued) { queued = true; requestAnimationFrame(updateProgress); }
    }
    window.addEventListener('scroll', queueProgress, { passive: true });
    window.addEventListener('resize', queueProgress);
    updateProgress();
  }

  const tocLinks = [...document.querySelectorAll('[data-toc-link]')];
  if (tocLinks.length && 'IntersectionObserver' in window) {
    const targets = tocLinks.map(link => document.getElementById(new URL(link.href).hash.slice(1))).filter(Boolean);
    const observer = new IntersectionObserver(entries => {
      const visible = entries.filter(entry => entry.isIntersecting).sort((a, b) => a.boundingClientRect.top - b.boundingClientRect.top);
      if (!visible.length) return;
      for (const link of tocLinks) {
        if (new URL(link.href).hash.slice(1) === visible[0].target.id) link.setAttribute('aria-current', 'location');
        else link.removeAttribute('aria-current');
      }
    }, { rootMargin: '-10% 0px -65% 0px' });
    targets.forEach(target => observer.observe(target));
  }

  function syncLanguageLinks() {
    document.querySelectorAll('.language-switch').forEach(a => { a.hash = location.hash; });
  }
  syncLanguageLinks();
  window.addEventListener('hashchange', syncLanguageLinks);

  const library = document.querySelector('[data-library]');
  if (library) {
    const find = selector => library.querySelector(selector);
    const words = find('[data-words]');
    const service = find('select[data-owner]');
    const format = find('select[data-level]');
    const entries = Array.from(library.querySelectorAll('[data-entry]'), node => ({
      node, text: node.textContent.toLowerCase(),
      owners: node.dataset.owner.split(' · ')
    }));
    function update() {
      const terms = words.value.toLowerCase().trim().split(/\s+/);
      let shown = 0;
      for (const {node, text, owners} of entries) {
        node.hidden = !terms.every(term => text.includes(term))
          || (service.value !== '' && !owners.includes(service.value))
          || (format && format.value !== '' && format.value !== node.dataset.level);
        if (!node.hidden) shown++;
      }
      find('[data-total]').textContent = shown;
      find('[data-none]').hidden = shown > 0;
    }
    function clearAll() {
      words.value = service.value = '';
      if (format) format.value = '';
      update();
    }
    function revealAnchor() {
      const target = document.getElementById(location.hash.slice(1));
      if (target && target.matches('[data-entry]') && target.hidden) {
        clearAll();
        target.scrollIntoView();
      }
    }
    words.addEventListener('input', update);
    service.addEventListener('change', update);
    if (format) format.addEventListener('change', update);
    find('[data-reset]').addEventListener('click', () => { clearAll(); words.focus(); });
    window.addEventListener('hashchange', revealAnchor);
    window.addEventListener('pageshow', () => { update(); revealAnchor(); });
    find('[data-js]').hidden = false;
    update();
  }

  const panel = document.querySelector('[data-source-filter]');
  if (panel) {
    const query = panel.querySelector('[data-source-query]');
    const agreement = panel.querySelector('[data-source-agreement]');
    const modeled = panel.querySelector('[data-source-modeled]');
    const count = panel.querySelector('[data-filter-count]');
    const empty = document.querySelector('[data-filter-empty]');
    const groups = [...document.querySelectorAll('[data-source-group]')];
    const suffix = count.textContent.trim().replace(/^\d+\s*/, '');
    function filter() {
      const terms = query.value.trim().toLocaleLowerCase().split(/\s+/).filter(Boolean);
      let shown = 0;
      for (const group of groups) {
        const allowed = !agreement.value || group.id === `source-${agreement.value}`;
        let groupShown = 0;
        for (const fragment of group.querySelectorAll('[data-fragment]')) {
          const text = fragment.dataset.search;
          const match = allowed && (!modeled.value || modeled.value === fragment.dataset.modeled)
            && terms.every(term => text.includes(term));
          fragment.hidden = !match;
          if (match) groupShown++;
        }
        group.hidden = groupShown === 0;
        shown += groupShown;
      }
      count.textContent = `${shown} ${suffix}`;
      empty.hidden = shown !== 0;
    }
    query.addEventListener('input', filter);
    agreement.addEventListener('change', filter);
    modeled.addEventListener('change', filter);
    panel.querySelector('[data-filter-clear]').addEventListener('click', () => {
      query.value = '';
      agreement.value = '';
      modeled.value = '';
      filter();
      query.focus();
    });
  }
})();
