// Bundle the official modular SDK locally. No CDN scripts, service account,
// Firebase CLI token or private key may be included in a web build.
import {build} from 'esbuild';
import {readFileSync,writeFileSync} from 'node:fs';
import {join,resolve} from 'node:path';
import {fileURLToPath} from 'node:url';
import {execFileSync} from 'node:child_process';

const root = process.argv[2] ? resolve(process.argv[2]) : fileURLToPath(new URL('../../build/web/', import.meta.url));
const index = join(root,'index.html');
let html=readFileSync(index,'utf8');
const marker='<script src="connector_pair.js"></script>';
if(!html.includes(marker) || html.includes('kute_push.js') || !readFileSync(join(root,'sw.js'),'utf8').includes('__KUTE_BUILD__')) {
  throw Error('Run once, on a fresh wallet build, before web_pwa_stamp.dart');
}
const projectId='rexmo-eca90', appId='1:645567219008:web:a7f5a17104f01b7c4aa6a5';
const messagingSenderId='645567219008';
// Public Web Push certificate only. The private key stays in Firebase.
const vapidKey='BOcUmdOlu76FhO4rThq5MUjLj3oa-K7oRXRfy_lcQaHHhOjJ9GYf0F2lnoy8GQo_TpdKImAiox1sGiTxREFPmV0';
let apiKey=process.env.KUTE_FIREBASE_WEB_API_KEY;
if(!apiKey) {
  let config;
  try {
    const raw=execFileSync('firebase',['apps:sdkconfig','WEB',appId,'--project',projectId,'--json','--non-interactive'],{encoding:'utf8',stdio:['ignore','pipe','ignore'],timeout:30000});
    config = JSON.parse(raw).result.sdkConfig;
  } catch {
    throw Error('Set KUTE_FIREBASE_WEB_API_KEY to the public Kute web app API key or use an authenticated Firebase CLI.');
  }
  if(config?.projectId!==projectId || config.appId!==appId) throw Error('Unexpected Firebase web app');
  apiKey=config.apiKey;
}
if(!/^AIza[\w-]{35}$/.test(apiKey)||Buffer.from(vapidKey,'base64url').length!==65) throw Error('Invalid public Firebase configuration');
await build({
  entryPoints:[fileURLToPath(new URL('register.mjs',import.meta.url))],
  bundle:true,format:'iife',platform:'browser',target:'es2020',minify:true,
  outfile:join(root,'kute_push.js'),define:{KUTE_PUSH_CONFIG:JSON.stringify({apiKey,projectId,appId,messagingSenderId}),KUTE_PUSH_PUBLIC_KEY:JSON.stringify(vapidKey)}
});
html=html.replace(marker,marker+'\n  <script src="kute_push.js" defer></script>');
if(!html.includes("connect-src 'self'")) throw Error('Missing wallet policy');
html=html.replace("connect-src 'self'", "connect-src 'self' https://firebaseinstallations.googleapis.com https://fcmregistrations.googleapis.com");
writeFileSync(index,html);
