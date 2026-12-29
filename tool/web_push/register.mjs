import {initializeApp} from '@firebase/app';
import {getMessaging,getToken,isSupported} from '@firebase/messaging';

// All registration work starts after an explicit gesture in Connected AIs.
// Use the stamped Kute worker. A second worker could replace offline support.
if (window.top === window && window.isSecureContext && 'Notification' in window &&
    'serviceWorker' in navigator && 'PushManager' in window) {
  let client;
  window.kuteRequestPush = async () => {
    if (Notification.permission !== 'granted' &&
        await Notification.requestPermission() !== 'granted') return null;
    if (!await isSupported()) return null;
    const reg=await navigator.serviceWorker.ready;
    const url=new URL('sw.js',document.baseURI);
    if (!reg.active || reg.active.scriptURL.split('?')[0] !== url.href ||
        reg.scope !== new URL('.',url).href) return null;
    client ??= getMessaging(initializeApp(KUTE_PUSH_CONFIG,'wallet-inbox'));
    return await getToken(client,{vapidKey:KUTE_PUSH_PUBLIC_KEY,serviceWorkerRegistration:reg});
  };
}
