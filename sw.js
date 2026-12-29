/* newest version when online, saved copy when not */
const C='verbiesta';
self.addEventListener('install',e=>{e.waitUntil(caches.open(C).then(c=>c.addAll(['app.html','manifest.json','icon-192.png'])));self.skipWaiting()});
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!==C).map(x=>caches.delete(x)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{const u=new URL(e.request.url);if(e.request.method!=='GET'||u.origin!==location.origin)return;
 e.respondWith(fetch(e.request).then(r=>{if(r.ok&&r.status===200){const k=r.clone();e.waitUntil(caches.open(C).then(c=>c.put(u.pathname,k)))}return r}).catch(()=>caches.match(u.pathname).then(m=>m||(e.request.mode==='navigate'?caches.match('app.html'):Response.error()))))});
