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
