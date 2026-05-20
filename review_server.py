"""
Review Server - Load output JSON, preview fields, push approved records to ToolTranslation.
Usage: py -3 review_server.py --json <path_to_output.json>
"""
import argparse
import json
import sys
import os
from datetime import datetime
from flask import Flask, render_template_string, request, jsonify
import psycopg2
import psycopg2.extras
import uuid

# --- Config ---
DB_URL = "postgresql://postgres:8989@localhost:5432/new_db"
LOCALE = "en"

app = Flask(__name__)
RECORDS = []  # loaded from JSON


def load_output_json(path):
    """Load output JSON and extract records with non-empty content fields."""
    with open(path, "r", encoding="utf-8") as f:
        data = json.load(f)
    raw = data.get("records", data.get("data", data if isinstance(data, list) else []))
    results = []
    for r in raw:
        results.append({
            "id": r.get("id"),
            "name": r.get("name", ""),
            "shortDescription": r.get("shortdescrip", r.get("shortDescription", "")),
            "whatis": r.get("whatis", r.get("whatIs", r.get("WhatIs", ""))),
            "description": r.get("descrip", r.get("description", "")),
            "howtouse": r.get("howtouse", r.get("howToUse", "")),
        })
    return results


def get_db():
    return psycopg2.connect(DB_URL)


def find_tool_by_name(cur, name):
    """Find Tool by exact name match (case-insensitive)."""
    cur.execute('SELECT id, name FROM "Tool" WHERE LOWER(name) = LOWER(%s) LIMIT 1', (name.strip(),))
    return cur.fetchone()


def check_translation_exists(cur, tool_id, locale):
    """Check if ToolTranslation already exists."""
    cur.execute('SELECT id FROM "ToolTranslation" WHERE "toolId" = %s AND locale = %s', (tool_id, locale))
    return cur.fetchone()


