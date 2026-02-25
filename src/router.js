/**
 * Jednoduchý router – History API, bez závislosti na main.js.
 */

export function getRoute() {
  const path = window.location.pathname.replace(/\/$/, '') || '/';
  const match = path.match(/^\/product\/(.+)$/);
  if (match) return { name: 'product', id: decodeURIComponent(match[1]) };
  if (path === '/') return { name: 'feed' };
  return { name: 'feed' };
}

export function navigateTo(path) {
  if (window.location.pathname !== path) {
    window.history.pushState({}, '', path);
    window.dispatchEvent(new PopStateEvent('popstate'));
  }
}
