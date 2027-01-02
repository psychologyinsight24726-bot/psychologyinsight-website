// Visitor counter shown in the footer of every page (see /visitors.js).
// Stores one number only: no names, IP addresses or page history.
// blobs.mjs is the @netlify/blobs library bundled into one file, so the site needs no build step.
import { getStore } from './blobs.mjs';

// Visitors from before this counter existed (e.g. the Google Analytics total). Added to what is shown.
const START = 0;
const BOT = /bot|crawl|spider|slurp|preview|headless|lighthouse|monitor|curl|wget|python/i;

const reply = (n, headers) =>
  new Response(JSON.stringify({ visitors: START + n }), { headers: { 'content-type': 'application/json', ...headers } });

export default async (req, context) => {
  // Previews keep their own number, so testing never changes the real one.
  const live = context?.deploy?.context === 'production';
  const store = getStore({ name: live ? 'visitors' : 'visitors-preview', consistency: 'strong' });
  const read = async () => {
    const r = await store.getWithMetadata('total', { type: 'json' });
    return { n: r?.data?.n ?? 0, etag: r?.etag };
  };

  if (req.method === 'GET' || BOT.test(req.headers.get('user-agent') || 'bot')) {
    return reply((await read()).n, req.method === 'GET'
      ? { 'cache-control': 'no-store', 'netlify-cdn-cache-control': 'public, max-age=300' }
      : { 'cache-control': 'no-store' });
  }

  // Conditional write: if someone else was counted in between, read again and retry.
  for (let i = 0; i < 8; i++) {
    const { n, etag } = await read();
    const { modified } = await store.setJSON('total', { n: n + 1 }, etag ? { onlyIfMatch: etag } : { onlyIfNew: true });
    if (modified) return reply(n + 1, { 'cache-control': 'no-store' });
    await new Promise(r => setTimeout(r, Math.random() * 60 * (i + 1)));
  }
  return new Response('busy', { status: 503 });
};

export const config = {
  path: '/api/visitors',
  method: ['GET', 'POST'],
  rateLimit: { windowLimit: 20, windowSize: 60, aggregateBy: ['ip', 'domain'] },
};
