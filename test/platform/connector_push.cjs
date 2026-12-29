const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const source = fs.readFileSync('web/sw.js', 'utf8');
const register = fs.readFileSync('tool/web_push/register.mjs','utf8').replace(/^import .*;$/gm,'');
const scope = 'https://app.kutemoney.com/';
const signals = [], shown = [], opened = [];
let tabs = [];
const tab = {
  url: scope+'#/home', visibilityState:'visible', focused:true,
  postMessage: m => signals.push(m.type),
  focus: async () => { tab.focused = true; },
};
function worker(stamped = true, origin = scope) {
  const listeners = {};
  const self = {
    location:new URL('sw.js?v=abc',origin),
    registration:{scope:origin,showNotification:async (title, options) => shown.push({title,...options})},
    clients:{matchAll:async () => tabs, openWindow:async url => opened.push(url)},
    addEventListener:(name,f) => {listeners[name] = f},
  };
  vm.runInNewContext(stamped ? source.replace('__KUTE_BUILD__','abc') : source,{self,URL});
  return async function dispatch(name, fields) {
    let completion;
    listeners[name]({...fields,waitUntil: promise => {completion = promise}});
    await completion;
  };
}
const deliver = worker();
const valid = {type:'mcp_wallet_view',expires:String(Date.now()+60000),url:'https://bad.example/',amount:'123'};
const event = data => ({data:{json:()=>({data})}});
let closed = 0;
const click = n => deliver('notificationclick',{notification:{...n,close:()=>closed++}});

async function testWorker() {
  await worker(false)('push',event(valid));
  await worker(true, 'https://app.kutewallet.com/')('push',event(valid));
  await deliver('push',{data:{json(){throw Error('invalid')}}});
  for (const data of [{...valid,type:'pay'}, {...valid,expires:'NaN'}, {...valid,expires:'100'}]) {
    await deliver('push',event(data));
  }
  assert.equal(shown.length,0);
  await deliver('push',event(valid));
  assert.equal(shown.length,1);
  assert.equal(shown[0].body,'A request is ready in Kute.');
  assert.equal(shown[0].silent,false);
  assert(!JSON.stringify(shown[0]).includes('bad.example'));
  assert.deepEqual(Object.keys(shown[0].data).sort(),['inbox','until']);
  await click({...shown[0],data:{...shown[0].data,url:valid.url}});
  assert.deepEqual(opened,[scope+'#/ai-inbox']);
  tabs = [tab];
  await deliver('push',event({...valid,type:'mcp_demo_review'}));
  assert.equal(shown[1].silent,true);
  assert.deepEqual(signals,['kute-inbox-refresh']);
  tab.focused = false;
  await click(shown[1]);
  assert(tab.focused);
  assert.deepEqual(signals,['kute-inbox-refresh','kute-inbox-open']);
  await click({...shown[1],data:{inbox:true,until:100}});
  assert.equal(signals.length,2);
  assert.equal(opened.length,1);
  assert.equal(closed,3);
}
async function testPermission() {
  let prompts = 0, registrations = 0;
  const reg = {scope,active:{scriptURL:scope+'sw.js?v=abc'}};
  const Notification = {permission:'default',requestPermission:async()=>{ prompts++; return Notification.permission; }};
  const window = {isSecureContext:true,Notification,PushManager:{}};
  const sandbox = {window,Notification,navigator:{serviceWorker:{ready:Promise.resolve(reg)}},
    URL,document:{baseURI:scope}, KUTE_PUSH_CONFIG:{},KUTE_PUSH_PUBLIC_KEY:'public',
    isSupported:async()=>true,initializeApp:()=>({}),getMessaging:()=>({}),
    getToken:async (_,options)=>{
      registrations++;
      assert.equal(options.serviceWorkerRegistration,reg);
      assert.equal(options.vapidKey,'public');
      return 'sample';
    }};
  window.top = {};
  vm.runInNewContext(register,sandbox);
  assert.equal(window.kuteRequestPush,undefined);
  window.top = window;
  vm.runInNewContext(register,sandbox);
  assert.equal(prompts,0);
  assert.equal(await window.kuteRequestPush(),null);
  assert.equal(prompts,1);
  assert.equal(registrations,0);
  Notification.permission='granted';
  assert.equal(await window.kuteRequestPush(),'sample');
  reg.active.scriptURL=scope+'other.js';
  assert.equal(await window.kuteRequestPush(),null);
  assert.equal(registrations,1);
}
testWorker().then(testPermission).then(()=>console.log('Web Push delivery, opt-in and safe notification clicks verified'));
