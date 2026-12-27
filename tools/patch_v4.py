import base64, io, sys
from PIL import Image, ImageEnhance

ART = sys.argv[1]
IMG = sys.argv[2]
src = open(ART, encoding="utf-8").read()

def rep(old, new, count=1):
    global src
    if old not in src:
        raise SystemExit("MISSING: " + old[:80])
    src = src.replace(old, new, count)

# ---------- banner image (compressed, embedded) ----------
im = Image.open(IMG).convert("RGB")
w, h = im.size
crop_h = int(w * 0.30)
top = int((h - crop_h) * 0.55)
im = im.crop((0, top, w, top + crop_h)).resize((1400, 420), Image.LANCZOS)
im = ImageEnhance.Color(im).enhance(0.82)
buf = io.BytesIO(); im.save(buf, "JPEG", quality=68, optimize=True, progressive=True)
B64 = base64.b64encode(buf.getvalue()).decode()

# ---------- icons (Lucide-style line icons, 1.6 stroke) ----------
def ic(path, size=16):
    return (f'<svg class="f-ic" width="{size}" height="{size}" viewBox="0 0 24 24" fill="none" '
            f'stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">{path}</svg>')
I_HOME = ic('<path d="M3 10.5 12 3l9 7.5"/><path d="M5 9.5V21h14V9.5"/><path d="M10 21v-6h4v6"/>')
I_BOOK = ic('<path d="M4 19.5V5a2 2 0 0 1 2-2h13v16H6a2 2 0 0 0-2 2"/><path d="M8 7h7"/>')
I_SWORD = ic('<path d="M14.5 17.5 3 6V3h3l11.5 11.5"/><path d="m13 19 6-6"/><path d="m16 16 4 4"/><path d="m19 21 2-2"/>')
I_CROWN = ic('<path d="m3 7 4.5 4L12 5l4.5 6L21 7l-2 11H5Z"/>')
I_CHART = ic('<path d="M4 20V10"/><path d="M10 20V4"/><path d="M16 20v-7"/><path d="M22 20H2"/>')
I_FLAME = ic('<path d="M12 22c4 0 7-2.7 7-7 0-4-3-6.5-4-9-1 2-2 3-3.5 3.5C11 7 10 5 10 2 7 5 5 9 5 15c0 4.3 3 7 7 7Z"/>')

# ---------- typography + calm styling ----------
rep('font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;',
    'font-family: var(--f-sans);\n      font-size: 14px;\n      line-height: 1.55;\n      letter-spacing: -0.003em;\n      font-feature-settings: "cv11", "ss01";')
rep('      --f-danger: #c95b48;\n    }',
    '''      --f-danger: #c95b48;
      --f-sans: "Inter", "SF Pro Text", ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", sans-serif;
      --f-serif: "Iowan Old Style", "Palatino Linotype", Palatino, "Book Antiqua", "Source Serif Pro", Georgia, ui-serif, serif;
      --f-mono: ui-monospace, "SF Mono", "JetBrains Mono", "Cascadia Mono", Menlo, Consolas, monospace;
    }
    .font-mono, .tab-nums { font-family: var(--f-mono); letter-spacing: -0.01em; }
    h1, h2, .f-display { font-family: var(--f-serif); font-weight: 600; letter-spacing: -0.012em; }
    h1 { font-size: 1.35rem !important; }
    .f-eyebrow { font-size: 10.5px; text-transform: uppercase; letter-spacing: 0.14em; color: var(--f-muted); font-weight: 500; }
    .f-ic { display: inline-block; flex-shrink: 0; vertical-align: -3px; }
    .nav-pill { display: inline-flex; align-items: center; gap: 6px; transition: color .15s ease, background-color .15s ease; }
    .f-card, .f-card-warm { box-shadow: 0 1px 0 rgba(255,255,255,0.02) inset, 0 8px 24px -16px rgba(0,0,0,0.5); }
    button, input, select, textarea { font-family: inherit; }
    ::selection { background: rgba(95,160,102,0.35); }
    .f-hero { position: relative; border-radius: 16px; overflow: hidden; border: 1px solid var(--f-border);
      background: #1a221b url("data:image/jpeg;base64,__B64__") center/cover no-repeat; min-height: 168px; }
    .f-hero::before { content: ""; position: absolute; inset: 0;
      background: linear-gradient(90deg, rgba(17,22,18,0.94) 0%, rgba(17,22,18,0.78) 42%, rgba(17,22,18,0.25) 100%); }
    .f-hero > * { position: relative; }
    .f-sub { display: inline-flex; align-items: center; gap: 6px; padding: 2px 8px; border-radius: 999px;
      font-size: 11px; font-weight: 500; background: rgba(255,255,255,0.04); border: 1px solid rgba(255,255,255,0.06); }
    .f-sub i { width: 6px; height: 6px; border-radius: 99px; display: inline-block; }
    @media (prefers-reduced-motion: reduce) { * { transition: none !important; animation: none !important; } }''')