HTML_TEMPLATE = """
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SEO Output Review</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:'Inter',sans-serif;background:#0f1117;color:#e1e4ea;min-height:100vh}
.header{background:linear-gradient(135deg,#1a1d29 0%,#252a3a 100%);border-bottom:1px solid rgba(99,102,241,.2);padding:20px 32px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:100;backdrop-filter:blur(12px)}
.header h1{font-size:22px;font-weight:700;background:linear-gradient(135deg,#818cf8,#a78bfa);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
.stats{display:flex;gap:16px}
.stat{background:rgba(99,102,241,.1);border:1px solid rgba(99,102,241,.2);border-radius:8px;padding:8px 16px;font-size:13px}
.stat b{color:#818cf8}
.container{max-width:1200px;margin:0 auto;padding:24px}
.controls{display:flex;gap:12px;margin-bottom:24px;flex-wrap:wrap}
.btn{padding:8px 18px;border-radius:8px;border:1px solid rgba(99,102,241,.3);background:rgba(99,102,241,.1);color:#a5b4fc;cursor:pointer;font-size:13px;font-family:inherit;transition:all .2s}
.btn:hover{background:rgba(99,102,241,.25);border-color:#818cf8}
.btn.active{background:rgba(99,102,241,.3);border-color:#818cf8;color:#fff}
.btn-push{background:linear-gradient(135deg,#059669,#10b981);border:none;color:#fff;font-weight:600}
.btn-push:hover{background:linear-gradient(135deg,#047857,#059669)}
.btn-push:disabled{opacity:.4;cursor:not-allowed}
.btn-select-all{background:rgba(234,179,8,.1);border-color:rgba(234,179,8,.3);color:#fbbf24}
.search{flex:1;min-width:200px;padding:8px 16px;border-radius:8px;border:1px solid rgba(99,102,241,.2);background:rgba(15,17,23,.6);color:#e1e4ea;font-size:14px;font-family:inherit}
.search:focus{outline:none;border-color:#818cf8}
.card{background:linear-gradient(135deg,#1a1d29,#1f2233);border:1px solid rgba(99,102,241,.12);border-radius:12px;margin-bottom:16px;overflow:hidden;transition:all .3s}
.card:hover{border-color:rgba(99,102,241,.3);box-shadow:0 4px 24px rgba(99,102,241,.08)}
.card.selected{border-color:#10b981;box-shadow:0 0 0 1px #10b981}
.card-header{display:flex;align-items:center;gap:12px;padding:16px 20px;border-bottom:1px solid rgba(99,102,241,.08);cursor:pointer}
.card-header input[type=checkbox]{width:18px;height:18px;accent-color:#10b981;cursor:pointer}
.card-name{font-size:16px;font-weight:600;color:#e1e4ea;flex:1}
.card-id{font-size:12px;color:#6b7280;background:rgba(99,102,241,.08);padding:2px 8px;border-radius:4px}
.badge{font-size:11px;padding:3px 10px;border-radius:12px;font-weight:500}
.badge-found{background:rgba(16,185,129,.15);color:#34d399}
.badge-missing{background:rgba(239,68,68,.15);color:#f87171}
.badge-exists{background:rgba(234,179,8,.15);color:#fbbf24}
.badge-empty{background:rgba(107,114,128,.15);color:#9ca3af}
.card-body{padding:20px;display:none}
.card.open .card-body{display:block}
.field{margin-bottom:16px}
.field-label{font-size:11px;font-weight:600;text-transform:uppercase;letter-spacing:.5px;color:#818cf8;margin-bottom:6px}
.field-value{font-size:14px;line-height:1.6;color:#c8cdd6;background:rgba(15,17,23,.5);border-radius:8px;padding:12px 16px;border:1px solid rgba(99,102,241,.08);white-space:pre-wrap;max-height:300px;overflow-y:auto}
.field-value:empty::after{content:'(empty)';color:#4b5563;font-style:italic}
.toast{position:fixed;bottom:24px;right:24px;padding:14px 24px;border-radius:10px;font-size:14px;font-weight:500;z-index:999;transform:translateY(100px);opacity:0;transition:all .3s}
.toast.show{transform:translateY(0);opacity:1}
.toast.success{background:#059669;color:#fff}
.toast.error{background:#dc2626;color:#fff}
.toast.info{background:#2563eb;color:#fff}
.progress-bar{position:fixed;top:0;left:0;height:3px;background:linear-gradient(90deg,#818cf8,#a78bfa);z-index:200;transition:width .3s;display:none}
.empty-state{text-align:center;padding:60px;color:#6b7280}
#bulkStatus{margin-left:auto;font-size:13px;color:#9ca3af}
</style>
</head>
<body>
<div class="progress-bar" id="progressBar"></div>
<div class="header">
  <h1>🔍 SEO Output Review</h1>
  <div class="stats">
    <div class="stat">Total: <b id="totalCount">0</b></div>
    <div class="stat">Has Content: <b id="contentCount">0</b></div>
    <div class="stat">Found in DB: <b id="foundCount">0</b></div>
    <div class="stat">Selected: <b id="selectedCount">0</b></div>
  </div>
</div>
<div class="container">
  <div class="controls">
    <input class="search" id="searchBox" placeholder="Search by tool name..." oninput="filterCards()">
    <button class="btn" onclick="filterBy('all')">All</button>
    <button class="btn" onclick="filterBy('content')">Has Content</button>
    <button class="btn" onclick="filterBy('found')">Found in DB</button>
    <button class="btn" onclick="filterBy('missing')">Not in DB</button>
    <button class="btn btn-select-all" onclick="toggleSelectAll()">Select All Visible</button>
    <button class="btn btn-push" id="pushBtn" onclick="pushSelected()" disabled>Push Selected to DB</button>
    <span id="bulkStatus"></span>
  </div>
  <div id="cardContainer"></div>
</div>
<div class="toast" id="toast"></div>

<script>
let records = [];
let toolMap = {};  // name -> {toolId, exists, toolName}
let selectedIds = new Set();
let currentFilter = 'all';

async function init() {
  const resp = await fetch('/api/records');
  const data = await resp.json();
  records = data.records;
  toolMap = data.tool_map;
  renderCards();
  updateStats();
}

function hasContent(r) {
  return !!(r.shortDescription || r.whatis || r.description || r.howtouse);
}

function renderCards() {
  const container = document.getElementById('cardContainer');
  const search = document.getElementById('searchBox').value.toLowerCase();
  let html = '';
  let visible = 0;
  
  records.forEach((r, i) => {
    const info = toolMap[r.name.toLowerCase().trim()] || {};
    const found = !!info.toolId;
    const exists = !!info.exists;
    const content = hasContent(r);
    
    // Filter
    if (currentFilter === 'content' && !content) return;
    if (currentFilter === 'found' && !found) return;
    if (currentFilter === 'missing' && found) return;
    if (search && !r.name.toLowerCase().includes(search)) return;
    
    visible++;
    const sel = selectedIds.has(i) ? 'selected' : '';
    
    html += `<div class="card ${sel}" id="card-${i}" data-idx="${i}">
      <div class="card-header" onclick="toggleCard(${i})">
        <input type="checkbox" ${sel?'checked':''} onclick="event.stopPropagation();toggleSelect(${i},this.checked)">
        <span class="card-name">${escHtml(r.name)}</span>
        <span class="card-id">#${r.id||i}</span>
        ${content ? '' : '<span class="badge badge-empty">No Content</span>'}
        ${found ? (exists ? '<span class="badge badge-exists">Translation Exists</span>' : '<span class="badge badge-found">Tool Found</span>') : '<span class="badge badge-missing">Not in DB</span>'}
      </div>
      <div class="card-body">
        <div class="field"><div class="field-label">Short Description</div><div class="field-value">${escHtml(r.shortDescription)}</div></div>
        <div class="field"><div class="field-label">What Is</div><div class="field-value">${escHtml(r.whatis)}</div></div>
        <div class="field"><div class="field-label">Description</div><div class="field-value">${escHtml(r.description)}</div></div>
        <div class="field"><div class="field-label">How To Use</div><div class="field-value">${escHtml(r.howtouse)}</div></div>
        ${found ? `<button class="btn btn-push" style="margin-top:8px" onclick="event.stopPropagation();pushOne(${i})">Push "${escHtml(r.name)}" to DB</button>` : ''}
      </div>
    </div>`;
  });
  
  container.innerHTML = html || '<div class="empty-state">No records match the current filter.</div>';
}

function escHtml(s) {
  if (!s) return '';
  return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}

function toggleCard(i) {
  document.getElementById('card-'+i).classList.toggle('open');
}

function toggleSelect(i, checked) {
  if (checked) selectedIds.add(i); else selectedIds.delete(i);
  document.getElementById('card-'+i).classList.toggle('selected', checked);
  updateStats();
}

function toggleSelectAll() {
  const cards = document.querySelectorAll('.card');
  const allSelected = [...cards].every(c => selectedIds.has(+c.dataset.idx));
  cards.forEach(c => {
    const idx = +c.dataset.idx;
    if (allSelected) { selectedIds.delete(idx); c.classList.remove('selected'); c.querySelector('input').checked=false; }
    else { selectedIds.add(idx); c.classList.add('selected'); c.querySelector('input').checked=true; }
  });
  updateStats();
}

function filterBy(f) {
  currentFilter = f;
  document.querySelectorAll('.controls .btn').forEach(b => b.classList.remove('active'));
  event.target.classList.add('active');
  renderCards();
}

function filterCards() { renderCards(); }

function updateStats() {
  document.getElementById('totalCount').textContent = records.length;
  document.getElementById('contentCount').textContent = records.filter(hasContent).length;
  document.getElementById('foundCount').textContent = Object.values(toolMap).filter(v=>v.toolId).length;
  document.getElementById('selectedCount').textContent = selectedIds.size;
  document.getElementById('pushBtn').disabled = selectedIds.size === 0;
}

async function pushOne(idx) {
  const r = records[idx];
  showToast('Pushing ' + r.name + '...', 'info');
  try {
    const resp = await fetch('/api/push', {
      method: 'POST', headers: {'Content-Type':'application/json'},
      body: JSON.stringify({indices: [idx]})
    });
    const data = await resp.json();
    if (data.results[0].ok) {
      showToast('✓ ' + r.name + ' pushed successfully!', 'success');
      // refresh tool map
      const info = toolMap[r.name.toLowerCase().trim()];
      if (info) info.exists = true;
      renderCards();
    } else {
      showToast('✗ ' + r.name + ': ' + data.results[0].error, 'error');
    }
  } catch(e) { showToast('Error: '+e.message,'error'); }
}

async function pushSelected() {
  const indices = [...selectedIds];
  if (!indices.length) return;
  if (!confirm('Push ' + indices.length + ' records to ToolTranslation?')) return;
  
  const bar = document.getElementById('progressBar');
  bar.style.display = 'block';
  bar.style.width = '10%';
  document.getElementById('bulkStatus').textContent = 'Pushing...';
  
  try {
    const resp = await fetch('/api/push', {
      method: 'POST', headers: {'Content-Type':'application/json'},
      body: JSON.stringify({indices})
    });
    bar.style.width = '90%';
    const data = await resp.json();
    const ok = data.results.filter(r=>r.ok).length;
    const fail = data.results.filter(r=>!r.ok).length;
    
    showToast(`Done: ${ok} pushed, ${fail} failed`, ok>0?'success':'error');
    document.getElementById('bulkStatus').textContent = `Last push: ${ok} ok, ${fail} failed`;
    
    // refresh
    const resp2 = await fetch('/api/records');
    const d2 = await resp2.json();
    toolMap = d2.tool_map;
    selectedIds.clear();
    renderCards();
    updateStats();
  } catch(e) { showToast('Error: '+e.message,'error'); }
  
  bar.style.width = '100%';
  setTimeout(()=>{bar.style.display='none';bar.style.width='0'},500);
}

function showToast(msg, type) {
  const t = document.getElementById('toast');
  t.textContent = msg;
  t.className = 'toast ' + type + ' show';
  setTimeout(()=>t.classList.remove('show'), 4000);
}

init();
</script>
</body>
</html>
"""


