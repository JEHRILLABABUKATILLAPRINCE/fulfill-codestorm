import sys, re

ART = sys.argv[1]
src = open(ART, encoding="utf-8").read()

def rep(old, new):
    global src
    if old not in src:
        raise SystemExit("MISSING BLOCK: " + old[:120])
    src = src.replace(old, new, 1)

# 1) Refined font for h3 + Recent Village Chronicle & calm journal entries
rep(
    '    h1, h2, .f-display { font-family: var(--f-serif); font-weight: 600; letter-spacing: -0.012em; }',
    '''    h1, h2, h3, .f-display { font-family: var(--f-serif); font-weight: 600; letter-spacing: -0.012em; }
    h3 { font-size: 1rem; letter-spacing: -0.006em; }
    .f-chronicle-title {
      font-family: var(--f-serif);
      font-size: 1.08rem;
      font-weight: 600;
      letter-spacing: 0.01em;
      color: #f3efe4;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .f-chronicle-item {
      position: relative;
      padding: 8px 10px 8px 18px;
      border-radius: 8px;
      background: #151b16;
      border: 1px solid rgba(50, 64, 52, 0.75);
      color: #c2cbc0;
      line-height: 1.45;
    }
    .f-chronicle-item::before {
      content: "";
      position: absolute;
      left: 8px;
      top: 14px;
      width: 5px;
      height: 5px;
      border-radius: 99px;
      background: #7bc47f;
      opacity: 0.8;
    }'''
)

rep(
    '<h3 class="text-sm font-bold mb-2.5">Recent Village Chronicle</h3>',
    '''<div class="flex items-center justify-between mb-3 pb-2 border-b border-[#324034]/70">
              <h3 class="f-chronicle-title">
                <svg class="f-ic text-[#d6a456]" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 21h12a2 2 0 0 0 2-2v-2H10v2a2 2 0 1 1-4 0V5a2 2 0 1 0-4 0v3h4"/><path d="M19 17V5a2 2 0 0 0-2-2H4"/></svg>
                <span>Recent Village Chronicle</span>
              </h3>
              <span class="f-eyebrow">Village Log</span>
            </div>'''
)

rep(
    "          d.className = 'p-2.5 rounded bg-[#151b16] border border-[#324034] text-[#a6b0a4]';",
    "          d.className = 'f-chronicle-item';"
)

# 2) Clash-of-Clans Isometric Living Village Renderer (preserves clickableTargets, state, inspector, everything else!)
start_marker = "      const HOUSE_PLOTS = ["
end_marker = "      vCanvas.addEventListener('click', (e) => {"
i0 = src.index(start_marker)
i1 = src.index(end_marker)

