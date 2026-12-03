

const get = id => document.getElementById(id);
const columns = {
  songs: ['Title','Artist','Album','Release date','Producers'], artists: ['ID','Artist','Genre'],
  albums: ['Album','Artist','Release date'], producers: ['ID','Producer','Specialty']
};
async function read(path) {
  const response = await fetch('/api/' + path);
  if (!response.ok) throw Error('Unable to load records. Refresh to retry.');
  return response.json();
}
let request = 0;
async function render() {
  const current = ++request;
  const hash = location.hash.slice(1);
  const view = Object.hasOwn(columns,hash) ? hash : 'songs';
  for (const link of document.querySelectorAll('nav a')) {
    if (link.hash === '#' + view) link.setAttribute('aria-current','page');
    else link.removeAttribute('aria-current');
  }
  get('heading').textContent = view[0].toUpperCase()+view.slice(1);
  get('filters').hidden = view !== 'songs';
  const header = document.createElement('tr');
  for (const name of columns[view]) {
    const cell = document.createElement('th');
    cell.scope = 'col';
    cell.textContent = name;
    header.append(cell);
  }
  document.querySelector('thead').replaceChildren(header);
  const body = document.querySelector('tbody');
  body.replaceChildren();
  get('status').textContent = 'Loading…';
  try {
    const params = new URLSearchParams({title:get('title').value,artist:get('artist').value});
    const rows = await read(view === 'songs' ? view+'?'+params : view);
    if (current !== request) return;
    for (const row of rows) {
      const tr = body.insertRow();
      for (const name of columns[view]) tr.insertCell().textContent = row[name] ?? '—';
    }
    get('status').textContent = rows.length ? rows.length+' '+(rows.length===1 ? view.slice(0,-1) : view) : 'No matching records.';
  } catch (error) { if (current === request) get('status').textContent = error.message; }
}
read('artists').then(rows => {
  for (const row of rows) get('artist').add(new Option(row.Artist ?? 'Artist #'+row.ID,row.ID));
}).catch(() => { get('artist').options[0].text = 'Filter unavailable'; get('artist').disabled = true; });
window.addEventListener('hashchange',render);
get('title').addEventListener('input',render);
get('artist').addEventListener('change',render);
render();
