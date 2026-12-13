(() => {
  const hub = document.querySelector('[data-review]');
  if (!hub) return;
  const say = (zh, en) => document.documentElement.lang === 'zh-CN' ? zh : en;
  const get = selector => hub.querySelector(selector);
  const tasks = [...hub.querySelectorAll('[data-task]')];
  const filters = get('[data-filters]');
  const selects = [...filters.querySelectorAll('select')];
  const words = filters.querySelector('input');
  const count = get('[data-count]');
  const round = get('#round');
  const start = get('[data-start]');
  const next = get('[data-next]');
  const prev = get('[data-prev]');
  const quick = tasks.filter(t => t.dataset.quick === '1');
  let picks = [], step = 0;

  for (const task of tasks) {
    const find = selector => task.querySelector(selector);
    const editor = find('[data-editor]');
    const reason = find('[data-reason]');
    const verdict = find('[data-verdict]');
    const preview = find('[data-preview]');
    const note = preview.querySelector('textarea');
    const status = preview.querySelector('[role=status]');
    const consent = document.createElement('input');
    consent.type = 'checkbox';
    const notice = document.createElement('label');
    notice.className = 'share-check';
    notice.append(consent, say(
      ' 我已移除个人记录和非公开内容，只保留公开定位和自己的分析。',
      ' I removed private records and kept only public locators and my own analysis.'));
    note.closest('label').after(notice);
    const copy = find('[data-copy]');
    copy.disabled = true;
    consent.addEventListener('change', () => { copy.disabled = !consent.checked; });
    const reset = () => {
      consent.checked = false;
      copy.disabled = true;
      status.textContent = '';
    };
    note.addEventListener('input', reset);
    editor.hidden = false;
    editor.addEventListener('input', event => {
      if (event.target === consent || event.target === note) return;
      preview.hidden = true;
      reset();
    });
    find('[data-prepare]').addEventListener('click', () => {
      reset();
      verdict.required = true;
      if (!verdict.reportValidity()) return;
      reason.setCustomValidity(reason.value.trim() ? '' : say('请写一句理由或给出来源。', 'Add a reason or source.'));
      if (!reason.reportValidity()) return;
      const lines = [editor.dataset.target, find('[data-context]').textContent, verdict.value, reason.value.trim()];
      const disclosure = find('[data-disclosure]').value.trim();
      const mapping = find('[data-mapping]').value.trim();
      if (disclosure) lines.push(say('参与及利益声明', 'Disclosure') + ' · ' + disclosure);
      if (mapping) lines.push(say('条款与前提', 'Terms and assumptions') + ' · ' + mapping);
      note.value = lines.join('\n');
      preview.hidden = false;
      note.focus();
    });
    copy.addEventListener('click', async () => {
      if (!consent.checked) return;
      try {
        await navigator.clipboard.writeText(note.value);
        status.textContent = say('已复制，尚未提交。', 'Copied, not submitted.');
      } catch {
        note.select();
        status.textContent = say('请手动复制选中文字。', 'Copy the selected text manually.');
      }
    });
  }

  const index = tasks.map(task => [task,
    [task.id, task.dataset.keywords, task.querySelector('summary').textContent,
      ...[...task.querySelectorAll('.task-content li, .task-content p:not(.small-note), [data-context]')]
        .map(el => el.textContent)].join(' ').toLowerCase()]);
  function filter() {
    const terms = words.value.trim().toLowerCase().split(/\s+/);
    const extra = selects.filter(s => s.value && s.closest('details')).length;
    get('[data-applied]').textContent = extra ? '(' + extra + ')' : '';
    let shown = 0;
    for (const [task, text] of index) {
      task.hidden = !terms.every(t => text.includes(t)) || selects.some(s =>
        s.value && !task.dataset[s.dataset.filter].split(' ').includes(s.value));
      if (!task.hidden) shown++;
    }
    count.textContent = shown ? shown + say(' 道题 · 展开查看', ' questions · Expand to review')
      : say('没有符合条件的问题，请重置筛选。', 'No matches. Reset the filters.');
  }
  function clear() {
    words.value = '';
    for (const select of selects) select.value = '';
    filter();
  }
  filters.hidden = false;
  filters.addEventListener('input', filter);
  get('[data-clear]').addEventListener('click', () => { clear(); words.focus(); });
  for (const select of selects) {
    for (const option of select.options) {
      if (option.value) option.disabled = !tasks.some(t =>
        t.dataset[select.dataset.filter].split(' ').includes(option.value));
    }
  }
  start.hidden = quick.length < 3;
  function showRound() {
    const done = step === picks.length;
    round.hidden = false;
    filters.hidden = count.hidden = start.hidden = true;
    round.querySelector('strong').textContent = done ? say('本轮回顾', 'Review your round') :
      say('第 ', 'Question ') + (step + 1) + ' / ' + picks.length;
    prev.disabled = step === 0;
    next.hidden = done;
    next.textContent = step === picks.length - 1 ? say('回顾本轮', 'Review round') : say('下一题 / 跳过', 'Next / skip');
    get('[data-summary]').hidden = !done;
    for (const t of tasks) {
      t.hidden = done ? !picks.includes(t) : t !== picks[step];
      t.open = !done && !t.hidden;
    }
    round.focus({preventScroll: true});
    round.scrollIntoView();
  }
  function begin() {
    const pool = [...quick];
    picks = [];
    while (picks.length < 3) picks.push(pool.splice(Math.floor(Math.random() * pool.length), 1)[0]);
    step = 0;
    showRound();
  }
  function leave() {
    round.hidden = true;
    filters.hidden = count.hidden = false;
    start.hidden = quick.length < 3;
    for (const t of picks) t.open = false;
    picks = [];
    filter();
  }
  function follow() {
    if (location.hash === '#round' && quick.length >= 3) {
      if (!picks.length) begin();
      return;
    }
    leave();
    const t = tasks.find(task => '#' + task.id === location.hash);
    if (t) {
      if (t.hidden) clear();
      t.open = true;
      t.scrollIntoView();
    }
  }
  start.addEventListener('click', () => { location.hash = 'round'; });
  next.addEventListener('click', () => { if (step < picks.length) { step++; showRound(); } });
  prev.addEventListener('click', () => { if (step > 0) { step--; showRound(); } });
  get('[data-exit]').addEventListener('click', () => {
    history.replaceState(null, '', location.href.split('#')[0]);
    window.dispatchEvent(new HashChangeEvent('hashchange'));
    start.focus();
  });
  window.addEventListener('hashchange', follow);
  window.addEventListener('pageshow', follow);
  follow();
})();
