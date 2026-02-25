/**
 * Feed page – Pinterest-like 2 sloupce, pouze obrázky, infinite scroll.
 */

import './FeedPage.css';
import { getFeed } from '../services/api.js';
import {
  getState,
  setFeedItems,
  appendFeedItems,
  setFeedCursor,
  setFeedLoading,
  setFeedHasMore,
  resetFeed,
} from '../state/store.js';
import { createFeedCard } from '../components/FeedCard.js';

const SCROLL_THRESHOLD = 400;

let scrollObserver = null;
let sentinelEl = null;

/** Fisher–Yates shuffle in place. Used only for the first batch on page load. */
function shuffleArray(arr) {
  for (let i = arr.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

function addSentinel(container, onReach) {
  if (sentinelEl && sentinelEl.parentNode) sentinelEl.remove();
  sentinelEl = document.createElement('div');
  sentinelEl.className = 'feed-sentinel';
  sentinelEl.setAttribute('aria-hidden', 'true');
  container.appendChild(sentinelEl);

  if (scrollObserver) scrollObserver.disconnect();
  scrollObserver = new IntersectionObserver(
    (entries) => {
      const [entry] = entries;
      if (entry?.isIntersecting) onReach();
    },
    { root: null, rootMargin: `${SCROLL_THRESHOLD}px 0px 0px 0px`, threshold: 0 }
  );
  scrollObserver.observe(sentinelEl);
}

/**
 * Appends the next page to the feed. Does NOT shuffle; order stays stable.
 */
async function loadMore() {
  const state = getState();
  if (state.feedLoading || !state.feedHasMore) return;

  setFeedLoading(true);
  const loadingEl = document.createElement('div');
  loadingEl.className = 'feed-loading';
  loadingEl.textContent = 'Načítám…';
  const grid = document.querySelector('.feed-grid');
  if (grid?.parentElement) grid.parentElement.appendChild(loadingEl);

  try {
    const { items, nextCursor } = await getFeed(state.feedCursor);
    appendFeedItems(items);
    setFeedCursor(nextCursor);
    setFeedHasMore(!!nextCursor);

    const container = document.querySelector('.feed-page');
    if (container) {
      const g = container.querySelector('.feed-grid');
      items.forEach((item) => g?.appendChild(createFeedCard(item)));
      if (loadingEl.parentNode) loadingEl.remove();
      if (sentinelEl?.parentNode) {
        sentinelEl.remove();
        container.appendChild(sentinelEl);
      }
    }
  } catch (err) {
    if (loadingEl.parentNode) loadingEl.remove();
    console.error(err);
  } finally {
    setFeedLoading(false);
  }
}

/**
 * Renders the feed page.
 * - Initial load / full refresh: fetch first page, shuffle once, store in state, render.
 * - Re-mount (e.g. back from product): re-render existing state only; no reset, no reshuffle.
 */
export function renderFeedPage(container) {
  const state = getState();
  const existingItems = state.feedItems;

  container.innerHTML = '';
  container.className = 'feed-page';

  const gridWrap = document.createElement('div');
  gridWrap.className = 'feed-grid-wrap';
  container.appendChild(gridWrap);

  const grid = document.createElement('div');
  grid.className = 'feed-grid';
  gridWrap.appendChild(grid);

  if (existingItems.length > 0) {
    existingItems.forEach((item) => grid.appendChild(createFeedCard(item)));
    addSentinel(container, loadMore);
    return;
  }

  resetFeed();
  setFeedLoading(true);
  getFeed(null)
    .then(({ items, nextCursor }) => {
      shuffleArray(items);
      setFeedItems(items);
      setFeedCursor(nextCursor);
      setFeedHasMore(!!nextCursor);
      setFeedLoading(false);

      items.forEach((item) => grid.appendChild(createFeedCard(item)));

      addSentinel(container, loadMore);
    })
    .catch((err) => {
      setFeedLoading(false);
      grid.innerHTML = '<p class="feed-error">Nepodařilo se načíst feed.</p>';
      console.error(err);
    });
}
