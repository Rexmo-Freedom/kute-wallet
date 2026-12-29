const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const source = fs.readFileSync('web/connector_pair.js', 'utf8');
const index = fs.readFileSync('web/index.html', 'utf8');
assert(index.indexOf('frame_guard.js"></script>') < index.indexOf('connector_pair.js"></script>'));
assert(index.indexOf('connector_pair.js"></script>') < index.indexOf('flutter_bootstrap.js" async'));
function open(hash, protocol='https:', framed=false) {
  const window = {self:{}};
  window.top = framed ? {} : window.self;
  let path, expire;
  vm.runInNewContext(source,{
    window,location:{hash,pathname:'/',protocol},
    history:{replaceState:(_,__,url)=>{path=url}},
    setTimeout:(f,ms)=>{assert.equal(ms,300000);expire=f}
  });
  return {window,path,expire};
}
const link='#/connect-ai?pair=ABCDEFGH2345';
const first=open(link);
assert.equal(first.path,'/#/home');
assert.equal(first.window.takeKutePair(),'ABCDEFGH2345');
assert.equal(first.window.takeKutePair,undefined);
const timed=open(link);
timed.expire();
assert.equal(timed.window.takeKutePair,undefined);
for(const attempt of [open(link,'http:'),open(link,'https:',true),open(link+'&approve=yes'),open(link+'!')]) {
  assert.equal(attempt.window.takeKutePair,undefined);
  assert.equal(attempt.path,'/#/home');
}
const reference='01020304-1234-4567-89ab-0123456789ab';
const review='#/review-ai?ref='+reference;
const received=open(review);
assert.equal(received.path,'/#/home');
assert.equal(received.window.takeKutePair,undefined);
assert.equal(received.window.takeKuteReview(),reference);
assert.equal(received.window.takeKuteReview,undefined);
const expired=open(review);
expired.expire();
assert.equal(expired.window.takeKuteReview,undefined);
for(const attempt of [open(review,'http:'),open(review,'https:',true),open(review+'&execute=yes'),open(review+'!'),open(review.replace('-4567-', '-1567-'))]) {
  assert.equal(attempt.window.takeKuteReview,undefined);
  assert.equal(attempt.path,'/#/home');
}
assert.equal(open('#/usd').path,undefined);
console.log('One-time pairing and review links verified');
const inbox = open('#/ai-inbox');
assert.equal(inbox.path, '/#/home');
assert.equal(inbox.window.takeKuteInbox(), true);
assert.equal(inbox.window.takeKuteInbox, undefined);
for (const attempt of [open('#/ai-inbox?view=send'), open('#/ai-inbox','http:'), open('#/ai-inbox','https:',true)]) {
  assert.equal(attempt.window.takeKuteInbox, undefined);
  assert.equal(attempt.path,'/#/home');
}
const listeners = {};
const controller = {};
const addEventListener = (name,callback) => {listeners[name]=callback};
const signals = [];
const window = {addEventListener};
window.top = window.self = window;
vm.runInNewContext(source, {
  window, location:{hash:'#/home', protocol:'https:'},
  navigator:{serviceWorker:{controller,addEventListener}},
});
listeners.message({source:{},data:{type:'kute-inbox-open'}});
assert.equal(window.takeKuteInbox,undefined);
listeners.message({source:controller,data:{type:'kute-inbox-open'}});
assert.equal(window.takeKuteInbox(),true);
window.kuteInboxWake = open => signals.push(open);
listeners.online();
listeners.message({source:controller,data:{type:'kute-inbox-refresh'}});
listeners.message({source:controller,data:{type:'kute-inbox-open'}});
assert.deepEqual(signals,[false,false,true]);
console.log('Trusted inbox links and reconnect signals verified');