coc_village_js = r'''      // Dedicated 10 House Plots inside Clash-of-Clans Isometric Base Compound
      const HOUSE_PLOTS = [
        { x: 372, y: 118, tier: 'sovereign' },  // Seat #1 King/Queen Hilltop Citadel
        { x: 548, y: 118, tier: 'royal' },      // Seat #2 Queen / Minister Manor
        { x: 245, y: 185, tier: 'minister' },   // Seat #3 Minister Villa
        { x: 675, y: 185, tier: 'sipahi' },     // Seat #4 Sipahi Guard Barracks
        { x: 215, y: 295, tier: 'sipahi' },     // Seat #5 Sipahi Guard Barracks
        { x: 705, y: 295, tier: 'villager' },   // Seat #6 Villager Cottage
        { x: 268, y: 392, tier: 'villager' },   // Seat #7 Villager Cottage
        { x: 392, y: 422, tier: 'villager' },   // Seat #8 Villager Cottage
        { x: 530, y: 422, tier: 'villager' },   // Seat #9 Villager Cottage
        { x: 652, y: 392, tier: 'villager' },   // Seat #10 Villager Cottage
      ];

      // Ambient wandering villagers & builder NPCs (unrelated to the 10 student seats)
      const ambientNpcs = Array.from({ length: 7 }, (_, i) => ({
        x: 260 + Math.random() * 400,
        y: 170 + Math.random() * 210,
        tx: 260 + Math.random() * 400,
        ty: 170 + Math.random() * 210,
        speed: 0.34 + Math.random() * 0.24,
        hat: i === 0 ? '#c9974c' : i % 2 === 0 ? '#8c6d46' : '#537250',
        shirt: ['#7c6a53', '#5c785d', '#967c5c', '#697864'][i % 4],
        isBuilder: i === 0,
        phase: Math.random() * Math.PI * 2,
      }));

      const heroWalkOffsets = Array.from({ length: 10 }, (_, i) => ({
        angle: i * 1.15,
        radius: 15 + (i % 3) * 4,
      }));

      // Helper: isometric diamond pad (CoC building tile)
      function drawIsoDiamond(ctx, cx, cy, rx, ry, fill, stroke, lw = 1.2) {
        ctx.beginPath();
        ctx.moveTo(cx, cy - ry);
        ctx.lineTo(cx + rx, cy);
        ctx.lineTo(cx, cy + ry);
        ctx.lineTo(cx - rx, cy);
        ctx.closePath();
        if (fill) {
          ctx.fillStyle = fill;
          ctx.fill();
        }
        if (stroke) {
          ctx.strokeStyle = stroke;
          ctx.lineWidth = lw;
          ctx.stroke();
        }
      }

      // Helper: CoC-style isometric 3D box (left sunlit face, right shaded face, top face)
      function drawIsoBox(ctx, cx, cy, rx, ry, h, topCol, leftCol, rightCol) {
        // Left face
        ctx.fillStyle = leftCol;
        ctx.beginPath();
        ctx.moveTo(cx - rx, cy);
        ctx.lineTo(cx, cy + ry);
        ctx.lineTo(cx, cy + ry - h);
        ctx.lineTo(cx - rx, cy - h);
        ctx.closePath();
        ctx.fill();
        // Right shaded face
        ctx.fillStyle = rightCol;
        ctx.beginPath();
        ctx.moveTo(cx + rx, cy);
        ctx.lineTo(cx, cy + ry);
        ctx.lineTo(cx, cy + ry - h);
        ctx.lineTo(cx + rx, cy - h);
        ctx.closePath();
        ctx.fill();
        // Top face
        if (topCol) {
          drawIsoDiamond(ctx, cx, cy - h, rx, ry, topCol, null);
        }
      }

      // Helper: CoC-style pitched pyramid/gable isometric roof
      function drawIsoPyramidRoof(ctx, cx, cy, rx, ry, peakH, leftCol, rightCol, trimCol) {
        // Back/left slope
        ctx.fillStyle = leftCol;
        ctx.beginPath();
        ctx.moveTo(cx - rx, cy);
        ctx.lineTo(cx, cy + ry);
        ctx.lineTo(cx, cy - peakH);
        ctx.closePath();
        ctx.fill();
        // Front/right slope
        ctx.fillStyle = rightCol;
        ctx.beginPath();
        ctx.moveTo(cx + rx, cy);
        ctx.lineTo(cx, cy + ry);
        ctx.lineTo(cx, cy - peakH);
        ctx.closePath();
        ctx.fill();
        // Back ridge hints
        ctx.fillStyle = leftCol;
        ctx.beginPath();
        ctx.moveTo(cx - rx, cy);
        ctx.lineTo(cx, cy - ry);
        ctx.lineTo(cx, cy - peakH);
        ctx.closePath();
        ctx.fill();
        ctx.fillStyle = rightCol;
        ctx.beginPath();
        ctx.moveTo(cx + rx, cy);
        ctx.lineTo(cx, cy - ry);
        ctx.lineTo(cx, cy - peakH);
        ctx.closePath();
        ctx.fill();
        if (trimCol) {
          ctx.strokeStyle = trimCol;
          ctx.lineWidth = 1.2;
          ctx.beginPath();
          ctx.moveTo(cx - rx, cy);
          ctx.lineTo(cx, cy + ry);
          ctx.lineTo(cx + rx, cy);
          ctx.stroke();
        }
      }

      // CoC Pine / Woodland Tree (layered cones + soft shadow)
      function drawTree(ctx, x, y, scale = 1, sway = 0) {
        ctx.save();
        ctx.translate(x, y);
        ctx.scale(scale, scale);
        ctx.fillStyle = 'rgba(8, 14, 9, 0.34)';
        ctx.beginPath();
        ctx.ellipse(3, 12, 16, 7, 0, 0, Math.PI * 2);
        ctx.fill();
        // Trunk
        ctx.fillStyle = '#4e3520';
        ctx.fillRect(-3.5, 1, 7, 11);
        // 3 layered Clash-style pine tiers
        const tiers = [
          { y: -2, w: 18, h: 15, c1: '#284c2b', c2: '#1f3d22' },
          { y: -11, w: 15, h: 14, c1: '#356639', c2: '#29502d' },
          { y: -20, w: 11, h: 12, c1: '#49824d', c2: '#38673c' },
        ];
        tiers.forEach((tr, idx) => {
          const sx = sway * (idx + 1) * 0.45;
          ctx.fillStyle = tr.c1;
          ctx.beginPath();
          ctx.moveTo(-tr.w + sx * 0.5, tr.y + 4);
          ctx.lineTo(sx, tr.y - tr.h);
          ctx.lineTo(0, tr.y + 7);
          ctx.closePath();
          ctx.fill();
          ctx.fillStyle = tr.c2;
          ctx.beginPath();
          ctx.moveTo(tr.w + sx * 0.5, tr.y + 4);
          ctx.lineTo(sx, tr.y - tr.h);
          ctx.lineTo(0, tr.y + 7);
          ctx.closePath();
          ctx.fill();
        });
        ctx.restore();
      }

      // CoC Corner Watchtower / Archer Tower
      function drawWatchtower(ctx, x, y, siege, t) {
        ctx.save();
        ctx.translate(x, y);
        drawIsoDiamond(ctx, 0, 8, 22, 11, '#3a4a37', 'rgba(130,152,118,0.4)');
        drawIsoBox(ctx, 0, 6, 13, 7, 26, '#8f7d65', '#766958', '#594e41');
        // Wooden platform battlements
        drawIsoBox(ctx, 0, -20, 16, 8.5, 6, '#9e7c52', '#7d5f3c', '#60482c');
        // Torch flame at top
        const f = Math.sin(t * 9 + x) * 1.3;
        ctx.fillStyle = siege ? '#e86842' : '#f2c166';
        ctx.beginPath();
        ctx.arc(0, -30 + f * 0.4, 3.2, 0, Math.PI * 2);
        ctx.fill();
        ctx.restore();
      }

      // CoC Campfire / Squad Gathering Camp + Study Resource Mill
      function drawVillageCampfire(ctx, x, y, t) {
        ctx.save();
        ctx.translate(x, y);
        drawIsoDiamond(ctx, 0, 4, 30, 15, 'rgba(92, 74, 52, 0.55)', 'rgba(145, 118, 82, 0.45)');
        // Stone ring
        for (let a = 0; a < 8; a++) {
          const ang = (a / 8) * Math.PI * 2;
          ctx.fillStyle = a % 2 === 0 ? '#787d73' : '#5e635b';
          ctx.beginPath();
          ctx.arc(Math.cos(ang) * 11, 3 + Math.sin(ang) * 5.5, 3, 0, Math.PI * 2);
          ctx.fill();
        }
        // Logs
        ctx.strokeStyle = '#4e331c';
        ctx.lineWidth = 3;
        ctx.beginPath();
        ctx.moveTo(-6, 5); ctx.lineTo(6, 1);
        ctx.moveTo(-6, 1); ctx.lineTo(6, 5);
        ctx.stroke();
        // Warm glow & gentle flame
        const pulse = Math.sin(t * 7) * 1.5;
        const g = ctx.createRadialGradient(0, 1, 1, 0, 1, 22);
        g.addColorStop(0, 'rgba(242, 184, 86, 0.48)');
        g.addColorStop(1, 'rgba(242, 184, 86, 0)');
        ctx.fillStyle = g;
        ctx.beginPath();
        ctx.arc(0, 1, 22, 0, Math.PI * 2);
        ctx.fill();
        ctx.fillStyle = '#e88b3a';
        ctx.beginPath();
        ctx.moveTo(-5, 3);
        ctx.quadraticCurveTo(0, -11 - pulse, 5, 3);
        ctx.fill();
        ctx.fillStyle = '#fae08c';
        ctx.beginPath();
        ctx.moveTo(-2.5, 3);
        ctx.quadraticCurveTo(0, -6 - pulse * 0.6, 2.5, 3);
        ctx.fill();
        ctx.restore();
      }

      // Study Knowledge Collector (CoC Elixir/Gold Collector vibe, earthy mill)
      function drawStudyMill(ctx, x, y, t, activeFocus) {
        ctx.save();
        ctx.translate(x, y);
        drawIsoDiamond(ctx, 0, 8, 26, 13, 'rgba(62, 78, 56, 0.7)', 'rgba(123, 196, 127, 0.35)');
        drawIsoBox(ctx, 0, 6, 14, 7.5, 22, '#7d6952', '#70604c', '#544738');
        drawIsoPyramidRoof(ctx, 0, -16, 17, 9, 13, '#4f7a53', '#3b5d3e', '#2d4730');
        // Rotating wooden mill blades
        ctx.save();
        ctx.translate(-8, -6);
        ctx.rotate(t * (activeFocus ? 1.8 : 0.65));
        ctx.strokeStyle = '#d4b483';
        ctx.lineWidth = 2;
        for (let i = 0; i < 4; i++) {
          ctx.rotate(Math.PI / 2);
          ctx.beginPath();
          ctx.moveTo(0, 0);
          ctx.lineTo(0, -13);
          ctx.stroke();
          ctx.fillStyle = 'rgba(240, 232, 210, 0.78)';
          ctx.fillRect(1, -12, 4, 8);
        }
        ctx.restore();
        if (activeFocus) {
          ctx.fillStyle = `rgba(123, 196, 127, ${0.45 + Math.sin(t * 4) * 0.25})`;
          ctx.beginPath();
          ctx.arc(0, -32, 3.5, 0, Math.PI * 2);
          ctx.fill();
        }
        ctx.restore();
      }

      // CoC Isometric 3D House Styled by Post
      function drawHouseByPost(ctx, x, y, post, isSelected, isMe, focusing, t) {
        ctx.save();
        ctx.translate(x, y);

        // CoC square-diamond grass & stone building foundation pad
        const padRx = post === 'King' || post === 'Queen' ? 42 : post === 'Minister' ? 37 : 33;
        const padRy = padRx * 0.5;
        drawIsoDiamond(
          ctx, 0, 11, padRx, padRy,
          isSelected ? 'rgba(214, 164, 86, 0.24)' : 'rgba(42, 62, 40, 0.65)',
          isSelected ? '#d6a456' : isMe ? '#7bc47f' : 'rgba(130, 154, 118, 0.35)',
          isSelected ? 2.2 : isMe ? 1.8 : 1
        );
        // Inner stone tile
        drawIsoDiamond(ctx, 0, 11, padRx - 6, padRy - 3, 'rgba(84, 88, 76, 0.45)', null);

        // Soft cast shadow
        ctx.fillStyle = 'rgba(8, 13, 9, 0.34)';
        ctx.beginPath();
        ctx.ellipse(5, 13, padRx * 0.72, padRy * 0.55, 0, 0, Math.PI * 2);
        ctx.fill();

        if (post === 'King' || post === 'Queen') {
          // CoC Grand Royal Keep (2-tier isometric citadel + golden crest flag)
          drawIsoBox(ctx, 0, 10, 26, 13, 18, '#b59469', '#9d7f59', '#755c3d');
          drawIsoPyramidRoof(ctx, 0, -8, 30, 15, 14, post === 'Queen' ? '#a64d3e' : '#96512c', post === 'Queen' ? '#7c362a' : '#6e391d', '#d6a456');
          // Upper royal turret
          drawIsoBox(ctx, 0, -14, 14, 7, 13, '#c4a478', '#ad8c61', '#826745');
          drawIsoPyramidRoof(ctx, 0, -27, 17, 9, 13, post === 'Queen' ? '#b35747' : '#a35b32', post === 'Queen' ? '#853c30' : '#784021', '#e8c06f');
          // Waving royal banner
          const wv = Math.sin(t * 3.5 + x) * 1.8;
          ctx.strokeStyle = '#e8c06f';
          ctx.lineWidth = 1.6;
          ctx.beginPath(); ctx.moveTo(0, -39); ctx.lineTo(0, -52); ctx.stroke();
          ctx.fillStyle = post === 'Queen' ? '#d97a6c' : '#e0b153';
          ctx.beginPath();
          ctx.moveTo(0, -52); ctx.lineTo(12, -49 + wv); ctx.lineTo(0, -45); ctx.closePath();
          ctx.fill();
        } else if (post === 'Minister') {
          // CoC Scholar Villa (stone & sage-green pitched roof + study chimney)
          drawIsoBox(ctx, 0, 10, 23, 11.5, 17, '#998266', '#877054', '#63513b');
          drawIsoPyramidRoof(ctx, 0, -7, 27, 13.5, 16, '#587c53', '#405e3d', '#9dc295');
          // Chimney + gentle smoke
          drawIsoBox(ctx, 11, -13, 4, 2, 10, '#6e6a61', '#5f5b53', '#47443e');
        } else if (post === 'Sipahi') {
          // CoC Guard Barracks (fortified stone fortress with crenellated roof & shield)
          drawIsoBox(ctx, 0, 10, 21, 10.5, 18, '#7c7b71', '#706f66', '#53524b');
          drawIsoPyramidRoof(ctx, 0, -8, 24, 12, 13, '#6b4d33', '#4f3824', '#a3825c');
          // Green guard shield on front-left wall
          ctx.fillStyle = '#7bc47f';
          ctx.beginPath();
          ctx.arc(-9, 3, 4, 0, Math.PI * 2);
          ctx.fill();
          ctx.strokeStyle = '#1d261e';
          ctx.lineWidth = 1;
          ctx.stroke();
        } else {
          // CoC Cozy Woodland Builder/Villager Cottage
          drawIsoBox(ctx, 0, 10, 18, 9, 14, '#927657', '#826649', '#614b34');
          drawIsoPyramidRoof(ctx, 0, -4, 22, 11, 13, '#a4814e', '#7d6037', '#c2a06b');
        }

        // Warm timber door + glowing windows (brighter if actively focusing!)
        ctx.fillStyle = '#332011';
        ctx.beginPath();
        ctx.moveTo(-4, 13); ctx.lineTo(2, 16); ctx.lineTo(2, 6); ctx.lineTo(-4, 3); ctx.closePath();
        ctx.fill();

        const winCol = focusing ? '#9bf09e' : '#f2c97d';
        ctx.fillStyle = winCol;
        ctx.fillRect(6, 2, 4.5, 4.5);
        ctx.fillRect(-13, -1, 4, 4);

        // Chimney smoke puff if focusing or royal
        if (focusing) {
          const sy = ((t * 14 + x) % 20);
          ctx.fillStyle = `rgba(218, 232, 214, ${Math.max(0, 0.48 - sy / 42)})`;
          ctx.beginPath();
          ctx.arc(8 + Math.sin(t * 2 + sy * 0.2) * 3, -24 - sy, 3 + sy * 0.12, 0, Math.PI * 2);
          ctx.fill();
        }

        ctx.restore();
      }

      // CoC Centerpiece Isometric Town Hall
      function drawTownHall(ctx, x, y, lv, t) {
        ctx.save();
        ctx.translate(x, y);

        // Grand stone courtyard diamond
        drawIsoDiamond(ctx, 0, 16, 68, 34, '#4e564a', '#7c8774', 2);
        drawIsoDiamond(ctx, 0, 16, 56, 28, '#5c6457', 'rgba(214, 164, 86, 0.35)', 1.2);

        // Shadow
        ctx.fillStyle = 'rgba(8, 12, 8, 0.38)';
        ctx.beginPath();
        ctx.ellipse(6, 18, 48, 22, 0, 0, Math.PI * 2);
        ctx.fill();

        // Main Stone & Timber Isometric Hall
        drawIsoBox(ctx, 0, 14, 38, 19, 26, '#9c7d5a', '#8d6e4c', '#685035');

        // Corner stone pillars
        ctx.strokeStyle = '#47331f';
        ctx.lineWidth = 2;
        ctx.beginPath();
        ctx.moveTo(0, 33); ctx.lineTo(0, 7);
        ctx.moveTo(-38, 14); ctx.lineTo(-38, -12);
        ctx.moveTo(38, 14); ctx.lineTo(38, -12);
        ctx.stroke();

        // Grand Stepped Terracotta Roof
        drawIsoPyramidRoof(ctx, 0, -12, 44, 22, 23, '#844a2a', '#63351d', '#d6a456');

        // Upper Bell / Watch Cupola
        drawIsoBox(ctx, 0, -24, 15, 7.5, 14, '#a68763', '#967653', '#6e563b');
        drawIsoPyramidRoof(ctx, 0, -38, 18, 9, 15, '#527e50', '#3a5d39', '#8bc98a');

        // Flowing Emerald Flag
        const wave = Math.sin(t * 3.2) * 2.2;
        ctx.strokeStyle = '#e5c16c';
        ctx.lineWidth = 1.8;
        ctx.beginPath(); ctx.moveTo(0, -53); ctx.lineTo(0, -68); ctx.stroke();
        ctx.fillStyle = '#7bc47f';
        ctx.beginPath();
        ctx.moveTo(0, -68);
        ctx.lineTo(17, -64 + wave);
        ctx.lineTo(0, -59);
        ctx.closePath();
        ctx.fill();

        // Grand Arched Gate & Warm Braziers
        ctx.fillStyle = '#2d1c0e';
        ctx.beginPath();
        ctx.moveTo(-8, 28); ctx.lineTo(8, 28); ctx.lineTo(8, 14);
        ctx.arc(0, 14, 8, 0, Math.PI, true);
        ctx.closePath();
        ctx.fill();

        const glow = 0.75 + Math.sin(t * 5) * 0.25;
        ctx.fillStyle = `rgba(245, 207, 130, ${glow})`;
        ctx.beginPath();
        ctx.arc(-20, 17, 3.6, 0, Math.PI * 2);
        ctx.arc(20, 17, 3.6, 0, Math.PI * 2);
        ctx.fill();

        // Crisp CoC Level Shield Plaque
        ctx.fillStyle = 'rgba(18, 24, 19, 0.9)';
        ctx.beginPath();
        ctx.roundRect(-52, 34, 104, 19, 5);
        ctx.fill();
        ctx.strokeStyle = 'rgba(214, 164, 86, 0.55)';
        ctx.lineWidth = 1;
        ctx.stroke();
        ctx.fillStyle = '#f3efe4';
        ctx.font = '600 10.5px ui-sans-serif, system-ui, sans-serif';
        ctx.textAlign = 'center';
        ctx.fillText(`TOWN HALL · LV.${lv}`, 0, 47);

        ctx.restore();
      }

      // CoC 2D Character with Post Gear & Walk Cycle
      function drawCharacter2D(ctx, x, y, opts) {
        const { skin, tunic, post, name, isMe, bob = 0, isNpc = false, isBuilder = false, focusing = false } = opts;
        ctx.save();
        ctx.translate(x, y + bob);

        // Ground shadow
        ctx.fillStyle = 'rgba(0,0,0,0.34)';
        ctx.beginPath();
        ctx.ellipse(0, 9, 7.5, 3.2, 0, 0, Math.PI * 2);
        ctx.fill();

        // Royal cape for King/Queen
        if (post === 'King' || post === 'Queen') {
          ctx.fillStyle = post === 'Queen' ? '#9e4739' : '#854223';
          ctx.beginPath();
          ctx.moveTo(-5, -7); ctx.lineTo(-9, 6); ctx.lineTo(9, 6); ctx.lineTo(5, -7);
          ctx.closePath();
          ctx.fill();
        }

        // Legs
        ctx.fillStyle = '#362a20';
        ctx.fillRect(-4, 2, 3, 7);
        ctx.fillRect(1, 2, 3, 7);

        // Tunic
        ctx.fillStyle = tunic || '#6eb375';
        ctx.beginPath();
        ctx.roundRect(-6, -8, 12, 12, 3.5);
        ctx.fill();

        // Head
        ctx.fillStyle = skin || '#eabfa0';
        ctx.beginPath();
        ctx.arc(0, -13, 5.5, 0, Math.PI * 2);
        ctx.fill();

        // Post / NPC gear
        if (post === 'King' || post === 'Queen') {
          ctx.fillStyle = '#eab854';
          ctx.beginPath();
          ctx.moveTo(-5, -17); ctx.lineTo(-3, -23); ctx.lineTo(0, -19.5); ctx.lineTo(3, -23); ctx.lineTo(5, -17);
          ctx.closePath();
          ctx.fill();
        } else if (post === 'Sipahi') {
          // Spear & round shield
          ctx.strokeStyle = '#c8c4bc';
          ctx.lineWidth = 1.6;
          ctx.beginPath(); ctx.moveTo(8, 8); ctx.lineTo(8, -17); ctx.stroke();
          ctx.fillStyle = '#5fa066';
          ctx.beginPath(); ctx.arc(-7, -2, 3.5, 0, Math.PI * 2); ctx.fill();
        } else if (post === 'Minister') {
          // Scroll in hand
          ctx.fillStyle = '#ede2c8';
          ctx.fillRect(6, -6, 3.5, 7);
        } else if (isNpc) {
          ctx.fillStyle = opts.hat || '#7d6340';
          ctx.beginPath();
          ctx.ellipse(0, -17.5, 7, 2.6, 0, 0, Math.PI * 2);
          ctx.fill();
          if (isBuilder) {
            // Tiny builder hammer
            ctx.strokeStyle = '#a88355';
            ctx.lineWidth = 1.6;
            ctx.beginPath(); ctx.moveTo(7, -1); ctx.lineTo(11, -7); ctx.stroke();
            ctx.fillStyle = '#9aa39d';
            ctx.fillRect(9.5, -9, 4, 3);
          }
        }

        // Active study focus orb
        if (focusing) {
          ctx.fillStyle = '#8be890';
          ctx.beginPath(); ctx.arc(8, -8, 3, 0, Math.PI * 2); ctx.fill();
        }

        // Crisp member nameplate
        if (!isNpc && name) {
          const short = name.split(' ')[0] + (isMe ? ' • You' : '');
          ctx.font = isMe ? '600 10px ui-sans-serif, system-ui, sans-serif' : '500 10px ui-sans-serif, system-ui, sans-serif';
          const w = ctx.measureText(short).width + 12;
          ctx.fillStyle = isMe ? '#5fa066' : 'rgba(18, 24, 19, 0.88)';
          ctx.beginPath();
          ctx.roundRect(-w / 2, -35, w, 14, 4);
          ctx.fill();
          ctx.fillStyle = isMe ? '#0c130d' : '#f0ece1';
          ctx.textAlign = 'center';
          ctx.fillText(short, 0, -25);
        }

        ctx.restore();
      }

      // Render Loop for View 1: Clash-of-Clans Isometric Living Village
      const vCanvas = $('village-canvas');
      const vCtx = vCanvas.getContext('2d');
      let clickableTargets = [];

      function renderVillageFrame(nowMs) {
        const t = nowMs * 0.001;
        if (state.currentView === 'village') {
          const W = vCanvas.width;
          const H = vCanvas.height;
          const siege = Boolean(state.village.siegeActive);

          // 1) Deep Forest Surround
          const bgGrad = vCtx.createRadialGradient(460, 260, 80, 460, 260, 540);
          bgGrad.addColorStop(0, '#365b36');
          bgGrad.addColorStop(0.65, '#29482a');
          bgGrad.addColorStop(1, '#1b301d');
          vCtx.fillStyle = bgGrad;
          vCtx.fillRect(0, 0, W, H);

          // 2) CoC Isometric Clearing Lawn + Subtle Grass Tile Checkerboard
          vCtx.save();
          vCtx.beginPath();
          vCtx.moveTo(460, 32);
          vCtx.lineTo(868, 262);
          vCtx.lineTo(460, 492);
          vCtx.lineTo(52, 262);
          vCtx.closePath();
          vCtx.fillStyle = '#385f38';
          vCtx.fill();
          vCtx.clip();

          // Subtle isometric CoC lawn tiles
          const tileW = 46, tileH = 23;
          for (let gx = -12; gx <= 12; gx++) {
            for (let gy = -12; gy <= 12; gy++) {
              if ((gx + gy) % 2 === 0) {
                const px = 460 + (gx - gy) * (tileW / 2);
                const py = 262 + (gx + gy) * (tileH / 2);
                drawIsoDiamond(vCtx, px, py, tileW / 2, tileH / 2, 'rgba(116, 174, 104, 0.09)', null);
              }
            }
          }
          vCtx.restore();

          // 3) CoC Stone/Timber Perimeter Fortress Wall around the clearing
          const wallColor = siege ? '#755342' : '#7b6c55';
          const wallTop = siege ? '#9e6b54' : '#9c8b70';
          vCtx.strokeStyle = wallColor;
          vCtx.lineWidth = 8;
          vCtx.lineJoin = 'round';
          vCtx.beginPath();
          vCtx.moveTo(460, 42);
          vCtx.lineTo(850, 262);
          vCtx.lineTo(460, 482);
          vCtx.lineTo(70, 262);
          vCtx.closePath();
          vCtx.stroke();
          vCtx.strokeStyle = wallTop;
          vCtx.lineWidth = 2.5;
          vCtx.stroke();

          // 4 Corner CoC Watchtowers
          drawWatchtower(vCtx, 460, 46, siege, t);
          drawWatchtower(vCtx, 838, 258, siege, t);
          drawWatchtower(vCtx, 82, 258, siege, t);

          // South Village Gate & Serene Brook outside the wall
          vCtx.fillStyle = '#38666e';
          vCtx.beginPath();
          vCtx.ellipse(460, 492, 68, 16, 0, 0, Math.PI * 2);
          vCtx.fill();
          // Wooden bridge crossing the brook
          vCtx.fillStyle = '#755537';
          vCtx.fillRect(444, 474, 32, 24);
          vCtx.strokeStyle = '#47301c';
          vCtx.lineWidth = 1.5;
          vCtx.strokeRect(444, 474, 32, 24);

          // 4) Flagstone Paths radiating from Town Hall to all 10 Plots
          vCtx.strokeStyle = 'rgba(122, 100, 72, 0.72)';
          vCtx.lineWidth = 13;
          vCtx.lineCap = 'round';
          HOUSE_PLOTS.forEach((p) => {
            vCtx.beginPath();
            vCtx.moveTo(460, 268);
            vCtx.quadraticCurveTo(460, p.y + 14, p.x, p.y + 14);
            vCtx.stroke();
          });
          vCtx.strokeStyle = 'rgba(156, 132, 98, 0.55)';
          vCtx.lineWidth = 6;
          HOUSE_PLOTS.forEach((p) => {
            vCtx.beginPath();
            vCtx.moveTo(460, 268);
            vCtx.quadraticCurveTo(460, p.y + 14, p.x, p.y + 14);
            vCtx.stroke();
          });

          // 5) CoC Campfire (Left Courtyard) + Study Knowledge Mill (Right Courtyard)
          const anyFocus = state.members.some((m) => !m.detached && m.focusing);
          drawVillageCampfire(vCtx, 336, 268, t);
          drawStudyMill(vCtx, 586, 264, t, anyFocus);

          // 6) Depth-sorted Buildings & Town Hall (back-to-front by Y for true CoC isometric overlap!)
          const activeMembers = state.members.filter((m) => !m.detached);
          clickableTargets = [];
          const drawQueue = [{ kind: 'th', y: 256 }];

          for (let i = 0; i < state.village.maxMembers; i++) {
            const plot = HOUSE_PLOTS[i];
            drawQueue.push({ kind: 'plot', idx: i, plot, member: activeMembers[i], y: plot.y });
          }
          drawQueue.sort((a, b) => a.y - b.y);

          drawQueue.forEach((entry) => {
            if (entry.kind === 'th') {
              drawTownHall(vCtx, 460, 250, state.village.townHallLv || 3, t);
            } else {
              const { plot, member, idx } = entry;
              if (member) {
                const isSel = state.selectedMemberId === member.id;
                drawHouseByPost(vCtx, plot.x, plot.y, member.post, isSel, Boolean(member.isMe), Boolean(member.focusing), t);

                // Resident hero patrolling around their dedicated home
                const walk = heroWalkOffsets[idx];
                const cx = plot.x + Math.cos(t * 0.85 + walk.angle) * walk.radius;
                const cy = plot.y + 27 + Math.sin(t * 0.85 + walk.angle) * 5;
                const bob = Math.abs(Math.sin(t * 4.5 + idx)) * -2.2;

                drawCharacter2D(vCtx, cx, cy, {
                  skin: member.skin,
                  tunic: member.tunic,
                  post: member.post,
                  name: member.name,
                  isMe: member.isMe,
                  focusing: member.focusing,
                  bob,
                });

                clickableTargets.push({ memberId: member.id, x: plot.x, y: plot.y + 6, r: 44 });
              } else {
                drawIsoDiamond(vCtx, plot.x, plot.y + 11, 28, 14, 'rgba(20, 28, 20, 0.45)', 'rgba(130, 152, 118, 0.35)');
                vCtx.fillStyle = '#a6b0a4';
                vCtx.font = '10px ui-monospace, monospace';
                vCtx.textAlign = 'center';
                vCtx.fillText(`Open Plot #${idx + 1}`, plot.x, plot.y + 14);
              }
            }
          });

          // 7) Ambient Wandering Villagers & Builder NPCs
          ambientNpcs.forEach((npc) => {
            const dx = npc.tx - npc.x;
            const dy = npc.ty - npc.y;
            const dist = Math.hypot(dx, dy);
            if (dist < 6) {
              npc.tx = 220 + Math.random() * 480;
              npc.ty = 140 + Math.random() * 250;
            } else {
              npc.x += (dx / dist) * npc.speed;
              npc.y += (dy / dist) * npc.speed;
            }
            const bob = Math.abs(Math.sin(t * 5 + npc.phase)) * -2;
            drawCharacter2D(vCtx, npc.x, npc.y, {
              skin: '#deb592',
              tunic: npc.shirt,
              hat: npc.hat,
              isNpc: true,
              isBuilder: npc.isBuilder,
              bob,
            });
          });

          // 8) Dense CoC Outer Pine Forest Framing the Perimeter
          const sway = Math.sin(t * 1.5) * 1.4;
          [
            [52, 65, 1.15], [118, 48, 0.95], [195, 42, 0.9], [278, 36, 0.82],
            [642, 36, 0.85], [728, 42, 0.95], [805, 52, 1.05], [866, 70, 1.15],
            [42, 160, 1.05], [96, 128, 0.92], [876, 158, 1.08], [824, 128, 0.9],
            [44, 365, 1.08], [108, 396, 0.95], [872, 365, 1.08], [812, 398, 0.92],
            [64, 466, 1.12], [156, 476, 0.96], [250, 484, 0.86],
            [670, 484, 0.88], [764, 476, 0.96], [856, 466, 1.12],
          ].forEach(([tx, ty, sc]) => drawTree(vCtx, tx, ty, sc, sway));

          // 9) Subtle Peaceful Fireflies / Floating Spores (calm ambiance)
          for (let f = 0; f < 6; f++) {
            const fx = 180 + ((f * 137 + t * 10) % 560);
            const fy = 120 + Math.sin(t * 0.9 + f * 2.1) * 110 + 130;
            vCtx.fillStyle = `rgba(218, 240, 186, ${0.22 + Math.sin(t * 2.5 + f) * 0.16})`;
            vCtx.beginPath();
            vCtx.arc(fx, fy, 1.6, 0, Math.PI * 2);
            vCtx.fill();
          }
        }

        // Also animate Boss Raid Arena when visible!
        if (state.currentView === 'boss') {
          renderBossArenaFrame(t);
        }

        requestAnimationFrame(renderVillageFrame);
      }

'''

src = src[:i0] + coc_village_js + src[i1:]
open(ART, "w", encoding="utf-8").write(src)
print("PATCHED OK", len(src), "bytes")
