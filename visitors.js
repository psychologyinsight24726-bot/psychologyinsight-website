// Shows the number of visitors in the footer. Each browser is counted once.
(async () => {
  const box = document.querySelector('footer .copy, footer .in');
  if (!box || navigator.webdriver) return;
  const get = (s, k) => { try { return window[s].getItem(k); } catch (e) { return null; } };
  const set = (s, k, v) => { try { window[s].setItem(k, v); return true; } catch (e) { return false; } };
  let n = Number(get('sessionStorage', 'pi-visitors'));
  try {
    if (!n) {
      // Count only if the browser can remember it was counted; otherwise just read the number.
      const isNew = !get('localStorage', 'pi-counted') && set('localStorage', 'pi-test', '1');
      const r = await fetch('/api/visitors', { method: isNew ? 'POST' : 'GET' });
      if (!r.ok) return;
      n = Number((await r.json()).visitors);
      if (isNew) { set('localStorage', 'pi-counted', '1'); localStorage.removeItem('pi-test'); }
      set('sessionStorage', 'pi-visitors', n);
    }
  } catch (e) { return; }
  if (!(n > 0)) return;
  const el = document.createElement('div');
  el.style.marginTop = '8px';
  el.innerHTML = '<b></b> ' + (n === 1 ? 'visitor' : 'visitors') + ' since January 2027';
  el.firstChild.textContent = n.toLocaleString('en');
  box.append(el);
})();