src = src.replace("__B64__", B64)

# ---------- logo ----------
rep('''<div class="w-8 h-8 rounded-lg bg-[#5fa066] text-[#0e150f] font-bold text-sm flex items-center justify-center shrink-0">
          F
        </div>''',
    '''<svg width="32" height="32" viewBox="0 0 32 32" class="shrink-0" aria-label="Fulfill logo">
          <rect width="32" height="32" rx="9" fill="#5fa066"/>
          <path d="M7.5 15.5 16 8.5l8.5 7" fill="none" stroke="#10170f" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"/>
          <path d="M16 24v-6.2" stroke="#10170f" stroke-width="1.9" stroke-linecap="round"/>
          <path d="M16 19.4c0-2.6 1.9-4.3 4.6-4.3 0 2.6-1.9 4.3-4.6 4.3Z" fill="#10170f"/>
          <path d="M16 20.6c0-2.2-1.6-3.6-3.9-3.6 0 2.2 1.6 3.6 3.9 3.6Z" fill="#10170f" opacity=".75"/>
        </svg>''')
rep('<span class="font-bold text-sm tracking-tight">Fulfill</span>',
    '<span class="f-display text-[17px] leading-none" style="letter-spacing:-0.02em">Fulfill</span>')

# ---------- nav icons ----------
rep('\n          1. My Village\n', f'\n          {I_HOME}<span>Village</span>\n')
rep('\n          2. Study Studio\n', f'\n          {I_BOOK}<span>Study</span>\n')
rep('<span>3. Boss Raid</span>', f'{I_SWORD}<span>Boss Raid</span>')
rep('\n          4. 10-Seat Posts\n', f'\n          {I_CROWN}<span>Posts</span>\n')
rep('\n          5. Progress &amp; Room\n', f'\n          {I_CHART}<span>Progress</span>\n')
rep('py-0.2 rounded-full', 'py-px rounded-full')

# ---------- hero banner on Village view ----------
rep('''<section id="view-village" class="view-pane space-y-4">''',
    '''<section id="view-village" class="view-pane space-y-4">
      <div class="f-hero px-6 py-6 sm:px-8 flex flex-wrap items-end justify-between gap-5">
        <div class="max-w-md">
          <p class="f-eyebrow" id="hero-date">Today</p>
          <h2 class="text-[26px] leading-tight mt-1 text-[#f3efe4]" id="hero-greet">Good evening, Prince.</h2>
          <p class="text-[13px] text-[#b9c2b6] mt-1.5" id="hero-line">One focused block at a time — your village grows with you.</p>
        </div>
        <div class="flex gap-6 tab-nums">
          <div><p class="f-eyebrow">Studied</p><p class="text-xl text-[#f3efe4] mt-0.5" id="hero-mins">0m</p></div>
          <div><p class="f-eyebrow">Tasks</p><p class="text-xl text-[#f3efe4] mt-0.5" id="hero-tasks">0/0</p></div>
          <div><p class="f-eyebrow">Week goal</p><p class="text-xl text-[#7bc47f] mt-0.5" id="hero-week">0%</p></div>
        </div>
      </div>''')

# ---------- subjects: Physics / Chemistry / Maths / Biology ----------
rep('''                <option value="DSA">DSA</option>
                <option value="OS / DBMS">OS / DBMS</option>
                <option value="Maths">Maths</option>
                <option value="Development">Development</option>
                <option value="Revision">Revision</option>''',
    '''                <option value="Physics">Physics</option>
                <option value="Chemistry">Chemistry</option>
                <option value="Maths">Maths</option>
                <option value="Biology">Biology</option>
                <option value="Revision">Revision</option>
                <option value="Other">Other</option>''')
