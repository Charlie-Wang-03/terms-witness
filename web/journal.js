(() => {
  const moved = document.querySelector('a[data-moved]');
  if (moved) {
    const target = new URL(moved.href);
    if (!target.hash) target.hash = location.hash;
    location.replace(target.href);
    return;
  }
  const toc = document.querySelector('.paper-layout aside details');
  if (toc && window.matchMedia('(max-width:920px)').matches) {
    toc.open = false;
    toc.addEventListener('click', e => { if (e.target.closest('a')) toc.open = false; });
  }
  const panel = document.querySelector('.issue-filter');
  if (!panel) return;
  const input = panel.querySelector('input');
  const rows = [...document.querySelectorAll('[data-terms]')];
  const groups = [...document.querySelectorAll('.collection')];
  const lookup = document.querySelector('.report-results');
  const zh = document.documentElement.lang === 'zh-CN';
  function refresh() {
    const words = input.value.toLowerCase().trim().split(/\s+/).filter(Boolean);
    let count = 0;
    for (const row of rows) {
      const text = (row.dataset.terms + ' ' + row.textContent).toLowerCase();
      row.hidden = (lookup && !words.length) || !words.every(word => text.includes(word));
      if (!row.hidden) count++;
    }
    for (const group of groups) group.hidden = !group.querySelector('[data-terms]:not([hidden])');
    panel.querySelector('output').textContent = lookup && !words.length ?
      (zh ? '输入关键词后显示匹配的报告。' : 'Enter a search term to see results.') :
      count ? (zh ? count + ' 篇报告' : count + (count === 1 ? ' report' : ' reports')) :
      (zh ? '没有匹配的报告，请减少关键词。' : 'No reports found. Try fewer terms.');
  }
  input.addEventListener('input', refresh);
  panel.hidden = false;
  refresh();
})();
