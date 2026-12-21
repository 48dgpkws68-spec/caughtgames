// The outcome of a round never depends on the 3D view. guard(world) wraps every method of a world object: if an
// animation throws or rejects, the error is logged and the game flow simply goes on, so a visual glitch can never
// keep a stake or leave the buttons locked.
export function guard(world, name = 'world') {
  const warn = (k, err) => { console.warn(name + '.' + String(k) + ' animation failed, the round goes on', err); };
  const cache = new Map();
  return new Proxy(world, {
    get(target, k) {
      const v = target[k];
      if (typeof v !== 'function') return v;
      const hit = cache.get(k); if (hit && hit.v === v) return hit.f;
      const f = (...args) => {
        try { const r = v.apply(target, args); return r && typeof r.then === 'function' ? r.then((x) => x, (err) => warn(k, err)) : r; }
        catch (err) { warn(k, err); }
      };
      cache.set(k, { v, f }); return f;
    },
  });
}
