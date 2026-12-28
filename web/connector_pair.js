// Consume one-time connector fragments before Flutter routing or analytics.
// No storage or network. A fragment is never consent, and frames cannot pair.
(() => {
  'use strict';
  const secure = window.self === window.top && location.protocol === 'https:';
  if (secure && typeof navigator !== 'undefined') {
    const wake = open => {
      if (window.kuteInboxWake) window.kuteInboxWake(open);
      else if (open) window.takeKuteInbox = () => { delete window.takeKuteInbox; return true; };
    };
    window.addEventListener('online', () => wake(false));
    navigator.serviceWorker?.addEventListener('message', event => {
      if (!event.source || event.source !== navigator.serviceWorker.controller) return;
      if (event.data?.type === 'kute-inbox-open') wake(true);
      if (event.data?.type === 'kute-inbox-refresh') wake(false);
    });
  }
  if (location.hash.startsWith('#/ai-inbox')) {
    const inbox = location.hash === '#/ai-inbox';
    history.replaceState(null, '', location.pathname + '#/home');
    if (secure && inbox) window.takeKuteInbox = () => { delete window.takeKuteInbox; return true; };
    return;
  }
  if (!/^#\/(connect-ai|review-ai)/.test(location.hash)) return;
  const pair = /^#\/connect-ai\?pair=([A-Z2-7]{12})$/.exec(location.hash);
  const match = pair || /^#\/review-ai\?ref=([0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12})$/.exec(location.hash);
  history.replaceState(null, '', location.pathname + '#/home');
  if (!match || window.self !== window.top || location.protocol !== 'https:') return;
  const expires = Date.now() + 300000;
  const name = pair ? 'takeKutePair' : 'takeKuteReview';
  window[name] = () => {
    delete window[name];
    return Date.now() < expires ? match[1] : null;
  };
  setTimeout(() => { delete window[name]; }, 300000);
})();
