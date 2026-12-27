// Consume one-time connector fragments before Flutter routing or analytics.
// No storage or network. A fragment is never consent, and frames cannot pair.
(() => {
  'use strict';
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