// The staging consent tab opens a dedicated wallet tab. Only that opener
// can deliver a code, and only explicit approval can finish the request.
const staging = 'https://kute-staging-backend-ams-zykl3.ondigitalocean.app';
const local = 'http://localhost:5173';
const route = '#/connect-assistant';
const testPair = 'ABCD2345EFGH';
function attempt({hash = route, framed = false, origin = local, search = '',
                  hasOpener = true, openerFramed = false, callback = true, boot = true} = {}) {
  const events = {}, replies = [], timers = new Map(), paths = [];
  let ready = 0, clock = 0;
  const opener = {postMessage(data, target) {
    assert.equal(target, staging);
    replies.push(data);
  }};
  opener.top = openerFramed ? {} : opener;
  const location = {hash, pathname: '/', search, origin, protocol: new URL(origin).protocol};
  const history = {replaceState(_, __, path) { paths.push(path); }};
  const w = {
    opener: hasOpener ? opener : null, location, history,
    addEventListener(name, fn) { events[name] = fn; },
    removeEventListener(name) { delete events[name]; },
    setTimeout(fn, ms) { timers.set(ms, fn); return ms; },
    clearTimeout(id) { timers.delete(id); },
  };
  if (callback) w.kutePairReady = () => ready++;
  w.self = w;
  w.top = framed ? {} : w;
  vm.runInNewContext(source, {...w, window: w, Date: {now: () => clock}});
  if (boot) w.kuteStartPair?.();
  return {
    w, replies, timers, paths, ready: () => ready,
    expire() { clock = 300000; },
    closeOpener() { opener.closed = true; },
    send(overrides = {}) {
      events.message?.({source: opener, origin: staging, data: 'kute:pair:' + testPair, ...overrides});
    },
  };
}
for (const options of [{framed: true}, {hasOpener: false}, {openerFramed: true}, {origin: 'http://localhost:5174'},
    {origin: 'https://app.kutemoney.com'}, {search: '?pair=test'}, {hash: '#/usd'},
    {hash: route + '?pair=' + testPair}, {hash: route + '/other'}]) {
  const invalid = attempt(options);
  invalid.send();
  assert.deepEqual(invalid.replies, []);
  assert.equal(invalid.w.takeKutePair, undefined);
  assert.equal(invalid.w.kutePairApproved, undefined);
}
const upgrading = attempt({boot: false});
assert.equal(typeof upgrading.w.kuteStartPair, 'function');
assert.deepEqual(upgrading.replies, []);
assert.deepEqual(upgrading.paths, []); // reload keeps the non-secret route
const pending = attempt();
assert.deepEqual(pending.replies, ['kute:ready']);
assert.deepEqual(pending.paths, ['/#/home']);
pending.send({source: {}});
pending.send({origin: staging + '.invalid'});
pending.send({data: 'kute:pair:' + testPair + '!'});
pending.send({data: 'kute:pair:000000000000'});
pending.send({data: 'kute:approved'});
assert.equal(pending.w.takeKutePair, undefined);
assert.equal(pending.ready(), 0);
pending.send();
pending.send({data: 'kute:pair:ZZZZZZZZZZZZ'});
assert.equal(pending.ready(), 1);
assert.deepEqual(pending.replies, ['kute:ready']);
const take = pending.w.takeKutePair;
const approve = pending.w.kutePairApproved;
assert.equal(approve(testPair), false);
assert.equal(take(), testPair);
assert.equal(take(), null);
assert.equal(pending.w.takeKutePair, undefined);
assert.equal(pending.w.kutePairApproved('ZZZZZZZZZZZZ'), false);
assert.deepEqual(pending.replies, ['kute:ready', 'kute:received']);
assert.equal(approve(testPair), true);
assert.equal(approve(testPair), false);
assert.equal(pending.w.kutePairApproved, undefined);
assert.deepEqual(pending.replies, ['kute:ready', 'kute:received', 'kute:approved']);
const late = attempt();
late.timers.get(45000)();
late.send();
assert.equal(late.w.takeKutePair, undefined);
assert.equal(late.ready(), 0);
assert(!late.replies.includes('kute:received'));
const early = attempt({callback: false});
early.send();
assert.equal(early.w.takeKutePair(), testPair);
assert.deepEqual(early.replies, ['kute:ready', 'kute:received']);
early.closeOpener();
assert.equal(early.w.kutePairApproved(testPair), false);
const stale = attempt();
stale.send();
assert.equal(stale.w.takeKutePair(), testPair);
stale.expire();
assert.equal(stale.w.kutePairApproved(testPair), false);
stale.timers.get(300000)();
assert.equal(stale.w.kutePairApproved, undefined);
assert.deepEqual(stale.replies, ['kute:ready', 'kute:received']);
console.log('Verified staging tab pairing, exact sender, timeout and one-shot approval');

