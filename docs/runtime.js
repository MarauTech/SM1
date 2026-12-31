function runtime(capacity, draw, usable) {
  return capacity * (usable / 100) / draw;
}
if (typeof module !== 'undefined') module.exports = runtime;
if (typeof document !== 'undefined') {
  const el = key => document.getElementById(key);
  const format = n => Number(n.toFixed(1)) + ' h';
  function render() {
    const c = +el('capacity').value, d = +el('draw').value, u = +el('usable').value;
    const h = runtime(c,d,u);
    el('oc').textContent = c + ' mAh';
    el('od').textContent = d + ' mA';
    el('ou').textContent = u + '%';
    el('hours').textContent = el('end').textContent = format(h);
    el('half').textContent = format(h/2);
    el('charge').textContent = Math.round(c*u/100) + ' mAh usable';
  }
  document.addEventListener('input',render);
  render();
}
