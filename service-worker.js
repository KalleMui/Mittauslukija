const CACHE_NAME = 'mittauslukija-v1';
const SHELL_FILES = [
  './index.html',
  './manifest.json',
  './icon-192.png',
  './icon-512.png'
];

self.addEventListener('install', event => {
  event.waitUntil(
    caches.open(CACHE_NAME).then(cache => cache.addAll(SHELL_FILES))
  );
  self.skipWaiting();
});

self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys().then(keys =>
      Promise.all(keys.filter(k => k !== CACHE_NAME).map(k => caches.delete(k)))
    )
  );
  self.clients.claim();
});

// Sovelluksen kuori (HTML/CSS/JS/kuvakkeet) tarjoillaan välimuistista, jos verkko ei toimi.
// Huom: itse tekoäly- ja säähaut vaativat aina internetyhteyden, koska ne kutsuvat
// ulkoisia rajapintoja (Anthropic, Ilmatieteenlaitos) - näitä ei välimuisteta.
self.addEventListener('fetch', event => {
  const url = new URL(event.request.url);
  const isExternal = url.origin !== self.location.origin;
  if (isExternal) return; // ei kosketa ulkoisia API-kutsuja

  event.respondWith(
    caches.match(event.request).then(cached => {
      if (cached) return cached;
      return fetch(event.request).then(response => {
        const copy = response.clone();
        caches.open(CACHE_NAME).then(cache => cache.put(event.request, copy));
        return response;
      }).catch(() => cached);
    })
  );
});
