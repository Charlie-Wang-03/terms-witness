(() => {
  const panel = document.querySelector('.issue-filter');
  if (!panel) return;
  const input = panel.querySelector('input');
  const rows = [...document.querySelectorAll('[data-terms]')];
  const zh = document.documentElement.lang === 'zh-CN';
  function refresh() {
    const words = input.value.toLowerCase().trim().split(/\s+/);
    let n = 0;
    for (const row of rows) {
      const text = (row.dataset.terms + ' ' + row.textContent).toLowerCase();
      row.hidden = !words.every(word => text.includes(word));
      if (!row.hidden) n++;
    }
    panel.querySelector('output').textContent = zh ? n + ' 项研究' : n + ' studies';
  }
  input.addEventListener('input',refresh);
  panel.hidden = false;
  refresh();
})();
