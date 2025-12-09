<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8" />
  <title>산정특례 안내 챗봇 - 의부뚝</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />

  <!-- 한글용 깔끔한 폰트 -->
  <link
    href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;500;600;700&display=swap"
    rel="stylesheet"
  />

  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: "Noto Sans KR", -apple-system, BlinkMacSystemFont, "Segoe UI",
        system-ui, sans-serif;
      background: radial-gradient(circle at top left, #e0ecff 0, #f3f4f8 45%, #eef2ff 100%);
      color: #111827;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    /* 메인 영역 (가운데 카드) */
    main {
      flex: 1;
      max-width: 960px;
      margin: 0 auto;
      padding: 72px 20px 140px;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .hero-card {
      width: 100%;
      max-width: 720px;
      background: #ffffffdd;
      backdrop-filter: blur(8px);
      border-radius: 24px;
      box-shadow: 0 22px 50px rgba(15, 23, 42, 0.22);
      padding: 32px 28px 28px;
      border: 1px solid rgba(148, 163, 184, 0.2);
    }

    .hero-badge {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      font-size: 11px;
      padding: 4px 10px;
      border-radius: 999px;
      background: #eef2ff;
      color: #4f46e5;
      margin-bottom: 14px;
    }

    .hero-badge span {
      font-size: 13px;
    }

    .hero-title-row {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 10px;
    }

    .hero-emoji {
      font-size: 30px;
    }

    h1 {
      font-size: 26px;
      font-weight: 700;
      letter-spacing: -0.02em;
    }

    .hero-sub {
      font-size: 14px;
      color: #4b5563;
      line-height: 1.7;
      margin-bottom: 18px;
    }

    .hero-points {
      font-size: 13px;
      color: #6b7280;
      line-height: 1.7;
      margin-bottom: 20px;
    }

    .hero-points li {
      list-style: none;
      margin-bottom: 4px;
    }

    .hero-points li::before {
      content: "•";
      margin-right: 6px;
      color: #4f46e5;
    }

    .hero-actions {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 10px 16px;
    }

    .hero-button {
      border: none;
      border-radius: 999px;
      padding: 10px 18px;
      font-size: 14px;
      font-weight: 600;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      cursor: pointer;
      background: linear-gradient(135deg, #2563eb, #4f46e5);
      color: #f9fafb;
      box-shadow: 0 12px 30px rgba(37, 99, 235, 0.4);
      transition: transform 0.16s ease, box-shadow 0.16s ease, opacity 0.16s ease;
    }

    .hero-button:hover {
      transform: translateY(-1px);
      box-shadow: 0 16px 38px rgba(37, 99, 235, 0.5);
    }

    .hero-button:active {
      transform: translateY(0);
      box-shadow: 0 10px 25px rgba(37, 99, 235, 0.35);
    }

    .hero-caption {
      font-size: 12px;
      color: #9ca3af;
    }

    /* ========= 플로팅 버튼 (🩺) ========= */
    .chatbot-fab {
      position: fixed;
      right: 30px;
      bottom: 30px;
      width: 64px;
      height: 64px;
      border-radius: 999px;
      border: none;
      cursor: pointer;
      background: linear-gradient(135deg, #2563eb, #4f46e5);
      box-shadow: 0 14px 32px rgba(15, 23, 42, 0.45);
      display: flex;
      align-items: center;
      justify-content: center;
      transition: transform 0.18s ease, box-shadow 0.18s ease, opacity 0.18s ease;
      z-index: 999;
    }

    .chatbot-fab:hover {
      transform: translateY(-2px);
      box-shadow: 0 18px 40px rgba(15, 23, 42, 0.55);
    }

    .chatbot-fab:active {
      transform: translateY(0);
      box-shadow: 0 11px 26px rgba(15, 23, 42, 0.4);
    }

    .chatbot-fab-icon {
      font-size: 28px;
      color: #fff;
    }

    /* ========= 배경 오버레이 ========= */
    .chatbot-overlay {
      position: fixed;
      inset: 0;
      background: rgba(15, 23, 42, 0.28);
      backdrop-filter: blur(4px);
      opacity: 0;
      visibility: hidden;
      transition: opacity 0.2s ease, visibility 0.2s ease;
      z-index: 998;
    }

    .chatbot-overlay.open {
      opacity: 1;
      visibility: visible;
    }

    /* ========= 챗봇 카드 (큰 모달, 가운데 쪽) ========= */
    .chatbot-container {
      position: fixed;
      left: 50%;
      bottom: 8vh;
      width: min(720px, 100% - 32px);
      height: min(80vh, 640px);
      background: #ffffff;
      border-radius: 24px;
      box-shadow: 0 26px 70px rgba(15, 23, 42, 0.65);
      display: flex;
      flex-direction: column;
      overflow: hidden;
      opacity: 0;
      transform: translate(-50%, 22px) scale(0.96);
      pointer-events: none;
      transition: opacity 0.2s ease, transform 0.2s ease;
      z-index: 1000;
    }

    .chatbot-container.open {
      opacity: 1;
      transform: translate(-50%, 0) scale(1);
      pointer-events: auto;
    }

    /* 모바일에서는 바텀시트 형태 */
    @media (max-width: 640px) {
      main {
        padding: 40px 16px 120px;
      }

      .hero-card {
        padding: 24px 18px 22px;
        border-radius: 20px;
      }

      h1 {
        font-size: 22px;
      }

      .chatbot-container {
        left: 0;
        right: 0;
        bottom: 0;
        width: 100%;
        height: 82vh;
        max-height: 82vh;
        border-radius: 18px 18px 0 0;
        transform: translateY(16px) scale(0.98);
      }

      .chatbot-container.open {
        transform: translateY(0) scale(1);
      }

      .chatbot-fab {
        right: 18px;
        bottom: 20px;
        width: 60px;
        height: 60px;
      }
    }

    /* ========= 헤더 ========= */
    .chatbot-header {
      background: linear-gradient(135deg, #1d4ed8, #4f46e5);
      padding: 16px 16px 14px;
      color: #e5e7eb;
      display: flex;
      align-items: flex-start;
      gap: 10px;
    }

    .chatbot-avatar {
      flex-shrink: 0;
      width: 34px;
      height: 34px;
      border-radius: 999px;
      background: rgba(255, 255, 255, 0.15);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 18px;
    }

    .chatbot-header-text {
      flex: 1;
    }

    .chatbot-title {
      font-size: 15px;
      font-weight: 600;
      color: #f9fafb;
      margin-bottom: 3px;
    }

    .chatbot-subtitle {
      font-size: 12px;
      opacity: 0.9;
    }

    .chatbot-header-actions {
      display: flex;
      gap: 4px;
    }

    .chatbot-icon-btn {
      width: 26px;
      height: 26px;
      border-radius: 999px;
      border: none;
      background: rgba(15, 23, 42, 0.25);
      color: #e5e7eb;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      font-size: 14px;
      transition: background 0.15s ease, transform 0.15s ease;
    }

    .chatbot-icon-btn:hover {
      background: rgba(15, 23, 42, 0.42);
      transform: translateY(-1px);
    }

    .chatbot-icon-btn:active {
      transform: translateY(0);
    }

    /* ========= 안내 배너 ========= */
    .chatbot-banner {
      padding: 8px 12px;
      background: #eef2ff;
      color: #4b5563;
      font-size: 11px;
      border-bottom: 1px solid #e5e7eb;
    }

    .chatbot-banner strong {
      color: #4338ca;
    }

    /* ========= 본문 (iframe) ========= */
    .chatbot-body {
      flex: 1;
      background: #f9fafb;
      border-top: 1px solid #e5e7eb;
    }

    .chatbot-iframe {
      width: 100%;
      height: 100%;
      border: none;
    }

    /* ========= 푸터 ========= */
    .chatbot-footer {
      font-size: 10px;
      padding: 6px 10px;
      color: #9ca3af;
      background: #f9fafb;
      border-top: 1px solid #e5e7eb;
      text-align: right;
    }

    .chatbot-footer span {
      opacity: 0.9;
    }
  </style>
</head>
<body>
  <main>
    <section class="hero-card">
      <div class="hero-badge">
        <span>🧠</span>
        <span>과학적사고와 의학연구</span>
      </div>

      <div class="hero-title-row">
        <div class="hero-emoji">🩺</div>
        <h1>산정특례 안내 챗봇 - 의부뚝</h1>
      </div>

      <p class="hero-sub">
        질환이 산정특례 대상인지, 등록 기준·기간·혜택이 어떻게 되는지
        병원 스타일로 쉽게 알려주는 챗봇입니다.
      </p>

      <ul class="hero-points">
        <li>암·희귀·중증난치·결핵 등 공식 고시 기준 기반 안내</li>
        <li>“협심증 산정특례 되나요?”처럼 자연어로 질문 가능</li>
        <li>등록 기관, 제출 서류, 예외·불가 사유까지 한 번에 확인</li>
      </ul>

      <div class="hero-actions">
        <button class="hero-button" id="heroOpenBtn">
          <span>🩺 지금 챗봇 열기</span>
        </button>
        <span class="hero-caption">오른쪽 아래 버튼을 눌러도 같은 창이 열립니다.</span>
      </div>
    </section>
  </main>

  <!-- 배경 오버레이 -->
  <div class="chatbot-overlay" id="chatbotOverlay"></div>

  <!-- 챗봇 카드 -->
  <section
    class="chatbot-container"
    id="chatbotContainer"
    aria-label="산정특례 챗봇"
  >
    <header class="chatbot-header">
      <div class="chatbot-avatar">🤖</div>
      <div class="chatbot-header-text">
        <div class="chatbot-title">산정특례 안내 챗봇 - 의부뚝</div>
        <div class="chatbot-subtitle">
          질환별 산정특례 대상, 기간, 혜택을 안내해드려요.
        </div>
      </div>
      <div class="chatbot-header-actions">
        <button
          class="chatbot-icon-btn"
          id="chatbotMinimizeBtn"
          title="닫기"
        >
          ✕
        </button>
      </div>
    </header>

    <div class="chatbot-banner">
      <strong>TIP.</strong> “불안정 협심증 스텐트 했는데 산정특례 되나요?”처럼
      평소 말하듯 질문해 보세요.
    </div>

    <div class="chatbot-body">
      <!-- 🔹 여기 src에 Dify 챗봇 URL 넣기 -->
      <iframe
        class="chatbot-iframe"
        src="https://udify.app/chat/Ag1m6vNEZh9BXLfX"
        title="산정특례 챗봇"
        allow="clipboard-read; clipboard-write"
      ></iframe>
    </div>

    <div class="chatbot-footer">
      <span>Powered by Dify · NHIS 산정특례 가이드</span>
    </div>
  </section>

  <!-- 플로팅 버튼 (🩺) -->
  <button
    class="chatbot-fab"
    id="chatbotFab"
    aria-label="산정특례 챗봇 열기"
  >
    <span class="chatbot-fab-icon">🩺</span>
  </button>

  <script>
    (function () {
      const fab = document.getElementById("chatbotFab");
      const heroBtn = document.getElementById("heroOpenBtn");
      const container = document.getElementById("chatbotContainer");
      const overlay = document.getElementById("chatbotOverlay");
      const closeBtn = document.getElementById("chatbotMinimizeBtn");

      function openChat() {
        container.classList.add("open");
        overlay.classList.add("open");
      }

      function closeChat() {
        container.classList.remove("open");
        overlay.classList.remove("open");
      }

      fab.addEventListener("click", openChat);
      heroBtn.addEventListener("click", openChat);
      closeBtn.addEventListener("click", closeChat);
      overlay.addEventListener("click", closeChat);

      window.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
          closeChat();
        }
      });
    })();
  </script>
</body>
</html>
