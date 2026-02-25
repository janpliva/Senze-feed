/**
 * Jednoduchý state – pouze to, co sdílí více částí aplikace.
 * Připraveno na rozšíření (auth, preference, atd.).
 */

const state = {
  feedCursor: null,
  feedItems: [],
  feedLoading: false,
  feedHasMore: true,
};

export function getState() {
  return state;
}

export function setFeedCursor(cursor) {
  state.feedCursor = cursor;
}

export function appendFeedItems(items) {
  state.feedItems.push(...items);
}

export function setFeedItems(items) {
  state.feedItems.length = 0;
  state.feedItems.push(...items);
}

export function setFeedLoading(loading) {
  state.feedLoading = loading;
}

export function setFeedHasMore(hasMore) {
  state.feedHasMore = hasMore;
}

export function resetFeed() {
  state.feedCursor = null;
  state.feedItems = [];
  state.feedLoading = false;
  state.feedHasMore = true;
}
