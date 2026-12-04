import fs from 'node:fs';

const data = JSON.parse(fs.readFileSync(new URL('./models.json', import.meta.url), 'utf8'));
const cols = ['model', 'rating', 'assessed', 'input', 'output', 'cacheRead', 'cacheWrite'];
const headers = ['Model', 'Rating', 'Assessed', 'Input', 'Output', 'Cache read', 'Cache write'];

function esc(s) {
  return String(s ?? '').replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
}

const json = JSON.stringify(data);
const html = `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Model Notes</title>
<style>
body { font-family: system-ui, sans-serif; margin: 2rem; }
table { border-collapse: collapse; width: 100%; }
th, td { border: 1px solid #ccc; padding: 6px 10px; }
th { cursor: pointer; background: #f2f2f2; user-select: none; }
th:hover { background: #e0e0e0; }
tr:nth-child(even) { background: #fafafa; }
#status { color: #666; }
.meta { color: #444; margin-bottom: 1rem; }
</style>
</head>
<body>
<h1>Model Notes</h1>
<p class="meta">Click a column header to sort. Source of truth: <a href="models.json">models.json</a> (this file is generated; edit <code>models.json</code> then run <code>node render-model-notes.mjs</code>). <span id="status"></span></p>
<table id="models">
<thead>
<tr>${headers.map((h,i)=>`<th data-key="${cols[i]}">${h}</th>`).join('')}</tr>
</thead>
<tbody></tbody>
</table>
<script>
(function(){
  const DATA = ${json};
  const status = document.getElementById('status');
  const table = document.getElementById('models');
  const tbody = table.tBodies[0];
  const cols = ${JSON.stringify(cols)};
  let rows = (DATA.models || []).slice();
  status.textContent = 'Last updated: ' + (DATA.lastUpdated || 'unknown');
  function render() {
    tbody.innerHTML = rows.map(r => '<tr>' + cols.map(c => '<td>' + String(r[c] ?? '').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;') + '</td>').join('') + '</tr>').join('');
  }
  render();
  Array.from(table.tHead.rows[0].cells).forEach((th, idx) => {
    th.addEventListener('click', () => {
      const asc = th.dataset.asc !== 'true';
      th.dataset.asc = asc;
      const key = cols[idx];
      rows.sort((a,b) => {
        const x = String(a[key] ?? ''), y = String(b[key] ?? '');
        return asc ? x.localeCompare(y, undefined, {numeric:true}) : y.localeCompare(x, undefined, {numeric:true});
      });
      render();
    });
  });
})();
</script>
</body>
</html>
`;
fs.writeFileSync(new URL('./MODEL-NOTES.html', import.meta.url), html, 'utf8');
console.log('rendered MODEL-NOTES.html from models.json');
