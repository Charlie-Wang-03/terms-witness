(() => {
  const root = document.documentElement;
  const limits = document.querySelector('[data-limits]');
  if (limits) {
    const inputs = [...limits.querySelectorAll('input')];
    const [oldCap, splitCap] = limits.querySelectorAll('output');
    const zh = root.lang === 'zh-CN';
    const result = over => over ? (zh ? '超额' : 'Over limit') : (zh ? '在限内' : 'Within limit');
    function compare() {
      const [own, partner] = inputs.map(input => input.valueAsNumber);
      if (inputs.some(i => !i.validity.valid || !Number.isSafeInteger(i.valueAsNumber))) {
        oldCap.textContent = splitCap.textContent = zh ? '请输入非负整数' : 'Enter whole, nonnegative points';
        return;
      }
      oldCap.textContent = result(own + partner > 550000);
      splitCap.textContent = result(own > 1550000 || partner > 550000);
    }
    limits.hidden = false;
    limits.addEventListener('input', compare);
    compare();
  }
  const themeButtons = [...document.querySelectorAll('[data-theme-toggle]')];
  const themeOrder = ['system', 'light', 'dark'];
  let theme = 'system';
  try {
    const saved = localStorage.getItem('lean4terms-theme') || localStorage.getItem('termswitness-theme');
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
    try { localStorage.setItem('lean4terms-theme', theme); } catch (_) { /* Local preference only. */ }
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

  const demo = document.querySelector('[data-demo]');
  if (demo) {
    const zh = root.lang === 'zh-CN';
    const pick = (cn, en) => zh ? cn : en;
    const get = selector => demo.querySelector(selector);
    const display = (selector, value) => { get(selector).textContent = value; };
    function compare() {
      if (demo.dataset.demo === 'accounts') {
        const login = get('[data-cloud]').checked && get('[data-id-live]').checked;
        const alt = get('[data-alt]').checked;
        display('output', login
          ? pick('能通过原账号缴费后重提。', 'Reapply after paying through the account.')
          : alt ? pick('能通过假设的独立途径处理欠费后重提。', 'Reapply via the proposed payment route.')
            : pick('在这些条件持续不变时，没有可用的缴费途径。', 'No payment route while these conditions persist.'));
        return;
      }
      if (demo.dataset.demo === 'syndication') {
        const missing = [...demo.querySelectorAll('[data-site]:checked')]
          .map(input => input.parentElement.textContent.trim());
        display('output', missing.length
          ? pick('还要补查' + missing.join('、') + '的许可。', 'Check rights for ' + missing.join(', ') + '.')
          : pick('仅考虑抖音，示例许可已覆盖这个去向。', 'Douyin alone is covered in this example.'));
        return;
      }
      if (demo.dataset.demo === 'bytedance') {
        const paths = [];
        if (get('[data-download]').checked) paths.push(pick('下载提取', 'download'));
        if (get('[data-remix]').checked) paths.push(pick('合拍复用', 'duet'));
        display('output', paths.length
          ? pick('仍有途径可取得或复用配乐，包括' + paths.join('和') + '。',
                 'The track is still accessible via ' + paths.join(' and ') + '.')
          : pick('这两条途径都已关闭。既有副本不受设置变化影响。',
                 'Both routes are closed. Existing copies remain outside these controls.'));
        return;
      }
      if (demo.dataset.demo === 'refunds') {
        const beta = Number(get('input').value);
        const early = 120 - beta;
        display('[data-value]', beta);
        display('[data-early]', early);
        display('output', early < 120
          ? pick(`Steam 计 ${early} 分钟，未到上限。Epic 计 120 分钟，刚好不满足“不足两小时”。`,
                 `Steam counts ${early} ${early === 1 ? 'minute' : 'minutes'}, under the limit. Epic counts 120, missing the strict cutoff.`)
          : pick('两边都计 120 分钟，均未通过时长检查。', 'Both count 120 minutes. Neither passes the time check.'));
        return;
      }
      if (demo.dataset.demo === 'notices') {
        const receipt = get('input:checked').value;
        const seen = receipt !== 'no';
        display('[data-receipt]', seen ? pick('已收到', 'Received') : pick('未收到', 'Not received'));
        demo.classList.toggle('received', seen);
        display('output', {
          no: pick('只看发出，可能已经算未响应。若要求收到，证据就还不够。', 'Dispatch alone could count as no response. A receipt requirement would still be unmet.'),
          yes: pick('短信补上了收悉这一步。两种读法都满足通知条件，平台仍有权决定是否采取措施。', 'The text establishes receipt. Both readings satisfy the notice condition. Action remains discretionary.'),
          early: pick('如果先前收到的是这次超额的整改通知，后来停收邮件也不改变已经收到的事实。', 'If the earlier notice covered this overage, losing email access later does not undo receipt.')
        }[receipt]);
        return;
      }
      const value = Number(get('input[type=range]').value);
      display('[data-value]', value);
      if (demo.dataset.demo === 'deadlines') {
        const end = value + 24;
        const remaining = Math.max(0, 24 - value);
        display('[data-end]', pick('第 ' + end + ' 月', 'Month ' + end));
        get('[data-fill]').style.width = (end / 72 * 100) + '%';
        display('output', pick(
          '两个截止点相隔 ' + value + ' 个月。订阅到期时，两种算法分别还剩 ' + remaining + ' 和 24 个月，重新起算多出 ' + (24 - remaining) + ' 个月。',
          'The deadlines are ' + value + ' months apart. At expiry the clocks leave ' + remaining + ' and 24 months. Restarting adds ' + (24 - remaining) + ' months.'));
      } else {
        display('[data-member]', pick('成员 ', 'Member ') + value);
        display('[data-payer]', pick('组织者 ', 'Organizer ') + (100 - value));
        get('[data-fill]').style.width = value + '%';
        display('output', get('[data-own]').checked ?
          pick('成员退出后，组织者仍有自己的观看资格。这条路径不依赖本次付款金额。', 'After the member leaves, the organizer has independent access regardless of this payment.') :
          pick('如果只能靠共享观看，成员退出后，组织者可能失去访问权。改变付款比例，不能单独改变这个结果。', 'If sharing is the only route, access may end when the member leaves. Changing who paid cannot settle that outcome.'));
      }
    }
    demo.addEventListener('input', compare);
    window.addEventListener('pageshow', compare);
    compare();
    demo.hidden = false;
  }

  const library = document.querySelector('[data-library]');
  if (library) {
    const find = selector => library.querySelector(selector);
    const words = find('[data-words]');
    const service = find('select[data-owner]');
    const format = find('select[data-level]');
    const entries = Array.from(library.querySelectorAll('[data-entry]'), node => ({
      node, text: [node.textContent, node.dataset.keywords].join(' ').toLowerCase(),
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
      if (!target || !target.matches('[data-entry]')) return;
      if (target.hidden) clearAll();
      const answer = target.querySelector('[data-answer]');
      if (answer) answer.open = true;
      target.scrollIntoView();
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