// Exercise the real bootstrap at both sides of a service worker update.
// Before a new worker takes over the wallet must leave the launch intact.
// After Flutter starts an update discovered during splash must wait.
const bootstrap = fs.readFileSync('web/flutter_bootstrap.js', 'utf8')
  .replace('{{flutter_js}}', '').replace('{{flutter_build_config}}', '')
  .replace('__KUTE_BUILD__', 'abc');
function bootWallet(currentBuild, {pair = true, latest = 'abc', origin = local} = {}) {
  const timers = new Map();
  const build = {mainJsPath:'main.dart.js'};
  const events = {}, calls = [];
  const worker = {scriptURL: local + '/sw.js?v=' + currentBuild};
  const sw = {
    controller: worker,
    addEventListener(type, cb) { events[type] = cb; },
    register() { return Promise.resolve({active: worker, addEventListener() {}}); },
  };
  const page = {
    isSecureContext: true,
    document: {head: {querySelectorAll: () => []},
      getElementById: () => ({}), addEventListener() {}},
    location: {origin, reload() { calls.push('reload'); }},
    sessionStorage: {getItem() {}, setItem() {}, removeItem() {}},
    navigator: {serviceWorker: sw},
    setTimeout(cb, ms) { timers.set(ms, cb); },
    fetch: async () => ({ok:true, text: async () => 'const BUILD = "' + latest + '"'}),
    console: {info() {}}, URL,
    _flutter: {buildConfig:{builds:[build]}, loader: {load() { calls.push('flutter'); }}},
  };
  if (pair) page.kuteStartPair = () => calls.push('start');
  vm.runInNewContext(bootstrap, {...page, window: page});
  return {events, calls, timers, build};
}
(async () => {
  const stale = bootWallet('def', {pair:false});
  assert.deepEqual(stale.calls, []);
  stale.timers.get(3500)();
  assert.equal(stale.build.mainJsPath, 'main.dart.js?v=abc');
  stale.events.controllerchange();
  assert.deepEqual(stale.calls, ['flutter']);
  const hosted = bootWallet('def', {pair:false, origin:'https://app.example'});
  assert.equal(hosted.timers.has(3500), false);
  hosted.timers.get(30000)();
  assert.equal(hosted.build.mainJsPath, 'main.dart.js');
  const current = bootWallet('abc', {pair:false});
  assert.equal(current.build.mainJsPath, 'main.dart.js');
  assert.deepEqual(current.calls, ['flutter']);
  const before = bootWallet('def');
  assert.equal(before.timers.has(30000), true);
  assert.deepEqual(before.calls, []);
  before.events.controllerchange();
  assert.deepEqual(before.calls, ['reload']);
  const after = bootWallet('abc', {latest:'def'});
  const normal = bootWallet('abc', {pair:false, latest:'def'});
  await new Promise(resolve => setImmediate(resolve));
  assert.deepEqual(after.calls, ['start', 'flutter']);
  assert.deepEqual(normal.calls, ['flutter', 'reload']);
  console.log('Verified staging launch survives PWA replacement and late updates');
})();