rep('placeholder="Add subject target (e.g., Solve 5 Trees &amp; Graphs Problems)"',
    'placeholder="Add a target (e.g., Rotational Motion — 20 PYQs)"')
rep('''            { id: 1, title: 'Solve 4 Dynamic Programming Problems', subject: 'DSA', mins: 35, done: true },
            { id: 2, title: 'Revise OS Virtual Memory & Page Replacement', subject: 'OS / DBMS', mins: 30, done: false },
            { id: 3, title: 'Complete Graph Shortest Path Practice Set', subject: 'DSA', mins: 40, done: false },''',
    '''            { id: 1, title: 'Rotational Motion — 20 PYQs', subject: 'Physics', mins: 40, done: true },
            { id: 2, title: 'Chemical Bonding: revise VSEPR & hybridisation', subject: 'Chemistry', mins: 30, done: false },
            { id: 3, title: 'Definite Integrals — Exercise 7.9', subject: 'Maths', mins: 45, done: false },
            { id: 4, title: 'Human Physiology: Neural control notes', subject: 'Biology', mins: 30, done: false },''')
rep("title: 'Complete First 30m Study Block', subject: 'DSA'", "title: 'Complete First 30m Study Block', subject: 'Physics'")
rep('<span class="px-2 py-0.5 rounded bg-[#253026] text-[#7bc47f] font-medium">${esc(task.subject)}</span>',
    '<span class="f-sub" style="color:${subColor(task.subject)}"><i style="background:${subColor(task.subject)}"></i>${esc(task.subject)}</span>')
rep("      const SAVE_KEY = 'fulfill_v3_living_village';",
    """      const SAVE_KEY = 'fulfill_v4_living_village';
      const SUBJECT_COLORS = { Physics: '#8fb3c9', Chemistry: '#c9a77a', Maths: '#9fbf8f', Biology: '#b89cc0', Revision: '#a6b0a4', Other: '#a6b0a4' };
      const subColor = (s) => SUBJECT_COLORS[s] || '#a6b0a4';""")

# ---------- emoji -> icons / calm copy ----------
rep('⚔️ Solo Strike Boss (1 Point)', f'<span class="inline-flex items-center gap-1.5">{I_SWORD}Solo Strike (1 point)</span>')
rep('🔥 Play Full-Village Co-op Raid Animation', f'<span class="inline-flex items-center gap-1.5">{I_FLAME}Watch Village Raid</span>')
for e in ['👑 ', '🎯 ', '⚠️ ']:
    rep(e, '')

# ---------- hero banner live data ----------
rep("        $('nav-strike-badge').textContent = state.strikePoints;\n",
    """        $('nav-strike-badge').textContent = state.strikePoints;
        {
          const now = new Date(); const hr = now.getHours();
          const part = hr < 12 ? 'Good morning' : hr < 17 ? 'Good afternoon' : 'Good evening';
          const tDone = state.tasks.filter((t) => t.done).length;
          $('hero-date').textContent = now.toLocaleDateString('en-IN', { weekday: 'long', day: 'numeric', month: 'long' });
          $('hero-greet').textContent = `${part}, ${me.name.split(' ')[0]}.`;
          $('hero-mins').textContent = me.studyMins >= 60 ? `${Math.floor(me.studyMins / 60)}h ${me.studyMins % 60}m` : `${me.studyMins}m`;
          $('hero-tasks').textContent = `${tDone}/${state.tasks.length}`;
          $('hero-week').textContent = `${Math.min(100, Math.round((v.weeklyDoneMins / Math.max(1, v.weeklyGoalMins)) * 100))}%`;
          $('hero-line').textContent = tDone === state.tasks.length && state.tasks.length
            ? 'All targets done today. Rest well — the village is safe.'
            : `${state.tasks.length - tDone} target${state.tasks.length - tDone === 1 ? '' : 's'} left today. One focused block at a time.`;
        }
""")

open(ART, "w", encoding="utf-8").write(src)
print("OK", len(src), "bytes; banner b64", len(B64))
