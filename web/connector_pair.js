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

// Keep the non-secret launch route through a service-worker update. The
// bootstrap starts this exchange only after it has decided which build to run.
// Flutter acknowledges receipt when it actually takes the code.
if (location.hash === '#/connect-assistant' && !location.search &&
    location.origin === 'http://localhost:5173' && window.self === window.top) {
  window.kuteStartPair = () => {
    delete window.kuteStartPair;
    if (location.hash !== '#/connect-assistant' || location.search) return;
    history.replaceState(null, '', location.pathname + '#/home');
    const issuer = 'https://kute-staging-backend-ams-zykl3.ondigitalocean.app';
    const sender = window.opener;
    if (!sender || sender.closed || sender.top !== sender) return;
    const until = Date.now() + 300000;
    function receive(event) {
      if (event.origin !== issuer || event.source !== sender || sender.closed ||
          typeof event.data !== 'string') return;
      const match = /^kute:pair:([A-Z2-7]{12})$/.exec(event.data);
      if (!match || Date.now() >= until) return;
      window.removeEventListener('message', receive);
      let consumed = false;
      let finished = false;
      window.takeKutePair = () => {
        delete window.takeKutePair;
        if (consumed || Date.now() >= until) return null;
        consumed = true;
        sender.postMessage('kute:received', issuer);
        return match[1];
      };
      window.kutePairApproved = code => {
        if (!consumed || finished || code !== match[1] || Date.now() >= until || sender.closed) return false;
        finished = true;
        delete window.kutePairApproved;
        sender.postMessage('kute:approved', issuer);
        return true;
      };
      setTimeout(() => {
        delete window.takeKutePair;
        delete window.kutePairApproved;
      }, until - Date.now());
      window.kutePairReady?.();
    }
    window.addEventListener('message', receive);
    setTimeout(() => window.removeEventListener('message', receive), 45000);
    sender.postMessage('kute:ready', issuer);
  };
}
