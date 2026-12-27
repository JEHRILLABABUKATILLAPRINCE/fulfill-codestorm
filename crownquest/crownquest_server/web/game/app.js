/* CrownQuest: Darbar & Siege — Tactical RPG Client Engine (Serverpod 4.2 REST + Live SSE) */
(() => {
  'use strict';

  const STORAGE_KEY = 'crownquest_active_session_v1';

  const STRUCTURE_CATALOG = {
    darbar: {
      name: 'Raj-Darbar Palace',
      desc: 'Seat of the 10-Warrior Royal Court. Boosts Village Gold tribute (+8% per tier) & sovereign prestige.',
    },
    sanctum: {
      name: 'Takshashila Study Sanctum',
      desc: 'Quiet candlelit halls of mastery. Increases Study XP earned from every sprint (+12% per tier).',
    },
    treasury: {
      name: 'Royal Koshagar (Treasury)',
      desc: 'Vaulted sandstone coffers. Multiplies Gold coin earnings per completed mission (+15% per tier).',
    },
    rampart: {
      name: 'Sandstone Prakara Ramparts',
      desc: 'Fortified outer walls & watchtowers. Raises Maximum Stronghold HP by +40 and repairs +40 HP.',
    },
    barracks: {
      name: 'Sipahi War Barracks',
      desc: 'Arms the Royal Guard. Increases Boss Damage dealt to Kaal-Senapati on every task (+18% per tier).',
    },
  };

  // ==================== SYNTHESIZED TACTICAL WEB AUDIO ENGINE ====================
  class TacticalAudio {
    constructor() {
      this.enabled = true;
      this.ctx = null;
    }

    _ensure() {
      if (!this.enabled) return null;
      if (!this.ctx) {
        const AudioCtx = window.AudioContext || window.webkitAudioContext;
        if (AudioCtx) this.ctx = new AudioCtx();
      }
      if (this.ctx && this.ctx.state === 'suspended') {
        this.ctx.resume().catch(() => {});
      }
      return this.ctx;
    }

    _tone(freq, duration, type = 'triangle', gainPeak = 0.08, delay = 0) {
      const ctx = this._ensure();
      if (!ctx) return;
      const now = ctx.currentTime + delay;
      const osc = ctx.createOscillator();
      const gain = ctx.createGain();
      osc.type = type;
      osc.frequency.setValueAtTime(freq, now);
      gain.gain.setValueAtTime(0.0001, now);
      gain.gain.exponentialRampToValueAtTime(gainPeak, now + 0.02);
      gain.gain.exponentialRampToValueAtTime(0.0001, now + duration);
      osc.connect(gain);
      gain.connect(ctx.destination);
      osc.start(now);
      osc.stop(now + duration + 0.02);
    }

    playHorn() {
      this._tone(220, 0.32, 'sawtooth', 0.055, 0);
      this._tone(330, 0.44, 'triangle', 0.07, 0.12);
    }

    playVictory() {
      this._tone(392.0, 0.18, 'triangle', 0.08, 0);
      this._tone(493.88, 0.18, 'triangle', 0.08, 0.11);
      this._tone(587.33, 0.32, 'triangle', 0.095, 0.22);
    }

    playCoronation() {
      this._tone(440, 0.2, 'triangle', 0.09, 0);
      this._tone(554.37, 0.2, 'triangle', 0.09, 0.14);
      this._tone(659.25, 0.22, 'triangle', 0.1, 0.28);
      this._tone(880, 0.5, 'triangle', 0.11, 0.42);
    }

    playAnvil() {
      this._tone(680, 0.09, 'square', 0.05, 0);
      this._tone(510, 0.22, 'triangle', 0.07, 0.06);
    }

    playSiegeDrum() {
      this._tone(92, 0.38, 'sawtooth', 0.09, 0);
      this._tone(74, 0.48, 'sine', 0.11, 0.18);
    }
  }

  const sfx = new TacticalAudio();

  // ==================== STATE ====================
  const state = {
    villageId: null,
    memberId: null,
    snapshot: null,
    selectedStructure: 'darbar',
    missionFilter: 'active',
    selectedPresetMins: 25,
    timerRemainingSec: 25 * 60,
    timerRunning: false,
    timerInterval: null,
    activeMissionForTimer: null,
    eventSource: null,
    lastKnownTitle: null,
    // Onboarding form choices
    demoGender: 'male',
    createMode: 'squad',
    createGender: 'male',
    joinGender: 'male',
  };

  // ==================== DOM HELPERS ====================
  const $ = (id) => document.getElementById(id);

  function showToast(message) {
    const stack = $('toast-stack');
    if (!stack) return;
    const el = document.createElement('div');
    el.className = 'toast';
    el.textContent = message;
    stack.appendChild(el);
    setTimeout(() => {
      el.style.opacity = '0';
      el.style.transition = 'opacity 0.25s ease';
      setTimeout(() => el.remove(), 260);
    }, 3600);
  }

  async function apiPost(path, payload) {
    const res = await fetch(`/api/game${path}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(payload),
    });
    const data = await res.json();
    if (!res.ok || data.ok === false) {
      throw new Error(data.error || `Request failed (${res.status})`);
    }
    return data;
  }

  async function apiGet(path) {
    const res = await fetch(`/api/game${path}`);
    const data = await res.json();
    if (!res.ok || data.ok === false) {
      throw new Error(data.error || `Request failed (${res.status})`);
    }
    return data;
  }

  function saveSession(villageId, memberId) {
    localStorage.setItem(STORAGE_KEY, JSON.stringify({ villageId, memberId }));
  }

  function clearSession() {
    localStorage.removeItem(STORAGE_KEY);
    if (state.eventSource) {
      state.eventSource.close();
      state.eventSource = null;
    }
  }

  // ==================== LIVE SERVERPOD SSE STREAM ====================
  function connectLiveStream(villageId) {
    if (state.eventSource) {
      state.eventSource.close();
      state.eventSource = null;
    }
    const es = new EventSource(`/api/game/events/${villageId}`);
    es.onmessage = (evt) => {
      try {
        const snap = JSON.parse(evt.data);
        if (snap && snap.village) {
          applySnapshot(snap);
        }
      } catch (_) {}
    };
    state.eventSource = es;
  }

  // ==================== ENTER HUD & RENDER ====================
  function enterStronghold(villageId, memberId, snapshot) {
    state.villageId = villageId;
    state.memberId = memberId;
    state.lastKnownTitle = null;
    saveSession(villageId, memberId);

    $('campaign-gate').classList.add('hidden');
    $('game-hud').classList.remove('hidden');

    applySnapshot(snapshot);
    connectLiveStream(villageId);
  }

  function getMe(snapshot) {
    if (!snapshot || !Array.isArray(snapshot.members)) return null;
    return snapshot.members.find((m) => m.id === state.memberId) || snapshot.members[0] || null;
  }

  function applySnapshot(snapshot) {
    state.snapshot = snapshot;
    const v = snapshot.village;
    const me = getMe(snapshot);

    // Detect royal promotion!
    if (me) {
      if (state.lastKnownTitle && state.lastKnownTitle !== me.royalTitle) {
        if (['King', 'Queen', 'Minister', 'Sipahi'].includes(me.royalTitle)) {
          sfx.playCoronation();
          showToast(`Royal Promotion! You ascended from ${state.lastKnownTitle} to ${me.royalTitle}!`);
        }
      }
      state.lastKnownTitle = me.royalTitle;
    }

    // Topbar
    $('hud-village-name').textContent = v.name;
    const isSolo = v.mode === 'solo' || v.maxMembers === 1;
    $('hud-village-mode').textContent = isSolo ? 'SOLO STRONGHOLD' : '10-WARRIOR DARBAR';
    $('hud-village-level').textContent = `Stronghold Lv.${v.level}`;
    $('hud-invite-code').textContent = isSolo ? 'SOLO LOCKED' : `CODE: ${v.inviteCode}`;
    $('hud-gold').textContent = `${v.gold} G`;
    $('hud-hp').textContent = `${v.hp} / ${v.maxHp}`;

    if (me) {
      $('hud-my-rank').textContent = me.isDetached
        ? 'DETACHED'
        : `#${me.positionRank} • ${me.royalTitle}`;
      $('hud-my-xp').textContent = `${me.xp} XP`;

      const studyPct = Math.min(100, Math.round((me.todayStudyMins / Math.max(1, me.dailyTargetMins)) * 100));
      $('hud-study-progress-label').textContent = `${me.todayStudyMins} / ${me.dailyTargetMins}m`;
      $('hud-study-progress-bar').style.width = `${studyPct}%`;

      const breakPct = Math.min(100, Math.round((me.todayBreakMins / Math.max(1, me.dailyBreakBudgetMins)) * 100));
      $('hud-break-progress-label').textContent = `${me.todayBreakMins} / ${me.dailyBreakBudgetMins}m`;
      $('hud-break-progress-bar').style.width = `${breakPct}%`;

      $('input-plan-study').value = me.dailyTargetMins;
      $('input-plan-break').value = me.dailyBreakBudgetMins;

      if (me.hasBurnoutDebuff) {
        $('burnout-banner').classList.remove('hidden');
      } else {
        $('burnout-banner').classList.add('hidden');
      }
    }

    // Hide common quest toggle in solo mode
    $('mission-common-toggle-wrap').style.display = isSolo ? 'none' : 'block';

    // Siege / Destroyed alert banner & map filter
    const viewport = $('map-viewport');
    viewport.classList.remove('under-siege', 'destroyed');
    const alertBar = $('siege-alert-bar');

    if (v.status === 'destroyed') {
      viewport.classList.add('destroyed');
      alertBar.classList.remove('hidden');
      $('siege-alert-text').innerHTML =
        `<strong>VILLAGE RAZED!</strong> ${escapeHtml(v.bossName)} destroyed ${escapeHtml(v.name)} after 7 days without study tasks.`;
    } else if (v.status === 'under_siege') {
      viewport.classList.add('under-siege');
      alertBar.classList.remove('hidden');
      $('siege-alert-text').innerHTML =
        `<strong>24H INACTIVITY SIEGE!</strong> ${escapeHtml(v.bossName)} battered the walls. Complete a study mission before Day 7 wipeout!`;
    } else {
      alertBar.classList.add('hidden');
    }

    // Stronghold Pins & Inspector
    $('pin-lv-darbar').textContent = `Lv.${v.darbarLevel}`;
    $('pin-lv-sanctum').textContent = `Lv.${v.sanctumLevel}`;
    $('pin-lv-treasury').textContent = `Lv.${v.treasuryLevel}`;
    $('pin-lv-rampart').textContent = `Lv.${v.rampartLevel}`;
    $('pin-lv-barracks').textContent = `Lv.${v.barracksLevel}`;
    renderStructureInspector(v);
    renderFocusingScholarsOverlay(snapshot.members);

    // Boss & Common Quest
    $('hud-boss-tier').textContent = `WARLORD LV.${v.bossLevel}`;
    $('hud-boss-name').textContent = `${v.bossName} (Conflict Zone Siege Boss)`;
    $('hud-boss-hp-text').textContent = `${v.bossHp} / ${v.bossMaxHp} HP`;
    const bossPct = Math.max(0, Math.min(100, Math.round((v.bossHp / Math.max(1, v.bossMaxHp)) * 100)));
    $('hud-boss-hp-bar').style.width = `${bossPct}%`;

    $('hud-common-quest-title').textContent = v.commonQuestTitle;
    $('hud-common-quest-text').textContent = `${v.commonQuestProgressMins} / ${v.commonQuestTargetMins}m`;
    const cqPct = Math.min(
      100,
      Math.round((v.commonQuestProgressMins / Math.max(1, v.commonQuestTargetMins)) * 100)
    );
    $('hud-common-quest-bar').style.width = `${cqPct}%`;

    // Render Missions, 10-Seat Royal Darbar & Chronicle
    renderMissions(snapshot.missions, me);
    renderRoyalDarbar(snapshot.members, v, me);
    renderChronicle(snapshot.events);
  }

  function renderStructureInspector(v) {
    const key = state.selectedStructure;
    const meta = STRUCTURE_CATALOG[key] || STRUCTURE_CATALOG.darbar;
    const lvMap = {
      darbar: v.darbarLevel,
      sanctum: v.sanctumLevel,
      treasury: v.treasuryLevel,
      rampart: v.rampartLevel,
      barracks: v.barracksLevel,
    };
    const currentLv = lvMap[key] || 1;
    $('inspector-title').textContent = `${meta.name} (Lv.${currentLv})`;
    $('inspector-desc').textContent = meta.desc;

    const btn = $('btn-upgrade-structure');
    if (currentLv >= 5) {
      btn.textContent = 'Max Tier (Lv.5)';
      btn.disabled = true;
    } else {
      const cost = 110 * currentLv;
      btn.textContent = `Upgrade to Lv.${currentLv + 1} (${cost} G)`;
      btn.disabled = false;
    }
  }

  function renderFocusingScholarsOverlay(members) {
    const wrap = $('active-scholars-overlay');
    wrap.innerHTML = '';
    const focusing = (members || []).filter((m) => m.isFocusingNow && !m.isDetached);
    focusing.forEach((m) => {
      const chip = document.createElement('div');
      chip.className = 'focus-flame-badge';
      const taskText = m.currentFocusTask ? ` — ${m.currentFocusTask}` : ' — Deep Focus';
      chip.innerHTML = `<span class="ember-dot"></span><span><strong>${escapeHtml(m.playerName)}</strong>${escapeHtml(taskText)}</span>`;
      wrap.appendChild(chip);
    });
  }

  function renderMissions(missions, me) {
    const list = $('mission-list');
    const form = $('form-new-mission');

    if (state.missionFilter === 'new') {
      form.classList.remove('hidden');
      list.classList.add('hidden');
      return;
    }

    form.classList.add('hidden');
    list.classList.remove('hidden');
    list.innerHTML = '';

    const wantCompleted = state.missionFilter === 'done';
    const filtered = (missions || []).filter((m) => {
      if (Boolean(m.isCompleted) !== wantCompleted) return false;
      // Show common village quests + personal missions owned by me
      return m.isCommonQuest || !me || m.memberId === me.id;
    });

    if (filtered.length === 0) {
      list.innerHTML = `<div style="padding:18px;text-align:center;color:var(--text-muted);font-size:12.5px;">
        ${wantCompleted ? 'No completed missions yet. Finish a study sprint to claim XP & Gold!' : 'All active targets cleared! Click "+ Add Mission" to pledge your next study goal.'}
      </div>`;
      return;
    }

    filtered.forEach((m) => {
      const card = document.createElement('div');
      card.className = `mission-item${m.isCompleted ? ' completed' : ''}`;
      card.innerHTML = `
        <div class="mission-top">
          <span class="mission-tag${m.isCommonQuest ? ' common' : ''}">
            ${m.isCommonQuest ? 'COMMON VILLAGE QUEST' : escapeHtml(m.subjectTag)}
          </span>
          <span class="mono" style="font-size:11px;color:var(--text-muted);">${m.targetMinutes}m</span>
        </div>
        <div class="mission-title">${escapeHtml(m.title)}</div>
        <div class="mission-footer">
          <div class="mission-rewards">
            <span class="xp">+${m.rewardXp} XP</span> •
            <span class="gold">+${m.rewardGold} G</span> •
            <span>-${m.bossDamage} Boss HP</span>
          </div>
          ${
            m.isCompleted
              ? '<span class="mono" style="font-size:10.5px;color:var(--jade);">CLEARED</span>'
              : `<div style="display:flex;gap:5px;">
                   <button type="button" class="btn-secondary btn-focus-mission" style="padding:4px 8px;font-size:11px;" data-mid="${m.id}">Timer</button>
                   <button type="button" class="btn-strike btn-complete-mission" data-mid="${m.id}" data-mins="${m.targetMinutes}">Complete</button>
                 </div>`
          }
        </div>
      `;
      list.appendChild(card);
    });

    list.querySelectorAll('.btn-complete-mission').forEach((btn) => {
      btn.addEventListener('click', async () => {
        const mid = Number(btn.dataset.mid);
        const mins = Number(btn.dataset.mins || 25);
        await handleCompleteWork(mid, mins);
      });
    });

    list.querySelectorAll('.btn-focus-mission').forEach((btn) => {
      btn.addEventListener('click', () => {
        const mid = Number(btn.dataset.mid);
        const found = (missions || []).find((x) => x.id === mid);
        if (!found) return;
        state.activeMissionForTimer = found;
        setTimerMinutes(found.targetMinutes);
        $('timer-active-label').textContent = `Target: ${found.title}`;
        if (!state.timerRunning) toggleFocusTimer();
      });
    });
  }

  function titleInsigniaSvg(title) {
    if (title === 'King' || title === 'Queen') {
      return '<svg width="11" height="11" viewBox="0 0 24 24" fill="currentColor"><path d="M3 18h18v2H3v-2zm1-3l2-9 6 5 6-5 2 9H4z"/></svg>';
    }
    if (title === 'Minister') {
      return '<svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4"><circle cx="12" cy="8" r="5"/><path d="M8 14l-2 7 6-3 6 3-2-7"/></svg>';
    }
    if (title === 'Sipahi') {
      return '<svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M12 3l8 4v5c0 5-3.5 8.5-8 9-4.5-.5-8-4-8-9V7l8-4z"/></svg>';
    }
    return '';
  }

  function renderRoyalDarbar(members, village, me) {
    const activeMembers = (members || []).filter((m) => !m.isDetached);
    const detachedMembers = (members || []).filter((m) => m.isDetached);
    const maxSeats = village.maxMembers || 10;

    $('hud-capacity-count').textContent = `${activeMembers.length} / ${maxSeats} Seats`;

    // Next rank motivation callout
    const callout = $('next-rank-callout');
    if (me && !me.isDetached) {
      if (village.mode === 'solo' || maxSeats === 1) {
        const nextTier =
          me.xp < 100
            ? `${100 - me.xp} XP to become Sipahi`
            : me.xp < 240
            ? `${240 - me.xp} XP to become Minister`
            : me.xp < 450
            ? `${450 - me.xp} XP to claim the ${me.gender === 'female' ? 'Queen' : 'King'} Crown!`
            : `You reign supreme as ${me.royalTitle} of ${village.name}!`;
        callout.textContent = nextTier;
      } else {
        const idx = activeMembers.findIndex((m) => m.id === me.id);
        if (idx === 0 && me.xp > 0) {
          callout.textContent = `You hold Seat #1 as ${me.royalTitle}! Keep studying so challengers don't dethrone you.`;
        } else if (idx > 0) {
          const above = activeMembers[idx - 1];
          const diff = Math.max(1, above.xp - me.xp + 1);
          callout.textContent = `Earn +${diff} XP to overtake ${above.playerName} (${above.royalTitle}, Seat #${above.positionRank})!`;
        } else {
          callout.textContent = 'Complete your first study sprint to rise out of Villager rank!';
        }
      }
    }

    const roster = $('darbar-roster');
    roster.innerHTML = '';

    for (let seat = 1; seat <= maxSeats; seat++) {
      const warrior = activeMembers[seat - 1];
      const row = document.createElement('div');

      if (warrior) {
        const isMe = me && warrior.id === me.id;
        const isSovereign = warrior.royalTitle === 'King' || warrior.royalTitle === 'Queen';
        row.className = `seat-row${isMe ? ' is-me' : ''}${isSovereign ? ' sovereign' : ''}`;
        row.innerHTML = `
          <div class="seat-num">${seat}</div>
          <div class="warrior-main">
            <div class="warrior-name-line">
              <span class="warrior-name">${escapeHtml(warrior.playerName)}${isMe ? ' (You)' : ''}</span>
              <span class="title-badge title-${escapeHtml(warrior.royalTitle)}">
                ${titleInsigniaSvg(warrior.royalTitle)}
                ${escapeHtml(warrior.royalTitle)}
              </span>
            </div>
            <div class="warrior-sub">
              ${warrior.studyMinutes}m studied • ${warrior.missionsCompleted} missions${
                warrior.isFocusingNow ? ' • <span style="color:#7cd9a5;">Focusing Live</span>' : ''
              }
            </div>
          </div>
          <div class="warrior-xp">
            <strong>${warrior.xp} XP</strong>
            <span>${warrior.goldContributed} G</span>
          </div>
        `;
      } else {
        const expectedRole =
          seat === 1
            ? 'King / Queen Throne'
            : seat === 2
            ? 'Minister / Queen Seat'
            : seat <= 5
            ? 'Sipahi Guard Seat'
            : 'Villager Citizen Seat';
        row.className = 'seat-row empty-seat';
        row.innerHTML = `
          <div class="seat-num">${seat}</div>
          <div class="warrior-main">
            <div class="warrior-name-line">
              <span class="warrior-name" style="color:var(--text-muted);">Open Darbar Seat</span>
            </div>
            <div class="warrior-sub">${expectedRole} — Share code ${escapeHtml(village.inviteCode)}</div>
          </div>
          <div class="warrior-xp"><span>EMPTY</span></div>
        `;
      }

      roster.appendChild(row);
    }

    // Show detached slackers at bottom if any were exiled after 7 days inactive
    detachedMembers.forEach((exiled) => {
      const row = document.createElement('div');
      row.className = 'seat-row detached-seat';
      row.innerHTML = `
        <div class="seat-num">✕</div>
        <div class="warrior-main">
          <div class="warrior-name-line">
            <span class="warrior-name">${escapeHtml(exiled.playerName)}</span>
            <span class="title-badge" style="border:1px solid var(--cinnabar);color:#f09c8b;">DETACHED (7d Idle)</span>
          </div>
          <div class="warrior-sub">Exiled from Village due to 7 days without completing tasks</div>
        </div>
        <div class="warrior-xp"><span>${exiled.xp} XP</span></div>
      `;
      roster.appendChild(row);
    });
  }

  function renderChronicle(events) {
    const list = $('chronicle-list');
    list.innerHTML = '';
    (events || []).forEach((ev) => {
      const item = document.createElement('div');
      item.className = `chronicle-entry ${escapeHtml(ev.eventType)}`;
      item.textContent = ev.headline;
      list.appendChild(item);
    });
  }

  // ==================== GAME ACTIONS ====================
  async function handleCompleteWork(missionId, minutesStudied) {
    if (!state.villageId || !state.memberId) return;
    try {
      const res = await apiPost('/complete', {
        villageId: state.villageId,
        memberId: state.memberId,
        missionId: missionId || null,
        minutesStudied: minutesStudied || state.selectedPresetMins,
        customSummary: state.activeMissionForTimer
          ? state.activeMissionForTimer.title
          : `${minutesStudied || state.selectedPresetMins}-Min Focus Raid Sprint`,
      });
      sfx.playVictory();
      stopFocusTimer(false);
      state.activeMissionForTimer = null;
      $('timer-active-label').textContent = 'Ready for Study Raid Sprint';
      applySnapshot(res.snapshot);
      showToast('Study sprint victorious! Stronghold treasury & Darbar rankings updated.');
    } catch (err) {
      showToast(err.message);
    }
  }

  function setTimerMinutes(mins) {
    stopFocusTimer(false);
    state.selectedPresetMins = mins;
    state.timerRemainingSec = mins * 60;
    updateTimerDisplay();
    document.querySelectorAll('#timer-presets .preset-chip').forEach((c) => {
      c.classList.toggle('active', Number(c.dataset.mins) === mins);
    });
  }

  function updateTimerDisplay() {
    const m = Math.floor(state.timerRemainingSec / 60);
    const s = state.timerRemainingSec % 60;
    const text = `${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')}`;
    const el = $('timer-display');
    el.textContent = text;
    el.classList.toggle('running', state.timerRunning);
  }

  async function toggleFocusTimer() {
    if (state.timerRunning) {
      stopFocusTimer(true);
      return;
    }
    state.timerRunning = true;
    $('btn-timer-toggle').textContent = 'Pause Raid';
    sfx.playHorn();
    updateTimerDisplay();

    apiPost('/focus', {
      villageId: state.villageId,
      memberId: state.memberId,
      isFocusing: true,
      taskLabel: state.activeMissionForTimer
        ? state.activeMissionForTimer.title
        : `${state.selectedPresetMins}m Focus Raid`,
    }).then((r) => applySnapshot(r.snapshot)).catch(() => {});

    state.timerInterval = setInterval(() => {
      state.timerRemainingSec -= 1;
      if (state.timerRemainingSec <= 0) {
        const mid = state.activeMissionForTimer ? state.activeMissionForTimer.id : null;
        handleCompleteWork(mid, state.selectedPresetMins);
      } else {
        updateTimerDisplay();
      }
    }, 1000);
  }

  function stopFocusTimer(notifyServer) {
    if (state.timerInterval) {
      clearInterval(state.timerInterval);
      state.timerInterval = null;
    }
    state.timerRunning = false;
    $('btn-timer-toggle').textContent = 'Start Focus Raid';
    state.timerRemainingSec = state.selectedPresetMins * 60;
    updateTimerDisplay();

    if (notifyServer && state.villageId && state.memberId) {
      apiPost('/focus', {
        villageId: state.villageId,
        memberId: state.memberId,
        isFocusing: false,
      }).then((r) => applySnapshot(r.snapshot)).catch(() => {});
    }
  }

  function escapeHtml(str) {
    return String(str ?? '')
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;');
  }

  // ==================== EVENT LISTENERS ====================
  function bindEvents() {
    // Gate Tabs
    document.querySelectorAll('.gate-tab').forEach((tab) => {
      tab.addEventListener('click', () => {
        const target = tab.dataset.tab;
        document.querySelectorAll('.gate-tab').forEach((t) => t.classList.toggle('active', t === tab));
        $('form-demo').classList.toggle('hidden', target !== 'demo');
        $('form-create').classList.toggle('hidden', target !== 'create');
        $('form-join').classList.toggle('hidden', target !== 'join');
      });
    });

    // Segmented choices
    $('demo-gender-choice').querySelectorAll('.choice-btn').forEach((btn) => {
      btn.addEventListener('click', () => {
        state.demoGender = btn.dataset.gender;
        $('demo-gender-choice').querySelectorAll('.choice-btn').forEach((b) => b.classList.toggle('selected', b === btn));
      });
    });

    $('create-mode-choice').querySelectorAll('.choice-btn').forEach((btn) => {
      btn.addEventListener('click', () => {
        state.createMode = btn.dataset.mode;
        $('create-mode-choice').querySelectorAll('.choice-btn').forEach((b) => b.classList.toggle('selected', b === btn));
        $('common-quest-field-wrap').classList.toggle('hidden', state.createMode === 'solo');
      });
    });

    $('create-gender-choice').querySelectorAll('.choice-btn').forEach((btn) => {
      btn.addEventListener('click', () => {
        state.createGender = btn.dataset.gender;
        $('create-gender-choice').querySelectorAll('.choice-btn').forEach((b) => b.classList.toggle('selected', b === btn));
      });
    });

    $('join-gender-choice').querySelectorAll('.choice-btn').forEach((btn) => {
      btn.addEventListener('click', () => {
        state.joinGender = btn.dataset.gender;
        $('join-gender-choice').querySelectorAll('.choice-btn').forEach((b) => b.classList.toggle('selected', b === btn));
      });
    });

    // Submit: 10-Warrior Live Demo
    $('form-demo').addEventListener('submit', async (e) => {
      e.preventDefault();
      const btn = $('btn-launch-demo');
      btn.disabled = true;
      try {
        const res = await apiPost('/demo', {
          playerName: $('demo-player-name').value,
          gender: state.demoGender,
        });
        sfx.playHorn();
        enterStronghold(res.snapshot.village.id, res.memberId, res.snapshot);
      } catch (err) {
        showToast(err.message);
      } finally {
        btn.disabled = false;
      }
    });

    // Submit: Found New Village
    $('form-create').addEventListener('submit', async (e) => {
      e.preventDefault();
      const btn = $('btn-create-village');
      btn.disabled = true;
      try {
        const res = await apiPost('/create', {
          villageName: $('create-village-name').value,
          mode: state.createMode,
          playerName: $('create-player-name').value,
          gender: state.createGender,
          dailyTargetMins: Number($('create-target-mins').value || 120),
          dailyBreakBudgetMins: Number($('create-break-mins').value || 60),
          commonQuestTitle: $('create-common-quest').value,
        });
        sfx.playHorn();
        enterStronghold(res.snapshot.village.id, res.memberId, res.snapshot);
      } catch (err) {
        showToast(err.message);
      } finally {
        btn.disabled = false;
      }
    });

    // Submit: Join Raid via Invite Code
    $('form-join').addEventListener('submit', async (e) => {
      e.preventDefault();
      const btn = $('btn-join-village');
      btn.disabled = true;
      try {
        const res = await apiPost('/join', {
          inviteCode: $('join-invite-code').value,
          playerName: $('join-player-name').value,
          gender: state.joinGender,
        });
        sfx.playHorn();
        enterStronghold(res.snapshot.village.id, res.memberId, res.snapshot);
      } catch (err) {
        showToast(err.message);
      } finally {
        btn.disabled = false;
      }
    });

    // Topbar actions
    $('btn-copy-code').addEventListener('click', () => {
      const v = state.snapshot && state.snapshot.village;
      if (!v || v.mode === 'solo') {
        showToast('Solo Stronghold mode — multiplayer invite code is locked.');
        return;
      }
      navigator.clipboard.writeText(v.inviteCode).catch(() => {});
      showToast(`Copied Darbar Invite Code: ${v.inviteCode} (Share with up to 9 squadmates!)`);
    });

    $('btn-toggle-sfx').addEventListener('click', () => {
      sfx.enabled = !sfx.enabled;
      $('btn-toggle-sfx').textContent = `SFX: ${sfx.enabled ? 'ON' : 'OFF'}`;
    });

    $('btn-switch-village').addEventListener('click', () => {
      stopFocusTimer(false);
      clearSession();
      $('game-hud').classList.add('hidden');
      $('campaign-gate').classList.remove('hidden');
    });

    // Timer & Sprint Controls
    document.querySelectorAll('#timer-presets .preset-chip').forEach((chip) => {
      chip.addEventListener('click', () => setTimerMinutes(Number(chip.dataset.mins)));
    });

    $('btn-timer-toggle').addEventListener('click', toggleFocusTimer);

    $('btn-quick-complete').addEventListener('click', () => {
      const mid = state.activeMissionForTimer ? state.activeMissionForTimer.id : null;
      handleCompleteWork(mid, state.selectedPresetMins);
    });

    // Break & Daily Plan Controls
    $('btn-take-break-15').addEventListener('click', async () => {
      if (!state.villageId || !state.memberId) return;
      try {
        const res = await apiPost('/break', {
          villageId: state.villageId,
          memberId: state.memberId,
          breakMinutes: 15,
        });
        applySnapshot(res.snapshot);
        showToast('15m rest logged. Burnout cleared (watch excess rest beyond your daily break budget!).');
      } catch (err) {
        showToast(err.message);
      }
    });

    $('btn-edit-plan').addEventListener('click', () => {
      $('form-daily-plan').classList.toggle('hidden');
    });

    $('form-daily-plan').addEventListener('submit', async (e) => {
      e.preventDefault();
      try {
        const res = await apiPost('/plan', {
          villageId: state.villageId,
          memberId: state.memberId,
          dailyTargetMins: Number($('input-plan-study').value || 90),
          dailyBreakBudgetMins: Number($('input-plan-break').value || 60),
        });
        $('form-daily-plan').classList.add('hidden');
        applySnapshot(res.snapshot);
        showToast('Updated your daily study target and break hours budget.');
      } catch (err) {
        showToast(err.message);
      }
    });

    // Mission Sub-tabs & New Mission
    document.querySelectorAll('[data-mission-filter]').forEach((tab) => {
      tab.addEventListener('click', () => {
        state.missionFilter = tab.dataset.missionFilter;
        document.querySelectorAll('[data-mission-filter]').forEach((t) => t.classList.toggle('active', t === tab));
        if (state.snapshot) renderMissions(state.snapshot.missions, getMe(state.snapshot));
      });
    });

    $('form-new-mission').addEventListener('submit', async (e) => {
      e.preventDefault();
      try {
        const res = await apiPost('/mission', {
          villageId: state.villageId,
          memberId: state.memberId,
          title: $('mission-title-input').value,
          subjectTag: $('mission-tag-input').value,
          targetMinutes: Number($('mission-mins-input').value || 30),
          isCommonQuest: $('mission-is-common').checked,
        });
        $('mission-title-input').value = '';
        $('mission-is-common').checked = false;
        state.missionFilter = 'active';
        document.querySelectorAll('[data-mission-filter]').forEach((t) =>
          t.classList.toggle('active', t.dataset.missionFilter === 'active')
        );
        applySnapshot(res.snapshot);
        showToast('New study mission added to the stronghold ledger.');
      } catch (err) {
        showToast(err.message);
      }
    });

    // Interactive Stronghold Building Pins & Upgrade
    document.querySelectorAll('.building-pin').forEach((pin) => {
      pin.addEventListener('click', () => {
        state.selectedStructure = pin.dataset.structure;
        document.querySelectorAll('.building-pin').forEach((p) => p.classList.toggle('selected', p === pin));
        if (state.snapshot) renderStructureInspector(state.snapshot.village);
      });
    });

    $('btn-upgrade-structure').addEventListener('click', async () => {
      if (!state.villageId || !state.memberId) return;
      try {
        const res = await apiPost('/upgrade', {
          villageId: state.villageId,
          memberId: state.memberId,
          structureKey: state.selectedStructure,
        });
        sfx.playAnvil();
        applySnapshot(res.snapshot);
        showToast(`Upgraded ${STRUCTURE_CATALOG[state.selectedStructure].name}!`);
      } catch (err) {
        showToast(err.message);
      }
    });

    // Siege Rules Simulation & Rally Buttons
    $('btn-sim-1d').addEventListener('click', async () => {
      try {
        const res = await apiPost('/simulate', {
          villageId: state.villageId,
          memberId: state.memberId,
          scenario: 'idle_1_day',
        });
        sfx.playSiegeDrum();
        applySnapshot(res.snapshot);
        showToast('Simulated 24h without tasks: Kaal-Senapati launched a catapult siege!');
      } catch (err) {
        showToast(err.message);
      }
    });

    $('btn-sim-detach').addEventListener('click', async () => {
      try {
        const res = await apiPost('/simulate', {
          villageId: state.villageId,
          memberId: state.memberId,
          scenario: 'detach_member_7_days',
        });
        sfx.playSiegeDrum();
        applySnapshot(res.snapshot);
        showToast('Simulated 7 days of slacking: Inactive member detached from the Village!');
      } catch (err) {
        showToast(err.message);
      }
    });

    $('btn-sim-7d-wipe').addEventListener('click', async () => {
      try {
        const res = await apiPost('/simulate', {
          villageId: state.villageId,
          memberId: state.memberId,
          scenario: 'wipeout_7_days',
        });
        sfx.playSiegeDrum();
        applySnapshot(res.snapshot);
        showToast('Simulated 7 days of total abandonment: Kaal-Senapati razed the stronghold!');
      } catch (err) {
        showToast(err.message);
      }
    });

    $('btn-rally-rebuild').addEventListener('click', async () => {
      try {
        const res = await apiPost('/simulate', {
          villageId: state.villageId,
          memberId: state.memberId,
          scenario: 'rebuild',
        });
        sfx.playAnvil();
        applySnapshot(res.snapshot);
        showToast('Stronghold walls reconstructed! Complete a task to fortify your Village.');
      } catch (err) {
        showToast(err.message);
      }
    });
  }

  async function restoreExistingSession() {
    const raw = localStorage.getItem(STORAGE_KEY);
    if (!raw) return;
    try {
      const saved = JSON.parse(raw);
      if (!saved.villageId || !saved.memberId) return;
      const res = await apiGet(`/village/${saved.villageId}`);
      if (res && res.snapshot) {
        enterStronghold(saved.villageId, saved.memberId, res.snapshot);
      }
    } catch (_) {
      clearSession();
    }
  }

  document.addEventListener('DOMContentLoaded', () => {
    bindEvents();
    restoreExistingSession();
  });
})();
