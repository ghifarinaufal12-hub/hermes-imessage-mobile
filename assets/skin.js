(function () {
  if (window.__hermesImsgSkinRegistered) return;
  window.__hermesImsgSkinRegistered = true;

  function register() {
    if (typeof window.registerHermesSkin !== 'function') return false;
    window.registerHermesSkin({
      name: 'iMessage',
      value: 'imessage',
      label: 'iMessage',
      colors: ['#007aff', '#e9e9eb', '#262629'],
      tokens: {
        '--accent': '#007aff',
        '--accent-hover': '#0066d6',
        '--accent-contrast': '#ffffff'
      }
    });
    return true;
  }

  if (!register()) {
    window.addEventListener('DOMContentLoaded', register, { once: true });
  }
})();
