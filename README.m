```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Paula &amp; Madlin – Engagement Invitation</title>
  <meta name="description" content="You are invited to share in the celebration of Paula & Madlin's engagement on Saturday, January 9th, 2027 at 5:00 PM at Waterfall Ismailia." />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;0,700;1,400;1,500&family=Great+Vibes&family=Inter:wght@400;500;600&display=swap" rel="stylesheet" />
  <style>
    :root {
      --bg-cream: #f8f3eb;
      --bg-blush: #efe5d8;
      --card-bg: #fffdf9;
      --gold: #c49e59;
      --gold-light: #e2c992;
      --gold-dark: #9c7938;
      --seal-main: #7d2536;
      --seal-dark: #541521;
      --seal-highlight: #a83c50;
      --ink: #342624;
      --ink-muted: #695753;
      --whatsapp: #1e7f52;
      --whatsapp-hover: #176642;
      --shadow-soft: 0 24px 60px rgba(52, 38, 36, 0.14);
      --shadow-card: 0 20px 55px rgba(52, 38, 36, 0.12);
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    html, body {
      min-height: 100%;
      width: 100%;
    }

    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      color: var(--ink);
      background:
        radial-gradient(circle at 18% 15%, rgba(226, 201, 146, 0.25), transparent 42%),
        radial-gradient(circle at 82% 85%, rgba(125, 37, 54, 0.08), transparent 46%),
        linear-gradient(160deg, var(--bg-cream) 0%, var(--bg-blush) 100%);
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 24px 16px 36px;
      overflow-x: hidden;
      position: relative;
    }

    /* Subtle floating gold dust canvas */
    #particles {
      position: fixed;
      inset: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
      z-index: 5;
    }

    .stage {
      width: 100%;
      max-width: 520px;
      position: relative;
      z-index: 10;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
    }

    /* ================= ENVELOPE SCREEN ================= */
    .envelope-view {
      width: 100%;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      min-height: 78vh;
      transition: opacity 0.65s ease, transform 0.7s cubic-bezier(0.22, 1, 0.36, 1);
    }

    .envelope-view.is-hidden {
      opacity: 0;
      transform: scale(0.94) translateY(20px);
      pointer-events: none;
      position: absolute;
      inset: 0;
    }

    .pre-header {
      text-align: center;
      margin-bottom: 28px;
      animation: fadeDown 0.9s ease both;
    }

    .pre-eyebrow {
      font-size: 0.72rem;
      letter-spacing: 0.28em;
      text-transform: uppercase;
      color: var(--gold-dark);
      font-weight: 600;
      margin-bottom: 8px;
    }

    .pre-names {
      font-family: 'Great Vibes', cursive;
      font-size: clamp(2.4rem, 7vw, 3.2rem);
      color: var(--seal-main);
      line-height: 1.1;
      font-weight: 400;
    }

    .envelope-wrapper {
      perspective: 1200px;
      width: min(360px, 92vw);
      cursor: pointer;
      user-select: none;
      -webkit-tap-highlight-color: transparent;
      animation: floatSoft 4.2s ease-in-out infinite;
    }

    .envelope-wrapper.is-opening {
      animation: none;
    }

    .envelope {
      position: relative;
      width: 100%;
      aspect-ratio: 1.48 / 1;
      background: linear-gradient(145deg, #fbf7f0 0%, #ede2d1 100%);
      border-radius: 10px;
      box-shadow: var(--shadow-soft), inset 0 0 0 1px rgba(196, 158, 89, 0.32);
      overflow: visible;
    }

    /* Inner letter peeking up */
    .envelope-letter {
      position: absolute;
      left: 6%;
      right: 6%;
      bottom: 8%;
      top: 10%;
      background: var(--card-bg);
      border-radius: 6px;
      border: 1px solid rgba(196, 158, 89, 0.45);
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      text-align: center;
      padding: 16px;
      transition: transform 0.9s cubic-bezier(0.22, 1, 0.36, 1) 0.25s;
      z-index: 2;
      box-shadow: 0 6px 20px rgba(52, 38, 36, 0.08);
    }

    .envelope-letter-inner {
      border: 1px solid rgba(196, 158, 89, 0.35);
      width: 100%;
      height: 100%;
      border-radius: 4px;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 10px;
    }

    .envelope-letter span {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: 1.15rem;
      letter-spacing: 0.08em;
      color: var(--ink);
      font-style: italic;
    }

    .envelope-wrapper.is-opening .envelope-letter {
      transform: translateY(-58%);
    }

    /* Side and bottom folds */
    .envelope-folds {
      position: absolute;
      inset: 0;
      border-radius: 10px;
      overflow: hidden;
      z-index: 3;
      pointer-events: none;
    }

    .envelope-fold-left {
      position: absolute;
      inset: 0;
      background: linear-gradient(110deg, #efe4d2 0%, #f6efe3 100%);
      clip-path: polygon(0 0, 52% 52%, 0 100%);
    }

    .envelope-fold-right {
      position: absolute;
      inset: 0;
      background: linear-gradient(250deg, #eadcc6 0%, #f5ede0 100%);
      clip-path: polygon(100% 0, 48% 52%, 100% 100%);
    }

    .envelope-fold-bottom {
      position: absolute;
      inset: 0;
      background: linear-gradient(180deg, #f9f4eb 0%, #e7d9c2 100%);
      clip-path: polygon(0 100%, 50% 42%, 100% 100%);
      filter: drop-shadow(0 -2px 6px rgba(52, 38, 36, 0.09));
    }

    /* Gold trim inside envelope bottom */
    .envelope-trim {
      position: absolute;
      inset: 8px;
      border: 1px solid rgba(196, 158, 89, 0.25);
      border-radius: 6px;
      z-index: 4;
      pointer-events: none;
    }

    /* Top Flap */
    .envelope-flap {
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 58%;
      transform-origin: top center;
      transform-style: preserve-3d;
      transition: transform 0.78s cubic-bezier(0.32, 0.04, 0.25, 1);
      z-index: 5;
      pointer-events: none;
    }

    .envelope-flap::before {
      content: '';
      position: absolute;
      inset: 0;
      background: linear-gradient(180deg, #fdfaf4 0%, #ecdfc9 100%);
      clip-path: polygon(0 0, 100% 0, 50% 100%);
      filter: drop-shadow(0 6px 10px rgba(52, 38, 36, 0.14));
    }

    .envelope-wrapper.is-opening .envelope-flap {
      transform: rotateX(180deg);
      z-index: 1;
    }

    /* Wax Seal Button */
    .wax-seal {
      position: absolute;
      left: 50%;
      top: 56%;
      transform: translate(-50%, -50%);
      width: 78px;
      height: 78px;
      border-radius: 50%;
      border: none;
      cursor: pointer;
      z-index: 6;
      background:
        radial-gradient(circle at 32% 28%, var(--seal-highlight) 0%, var(--seal-main) 52%, var(--seal-dark) 100%);
      box-shadow:
        0 10px 22px rgba(84, 21, 33, 0.38),
        0 2px 5px rgba(0, 0, 0, 0.22),
        inset 0 2px 4px rgba(255, 215, 215, 0.3),
        inset 0 -3px 6px rgba(40, 8, 15, 0.5);
      display: flex;
      align-items: center;
      justify-content: center;
      transition: transform 0.28s ease, opacity 0.45s ease, box-shadow 0.28s ease;
    }

    .wax-seal::before {
      content: '';
      position: absolute;
      inset: 7px;
      border-radius: 50%;
      border: 1.5px solid rgba(235, 206, 150, 0.65);
      box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.35);
    }

    .wax-seal::after {
      content: '';
      position: absolute;
      inset: -6px;
      border-radius: 50%;
      border: 1.5px solid rgba(196, 158, 89, 0.45);
      animation: sealPulse 2.2s ease-out infinite;
    }

    .wax-seal:hover {
      transform: translate(-50%, -50%) scale(1.06);
      box-shadow:
        0 14px 28px rgba(84, 21, 33, 0.44),
        inset 0 2px 5px rgba(255, 215, 215, 0.35);
    }

    .wax-seal:focus-visible {
      outline: 3px solid var(--gold);
      outline-offset: 4px;
    }

    .seal-monogram {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: 1.18rem;
      font-weight: 700;
      letter-spacing: 0.04em;
      color: #f3dfb6;
      text-shadow: 0 1px 2px rgba(40, 8, 15, 0.6);
      position: relative;
      z-index: 1;
    }

    .envelope-wrapper.is-opening .wax-seal {
      transform: translate(-50%, -50%) scale(0.7);
      opacity: 0;
      pointer-events: none;
    }

    .tap-hint {
      margin-top: 26px;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-size: 0.88rem;
      letter-spacing: 0.14em;
      text-transform: uppercase;
      color: var(--ink-muted);
      font-weight: 500;
      background: rgba(255, 253, 249, 0.7);
      padding: 10px 20px;
      border-radius: 999px;
      border: 1px solid rgba(196, 158, 89, 0.35);
      backdrop-filter: blur(4px);
      cursor: pointer;
      transition: background 0.25s ease, color 0.25s ease;
    }

    .tap-hint:hover {
      background: rgba(255, 253, 249, 0.95);
      color: var(--seal-main);
    }

    /* ================= INVITATION CARD ================= */
    .invitation-view {
      width: 100%;
      opacity: 0;
      transform: translateY(28px) scale(0.97);
      pointer-events: none;
      display: none;
      transition: opacity 0.8s ease, transform 0.85s cubic-bezier(0.22, 1, 0.36, 1);
    }

    .invitation-view.is-visible {
      display: block;
    }

    .invitation-view.is-animated {
      opacity: 1;
      transform: translateY(0) scale(1);
      pointer-events: auto;
    }

    .card {
      background: var(--card-bg);
      border-radius: 20px;
      padding: 14px;
      box-shadow: var(--shadow-card);
      position: relative;
      border: 1px solid rgba(196, 158, 89, 0.35);
    }

    .card-frame {
      border: 1.25px solid rgba(196, 158, 89, 0.55);
      border-radius: 13px;
      padding: 36px 26px 32px;
      text-align: center;
      position: relative;
      overflow: hidden;
      background:
        radial-gradient(circle at top center, rgba(226, 201, 146, 0.14), transparent 55%),
        radial-gradient(circle at bottom center, rgba(125, 37, 54, 0.04), transparent 50%),
        var(--card-bg);
    }

    /* Delicate corner ornaments */
    .corner {
      position: absolute;
      width: 48px;
      height: 48px;
      pointer-events: none;
      opacity: 0.72;
    }

    .corner-tl { top: 8px; left: 8px; }
    .corner-tr { top: 8px; right: 8px; transform: scaleX(-1); }
    .corner-bl { bottom: 8px; left: 8px; transform: scaleY(-1); }
    .corner-br { bottom: 8px; right: 8px; transform: scale(-1, -1); }

    .card-badge {
      display: inline-block;
      font-size: 0.68rem;
      letter-spacing: 0.28em;
      text-transform: uppercase;
      color: var(--gold-dark);
      font-weight: 600;
      margin-bottom: 12px;
    }

    .card-title {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: clamp(2.15rem, 6.5vw, 2.75rem);
      font-weight: 600;
      color: var(--seal-main);
      line-height: 1.1;
      margin-bottom: 12px;
    }

    .card-subtitle {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: 1.24rem;
      line-height: 1.48;
      color: var(--ink-muted);
      max-width: 340px;
      margin: 0 auto 22px;
      font-style: italic;
    }

    .divider {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 12px;
      margin: 18px auto;
      max-width: 240px;
    }

    .divider-line {
      flex: 1;
      height: 1px;
      background: linear-gradient(90deg, transparent, var(--gold), transparent);
    }

    .divider-icon {
      color: var(--gold);
      font-size: 0.95rem;
      line-height: 1;
    }

    /* Date & Time block */
    .event-block {
      margin: 22px 0;
    }

    .event-day {
      font-size: 0.78rem;
      letter-spacing: 0.26em;
      text-transform: uppercase;
      color: var(--gold-dark);
      font-weight: 600;
      margin-bottom: 6px;
    }

    .event-date {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: clamp(1.9rem, 5.5vw, 2.35rem);
      font-weight: 600;
      color: var(--ink);
      line-height: 1.18;
      margin-bottom: 4px;
    }

    .event-time {
      font-size: 1rem;
      color: var(--ink-muted);
      letter-spacing: 0.06em;
      font-weight: 500;
    }

    /* Venue block */
    .venue-block {
      background: rgba(248, 243, 235, 0.78);
      border: 1px solid rgba(196, 158, 89, 0.28);
      border-radius: 12px;
      padding: 18px 16px;
      margin: 22px auto;
      max-width: 340px;
    }

    .venue-room {
      font-size: 0.76rem;
      letter-spacing: 0.24em;
      text-transform: uppercase;
      color: var(--gold-dark);
      font-weight: 600;
      margin-bottom: 5px;
    }

    .venue-name {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: 1.55rem;
      font-weight: 600;
      color: var(--ink);
      margin-bottom: 14px;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      padding: 11px 22px;
      border-radius: 999px;
      font-family: 'Inter', sans-serif;
      font-size: 0.88rem;
      font-weight: 500;
      letter-spacing: 0.03em;
      text-decoration: none;
      cursor: pointer;
      border: none;
      transition: transform 0.2s ease, background 0.25s ease, box-shadow 0.25s ease;
    }

    .btn:active {
      transform: scale(0.97);
    }

    .btn-location {
      background: var(--seal-main);
      color: #fffdf9;
      box-shadow: 0 8px 18px rgba(125, 37, 54, 0.22);
    }

    .btn-location:hover {
      background: #671c2b;
      transform: translateY(-1px);
    }

    .wish-line {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: 1.2rem;
      font-style: italic;
      color: var(--ink-muted);
      margin: 22px auto 8px;
    }

    .couple-names {
      font-family: 'Great Vibes', cursive;
      font-size: clamp(2.6rem, 8vw, 3.35rem);
      color: var(--seal-main);
      line-height: 1.15;
      margin: 4px 0 22px;
      font-weight: 400;
    }

    /* Countdown */
    .countdown-wrap {
      margin-top: 10px;
      padding-top: 20px;
      border-top: 1px solid rgba(196, 158, 89, 0.28);
    }

    .countdown-label {
      font-size: 0.7rem;
      letter-spacing: 0.24em;
      text-transform: uppercase;
      color: var(--gold-dark);
      font-weight: 600;
      margin-bottom: 14px;
    }

    .countdown-grid {
      display: grid;
      grid-template-columns: repeat(4, minmax(0, 1fr));
      gap: 8px;
      max-width: 360px;
      margin: 0 auto;
    }

    .time-box {
      background: rgba(248, 243, 235, 0.9);
      border: 1px solid rgba(196, 158, 89, 0.32);
      border-radius: 10px;
      padding: 12px 4px 10px;
    }

    .time-num {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: clamp(1.6rem, 5vw, 2rem);
      font-weight: 700;
      color: var(--seal-main);
      line-height: 1;
      font-variant-numeric: tabular-nums;
    }

    .time-unit {
      font-size: 0.68rem;
      text-transform: uppercase;
      letter-spacing: 0.12em;
      color: var(--ink-muted);
      margin-top: 5px;
      display: block;
    }

    .countdown-done {
      font-family: 'Cormorant Garamond', Georgia, serif;
      font-size: 1.45rem;
      font-style: italic;
      color: var(--seal-main);
      padding: 8px 0;
      display: none;
    }

    /* Share Actions */
    .share-actions {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: center;
      gap: 10px;
      margin-top: 26px;
    }

    .btn-whatsapp {
      background: var(--whatsapp);
      color: #ffffff;
      box-shadow: 0 8px 18px rgba(30, 127, 82, 0.22);
    }

    .btn-whatsapp:hover {
      background: var(--whatsapp-hover);
      transform: translateY(-1px);
    }

    .btn-copy {
      background: transparent;
      color: var(--ink);
      border: 1px solid rgba(196, 158, 89, 0.65);
    }

    .btn-copy:hover {
      background: rgba(248, 243, 235, 0.95);
      border-color: var(--gold-dark);
    }

    .replay-btn {
      margin-top: 18px;
      background: none;
      border: none;
      color: var(--ink-muted);
      font-size: 0.8rem;
      letter-spacing: 0.08em;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 6px 12px;
      border-radius: 999px;
      transition: color 0.2s ease, background 0.2s ease;
    }

    .replay-btn:hover {
      color: var(--seal-main);
      background: rgba(255, 253, 249, 0.65);
    }

    .card-footer-wrap {
      display: flex;
      justify-content: center;
    }

    /* Toast */
    .toast {
      position: fixed;
      bottom: 24px;
      left: 50%;
      transform: translateX(-50%) translateY(20px);
      background: var(--ink);
      color: #fffdf9;
      padding: 10px 20px;
      border-radius: 999px;
      font-size: 0.84rem;
      font-weight: 500;
      box-shadow: 0 12px 28px rgba(0, 0, 0, 0.24);
      opacity: 0;
      pointer-events: none;
      z-index: 50;
      transition: opacity 0.25s ease, transform 0.25s ease;
    }

    .toast.is-show {
      opacity: 1;
      transform: translateX(-50%) translateY(0);
    }

    /* Animations */
    @keyframes floatSoft {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-7px); }
    }

    @keyframes sealPulse {
      0% { transform: scale(1); opacity: 0.75; }
      100% { transform: scale(1.38); opacity: 0; }
    }

    @keyframes fadeDown {
      from { opacity: 0; transform: translateY(-12px); }
      to { opacity: 1; transform: translateY(0); }
    }

    @media (max-width: 420px) {
      .card-frame {
        padding: 30px 18px 26px;
      }
      .wax-seal {
        width: 68px;
        height: 68px;
      }
      .seal-monogram {
        font-size: 1.05rem;
      }
      .share-actions .btn {
        width: 100%;
      }
    }

    @media (prefers-reduced-motion: reduce) {
      .envelope-wrapper, .wax-seal::after {
        animation: none;
      }
      .envelope-flap, .envelope-letter, .invitation-view, .envelope-view {
        transition: none;
      }
    }
  </style>
</head>
<body>
  <canvas id="particles" aria-hidden="true"></canvas>

  <main class="stage">
    <!-- Stage 1: Closed Envelope -->
    <section class="envelope-view" id="envelopeView" aria-label="Closed engagement invitation envelope">
      <div class="pre-header">
        <div class="pre-eyebrow">Engagement Celebration</div>
        <h1 class="pre-names">Paula &amp; Madlin</h1>
      </div>

      <div class="envelope-wrapper" id="envelopeWrapper">
        <div class="envelope">
          <div class="envelope-letter">
            <div class="envelope-letter-inner">
              <span>You are invited!</span>
            </div>
          </div>
          <div class="envelope-folds">
            <div class="envelope-fold-left"></div>
            <div class="envelope-fold-right"></div>
            <div class="envelope-fold-bottom"></div>
          </div>
          <div class="envelope-trim"></div>
          <div class="envelope-flap"></div>
          <button
            type="button"
            class="wax-seal"
            id="openSealBtn"
            aria-label="Tap the seal to open the invitation"
          >
            <span class="seal-monogram">P &amp; M</span>
          </button>
        </div>
      </div>

      <button type="button" class="tap-hint" id="tapHintBtn">
        <span>Tap the seal to open</span>
      </button>
    </section>

    <!-- Stage 2: Opened Invitation Card -->
    <section class="invitation-view" id="invitationView" aria-label="Engagement invitation details">
      <article class="card">
        <div class="card-frame">
          <!-- Ornate SVG corners -->
          <svg class="corner corner-tl" viewBox="0 0 60 60" fill="none" aria-hidden="true">
            <path d="M4 56V20C4 11.163 11.163 4 20 4H56" stroke="#c49e59" stroke-width="1.2" />
            <path d="M12 42V22C12 16.477 16.477 12 22 12H42" stroke="#c49e59" stroke-width="0.9" stroke-dasharray="2 3" />
            <circle cx="12" cy="12" r="2.2" fill="#c49e59" />
          </svg>
          <svg class="corner corner-tr" viewBox="0 0 60 60" fill="none" aria-hidden="true">
            <path d="M4 56V20C4 11.163 11.163 4 20 4H56" stroke="#c49e59" stroke-width="1.2" />
            <path d="M12 42V22C12 16.477 16.477 12 22 12H42" stroke="#c49e59" stroke-width="0.9" stroke-dasharray="2 3" />
            <circle cx="12" cy="12" r="2.2" fill="#c49e59" />
          </svg>
          <svg class="corner corner-bl" viewBox="0 0 60 60" fill="none" aria-hidden="true">
            <path d="M4 56V20C4 11.163 11.163 4 20 4H56" stroke="#c49e59" stroke-width="1.2" />
            <path d="M12 42V22C12 16.477 16.477 12 22 12H42" stroke="#c49e59" stroke-width="0.9" stroke-dasharray="2 3" />
            <circle cx="12" cy="12" r="2.2" fill="#c49e59" />
          </svg>
          <svg class="corner corner-br" viewBox="0 0 60 60" fill="none" aria-hidden="true">
            <path d="M4 56V20C4 11.163 11.163 4 20 4H56" stroke="#c49e59" stroke-width="1.2" />
            <path d="M12 42V22C12 16.477 16.477 12 22 12H42" stroke="#c49e59" stroke-width="0.9" stroke-dasharray="2 3" />
            <circle cx="12" cy="12" r="2.2" fill="#c49e59" />
          </svg>

          <div class="card-badge">Engagement Invitation</div>
          <h2 class="card-title">You are invited!</h2>
          <p class="card-subtitle">
            We invite you to share in the celebration of our engagement.
          </p>

          <div class="divider" aria-hidden="true">
            <span class="divider-line"></span>
            <span class="divider-icon">&#10022;</span>
            <span class="divider-line"></span>
          </div>

          <div class="event-block">
            <div class="event-day">Saturday</div>
            <div class="event-date">January 9th, 2027</div>
            <div class="event-time">at 5:00 PM</div>
          </div>

          <div class="venue-block">
            <div class="venue-room">Ballroom</div>
            <div class="venue-name">Waterfall Ismailia</div>
            <a
              class="btn btn-location"
              href="https://www.google.com/maps/search/?api=1&query=Waterfall+Ismailia"
              target="_blank"
              rel="noopener noreferrer"
            >
              <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                <circle cx="12" cy="10" r="3"></circle>
              </svg>
              <span>Open location</span>
            </a>
          </div>

          <p class="wish-line">Your presence would make us happy.</p>
          <div class="couple-names">Paula &amp; Madlin</div>

          <div class="countdown-wrap">
            <div class="countdown-label">Counting down to the celebration</div>
            <div class="countdown-grid" id="countdownGrid" aria-live="off">
              <div class="time-box">
                <span class="time-num" id="cdDays">00</span>
                <span class="time-unit">days</span>
              </div>
              <div class="time-box">
                <span class="time-num" id="cdHours">00</span>
                <span class="time-unit">hours</span>
              </div>
              <div class="time-box">
                <span class="time-num" id="cdMinutes">00</span>
                <span class="time-unit">minutes</span>
              </div>
              <div class="time-box">
                <span class="time-num" id="cdSeconds">00</span>
                <span class="time-unit">seconds</span>
              </div>
            </div>
            <div class="countdown-done" id="countdownDone">
              Today is the celebration!
            </div>
          </div>

          <div class="share-actions">
            <a
              class="btn btn-whatsapp"
              id="whatsappBtn"
              href="https://wa.me/?text=You%20are%20invited%20to%20Paula%20%26%20Madlin%E2%80%99s%20engagement%20celebration%20%E2%80%93%20Saturday%2C%20January%209th%2C%202027%20at%205%3A00%20PM."
              target="_blank"
              rel="noopener noreferrer"
            >
              <svg width="17" height="17" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                <path d="M12.04 2C6.58 2 2.13 6.45 2.13 11.91c0 1.75.46 3.45 1.32 4.95L2.05 22l5.25-1.38c1.45.79 3.08 1.21 4.74 1.21 5.46 0 9.91-4.45 9.91-9.91C21.95 6.45 17.5 2 12.04 2zm5.79 14.12c-.24.68-1.42 1.3-1.95 1.38-.5.07-1.13.11-1.82-.11-.42-.13-.96-.31-1.65-.61-2.9-1.25-4.79-4.18-4.93-4.37-.14-.2-1.18-1.57-1.18-2.99 0-1.42.75-2.12 1.01-2.41.26-.29.58-.36.77-.36.19 0 .39 0 .56.01.18.01.42-.07.66.5.24.58.82 2 .89 2.15.07.14.12.31.02.5-.1.2-.14.31-.29.48-.14.17-.3.38-.43.51-.14.14-.29.3-.13.58.17.29.74 1.22 1.59 1.98 1.09.97 2.01 1.27 2.3 1.42.29.14.46.12.63-.07.17-.2.72-.84.91-1.13.19-.29.39-.24.65-.14.26.1 1.68.79 1.97.94.29.14.48.22.55.34.07.12.07.7-.17 1.38z" />
              </svg>
              <span>Send on WhatsApp</span>
            </a>

            <button type="button" class="btn btn-copy" id="copyLinkBtn">
              <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <rect x="9" y="9" width="13" height="13" rx="2" ry="2"></rect>
                <path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"></path>
              </svg>
              <span>Copy link</span>
            </button>
          </div>
        </div>
      </article>

      <div class="card-footer-wrap">
        <button type="button" class="replay-btn" id="replayBtn">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <polyline points="1 4 1 10 7 10"></polyline>
            <path d="M3.51 15a9 9 0 1 0 2.13-9.36L1 10"></path>
          </svg>
          <span>Close envelope</span>
        </button>
      </div>
    </section>
  </main>

  <div class="toast" id="toast" role="status" aria-live="polite"></div>

  <script>
    (function () {
      // Event target: Saturday, January 9, 2027 at 5:00 PM (Egypt Standard Time UTC+2)
      var TARGET_TIME = new Date('2027-01-09T17:00:00+02:00').getTime();

      var envelopeView = document.getElementById('envelopeView');
      var envelopeWrapper = document.getElementById('envelopeWrapper');
      var openSealBtn = document.getElementById('openSealBtn');
      var tapHintBtn = document.getElementById('tapHintBtn');
      var invitationView = document.getElementById('invitationView');
      var replayBtn = document.getElementById('replayBtn');
      var whatsappBtn = document.getElementById('whatsappBtn');
      var copyLinkBtn = document.getElementById('copyLinkBtn');
      var toast = document.getElementById('toast');

      var cdDays = document.getElementById('cdDays');
      var cdHours = document.getElementById('cdHours');
      var cdMinutes = document.getElementById('cdMinutes');
      var cdSeconds = document.getElementById('cdSeconds');
      var countdownGrid = document.getElementById('countdownGrid');
      var countdownDone = document.getElementById('countdownDone');

      var isOpened = false;
      var countdownTimer = null;
      var toastTimer = null;

      // Build WhatsApp share URL dynamically using current hosted URL when available
      function getShareUrl() {
        var href = window.location.href;
        if (href && /^https?:\/\//i.test(href)) {
          return href;
        }
        return '';
      }

      function updateWhatsAppLink() {
        var shareUrl = getShareUrl();
        var baseText = 'You are invited to Paula & Madlin\u2019s engagement celebration \u2013 Saturday, January 9th, 2027 at 5:00 PM at Waterfall Ismailia.';
        var fullText = shareUrl ? baseText + ' ' + shareUrl : baseText;
        whatsappBtn.href = 'https://wa.me/?text=' + encodeURIComponent(fullText);
      }

      function showToast(message) {
        toast.textContent = message;
        toast.classList.add('is-show');
        if (toastTimer) clearTimeout(toastTimer);
        toastTimer = setTimeout(function () {
          toast.classList.remove('is-show');
        }, 2600);
      }

      function pad(num) {
        return String(num).padStart(2, '0');
      }

      function updateCountdown() {
        var now = Date.now();
        var diff = TARGET_TIME - now;

        if (diff <= 0) {
          countdownGrid.style.display = 'none';
          countdownDone.style.display = 'block';
          if (countdownTimer) {
            clearInterval(countdownTimer);
            countdownTimer = null;
          }
          return;
        }

        countdownGrid.style.display = 'grid';
        countdownDone.style.display = 'none';

        var days = Math.floor(diff / (1000 * 60 * 60 * 24));
        var hours = Math.floor((diff / (1000 * 60 * 60)) % 24);
        var minutes = Math.floor((diff / (1000 * 60)) % 60);
        var seconds = Math.floor((diff / 1000) % 60);

        cdDays.textContent = String(days);
        cdHours.textContent = pad(hours);
        cdMinutes.textContent = pad(minutes);
        cdSeconds.textContent = pad(seconds);
      }

      function startCountdown() {
        if (countdownTimer) clearInterval(countdownTimer);
        updateCountdown();
        countdownTimer = setInterval(updateCountdown, 1000);
      }

      // Subtle floating gold shimmer particles
      var canvas = document.getElementById('particles');
      var ctx = canvas.getContext('2d');
      var particles = [];
      var animFrame = null;

      function resizeCanvas() {
        canvas.width = window.innerWidth;
        canvas.height = window.innerHeight;
      }

      function spawnBurst() {
        var cx = window.innerWidth / 2;
        var cy = window.innerHeight / 2;
        for (var i = 0; i < 42; i++) {
          var angle = (Math.PI * 2 * i) / 42 + (Math.random() - 0.5) * 0.3;
          var speed = 1.6 + Math.random() * 4.2;
          particles.push({
            x: cx,
            y: cy,
            vx: Math.cos(angle) * speed,
            vy: Math.sin(angle) * speed - 1.5,
            size: 2 + Math.random() * 3.8,
            alpha: 1,
            decay: 0.008 + Math.random() * 0.012,
            color: i % 3 === 0 ? '#7d2536' : (i % 2 === 0 ? '#c49e59' : '#e6cf9b')
          });
        }
        if (!animFrame) loopParticles();
      }

      function loopParticles() {
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        for (var i = particles.length - 1; i >= 0; i--) {
          var p = particles[i];
          p.x += p.vx;
          p.y += p.vy;
          p.vy += 0.055;
          p.alpha -= p.decay;
          if (p.alpha <= 0) {
            particles.splice(i, 1);
            continue;
          }
          ctx.globalAlpha = p.alpha;
          ctx.fillStyle = p.color;
          ctx.beginPath();
          ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2);
          ctx.fill();
        }
        ctx.globalAlpha = 1;
        if (particles.length > 0) {
          animFrame = requestAnimationFrame(loopParticles);
        } else {
          animFrame = null;
        }
      }

      function openInvitation() {
        if (isOpened) return;
        isOpened = true;
        envelopeWrapper.classList.add('is-opening');
        spawnBurst();

        setTimeout(function () {
          envelopeView.classList.add('is-hidden');
          invitationView.classList.add('is-visible');
          requestAnimationFrame(function () {
            requestAnimationFrame(function () {
              invitationView.classList.add('is-animated');
            });
          });
        }, 720);
      }

      function closeInvitation() {
        isOpened = false;
        invitationView.classList.remove('is-animated');
        setTimeout(function () {
          invitationView.classList.remove('is-visible');
          envelopeView.classList.remove('is-hidden');
          envelopeWrapper.classList.remove('is-opening');
          window.scrollTo({ top: 0, behavior: 'smooth' });
        }, 380);
      }

      function fallbackCopy(text) {
        var area = document.createElement('textarea');
        area.value = text;
        area.setAttribute('readonly', '');
        area.style.position = 'fixed';
        area.style.left = '-9999px';
        document.body.appendChild(area);
        area.select();
        try {
          var ok = document.execCommand('copy');
          showToast(ok ? 'Invitation link copied!' : 'Copy the URL from your browser bar.');
        } catch (err) {
          showToast('Copy the URL from your browser bar.');
        }
        document.body.removeChild(area);
      }

      copyLinkBtn.addEventListener('click', function () {
        var url = getShareUrl() || window.location.href;
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(url).then(function () {
            showToast('Invitation link copied!');
          }).catch(function () {
            fallbackCopy(url);
          });
        } else {
          fallbackCopy(url);
        }
      });

      openSealBtn.addEventListener('click', openInvitation);
      tapHintBtn.addEventListener('click', openInvitation);
      envelopeWrapper.addEventListener('click', function (e) {
        if (e.target !== openSealBtn) {
          openInvitation();
        }
      });
      replayBtn.addEventListener('click', closeInvitation);

      window.addEventListener('resize', resizeCanvas);
      resizeCanvas();
      updateWhatsAppLink();
      startCountdown();
    })();
  </script>
</body>
</html>
```
