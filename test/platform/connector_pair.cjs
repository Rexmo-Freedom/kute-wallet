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
