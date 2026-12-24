import {setupNodes, resetToCategory} from './nodes.js';
import {setupSearch, reloadFuse} from './search.js';
import {getQueryParam} from './util.js';

const SEARCH_KEYS = [
  {name: 'title', weight: 0.5},
  {name: 'category.name', weight: 1},
  {name: 'category.id', weight: 0.8},
];

const searchFileForLocale = (locale) =>
  locale === 'en' ? './search_index.json' : `./search_index.${locale}.json`;

document.addEventListener('DOMContentLoaded', async () => {
  setupNodes();

  const locale = getQueryParam('locale') || document.documentElement.dataset.locale || 'en';
  await setupSearch('search', 'search-results', searchFileForLocale(locale), resetToCategory, 20, SEARCH_KEYS);

  const select = document.getElementById('locale-select');
  if (!select) return;

  try {
    const locales = await fetch('./locales.json').then((r) => r.json());
    locales.forEach((l) => {
      const opt = document.createElement('option');
      opt.value = l;
      opt.textContent = l;
      opt.selected = l === locale;
      select.appendChild(opt);
    });
    select.style.display = locales.length > 1 ? '' : 'none';
  } catch {
    select.style.display = 'none';
    return;
  }

  select.addEventListener('change', async () => {
    const newLocale = select.value;
    const url = new URL(window.location.href);
    if (newLocale === 'en') {
      url.searchParams.delete('locale');
    } else {
      url.searchParams.set('locale', newLocale);
    }
    history.replaceState(null, '', url.toString());
    await reloadFuse(searchFileForLocale(newLocale), SEARCH_KEYS);
  });
});