@app.route("/")
def index():
    return render_template_string(HTML_TEMPLATE)


@app.route("/api/records")
def api_records():
    """Return all records + tool mapping info."""
    conn = get_db()
    cur = conn.cursor()
    tool_map = {}
    for r in RECORDS:
        key = r["name"].lower().strip()
        if key in tool_map:
            continue
        tool_row = find_tool_by_name(cur, r["name"])
        if tool_row:
            tool_id = tool_row[0]
            existing = check_translation_exists(cur, tool_id, LOCALE)
            tool_map[key] = {
                "toolId": tool_id,
                "toolName": tool_row[1],
                "exists": existing is not None,
            }
        else:
            tool_map[key] = {"toolId": None, "toolName": None, "exists": False}
    conn.close()
    return jsonify({"records": RECORDS, "tool_map": tool_map})


@app.route("/api/push", methods=["POST"])
def api_push():
    """Push selected records to ToolTranslation."""
    data = request.json
    indices = data.get("indices", [])
    results = []
    conn = get_db()
    cur = conn.cursor()

    for idx in indices:
        if idx < 0 or idx >= len(RECORDS):
            results.append({"idx": idx, "ok": False, "error": "Invalid index"})
            continue

        r = RECORDS[idx]
        tool_row = find_tool_by_name(cur, r["name"])
        if not tool_row:
            results.append({"idx": idx, "ok": False, "error": f"Tool '{r['name']}' not found in DB"})
            continue

        tool_id = tool_row[0]
        now = datetime.utcnow()

        # Check if translation exists
        existing = check_translation_exists(cur, tool_id, LOCALE)

        try:
            if existing:
                # UPDATE existing
                cur.execute("""
                    UPDATE "ToolTranslation"
                    SET "shortDesc" = %s, description = %s, "whatIs" = %s, "howToUse" = %s,
                        "updatedAt" = %s
                    WHERE "toolId" = %s AND locale = %s
                """, (
                    r["shortDescription"] or None,
                    r["description"] or None,
                    r["whatis"] or None,
                    r["howtouse"] or None,
                    now, tool_id, LOCALE,
                ))
            else:
                # INSERT new
                trans_id = f"{tool_id}-{LOCALE}"
                cur.execute("""
                    INSERT INTO "ToolTranslation"
                    (id, "toolId", locale, "shortDesc", description, "whatIs", "howToUse",
                     "isManualOverride", "createdAt", "updatedAt")
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    trans_id, tool_id, LOCALE,
                    r["shortDescription"] or None,
                    r["description"] or None,
                    r["whatis"] or None,
                    r["howtouse"] or None,
                    False, now, now,
                ))

            conn.commit()
            results.append({"idx": idx, "ok": True, "name": r["name"], "action": "updated" if existing else "inserted"})
        except Exception as e:
            conn.rollback()
            results.append({"idx": idx, "ok": False, "error": str(e)})

    conn.close()
    return jsonify({"results": results})


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Review SEO output and push to ToolTranslation")
    parser.add_argument("--json", required=True, help="Path to output JSON file")
    parser.add_argument("--port", type=int, default=5555, help="Server port (default 5555)")
    parser.add_argument("--locale", default="en", help="Locale for ToolTranslation (default: en)")
    args = parser.parse_args()

    LOCALE = args.locale

    if not os.path.exists(args.json):
        print(f"ERROR: File not found: {args.json}")
        sys.exit(1)

    RECORDS = load_output_json(args.json)
    print(f"Loaded {len(RECORDS)} records from {args.json}")
    print(f"Records with content: {sum(1 for r in RECORDS if any([r['shortDescription'], r['whatis'], r['description'], r['howtouse']]))}")
    print(f"\nStarting review server at http://localhost:{args.port}")
    print("Press Ctrl+C to stop.\n")

    app.run(host="0.0.0.0", port=args.port, debug=False)
