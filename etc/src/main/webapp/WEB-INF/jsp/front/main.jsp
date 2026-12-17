<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
html { scroll-behavior: smooth; }
html.pf-intro { overflow: hidden; }
body.pf-home { background: #0a1428; }

/* ---------- 기존 navbar / footer를 어두운 톤에 맞춤 (이 페이지에서만) ---------- */
body.pf-home #mainNav { background: transparent !important; box-shadow: none !important; transition: background .3s; }
body.pf-home #mainNav .navbar-brand,
body.pf-home #mainNav .nav-link { color: rgba(255,255,255,.88) !important; }
body.pf-home #mainNav .nav-link:hover { color: #4d8dff !important; }
body.pf-home #mainNav .navbar-toggler-icon { filter: invert(1); }
body.pf-home.pf-scrolled #mainNav { background: rgba(10,20,40,.82) !important; backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px); }
body.pf-home footer { background: #070f20 !important; }
body.pf-home footer .text-muted { color: #8da0c6 !important; }

/* ---------- 공통 ---------- */
.pf {
    --bg: #0a1428; --panel: #111e3a; --panel2: #16264a; --line: #223560;
    --text: #e6ecf8; --muted: #8da0c6; --accent: #4d8dff; --accent2: #7c5cff;
    background: var(--bg); color: var(--text); overflow-x: hidden;
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Malgun Gothic', sans-serif;
}
.pf, .pf * { box-sizing: border-box; }
.pf a { color: inherit; text-decoration: none; }
.pf h1, .pf h2, .pf h3, .pf p, .pf ul { margin: 0; padding: 0; }
.pf ul { list-style: none; }
.pf-wrap { max-width: 1100px; margin: 0 auto; padding: 0 24px; }

/* ---------- 인트로 화면 ---------- */
.pf-intro {
    display: none; position: fixed; inset: 0; z-index: 10000; background: #0a1428;
    align-items: center; justify-content: center; flex-direction: column; gap: 22px;
    transition: transform .9s cubic-bezier(.77, 0, .18, 1);
}
html.pf-intro .pf-intro { display: flex; }
.pf-intro.out { transform: translateY(-100%); }
.pf-intro-text { display: flex; font-size: clamp(1.6rem, 5vw, 3rem); font-weight: 800; letter-spacing: .18em; color: #fff; }
.pf-intro-text span { opacity: 0; transform: translateY(12px); animation: pfLetter .5s ease forwards; }
@keyframes pfLetter { to { opacity: 1; transform: none; } }
.pf-intro-bar { width: min(280px, 60vw); height: 2px; background: rgba(255,255,255,.12); border-radius: 2px; overflow: hidden; }
.pf-intro-bar i { display: block; height: 100%; width: 0; background: linear-gradient(90deg, #4d8dff, #7c5cff); animation: pfBar 1.5s ease forwards; }
@keyframes pfBar { to { width: 100%; } }

/* ---------- 등장 효과 (JS가 켜져 있을 때만 숨김 상태로 시작 → JS 오류가 나도 내용은 보임) ---------- */
html.pf-js [data-rise] { opacity: 0; transform: translateY(22px); transition: opacity .8s ease, transform .8s ease; transition-delay: var(--d, 0s); }
html.pf-ready [data-rise] { opacity: 1; transform: none; }
html.pf-js .pf-mask > span { transform: translateY(110%); transition: transform .9s cubic-bezier(.2, .8, .2, 1); transition-delay: var(--d, 0s); }
html.pf-ready .pf-mask > span { transform: none; }
html.pf-js .pf-reveal { opacity: 0; transform: translateY(28px); transition: opacity .7s ease, transform .7s ease; transition-delay: var(--d, 0s); }
html.pf-js .pf-reveal.in { opacity: 1; transform: none; }

/* ---------- 히어로 ---------- */
.pf-hero {
    position: relative; min-height: 100vh; display: flex; align-items: center; justify-content: center; text-align: center; overflow: hidden;
    background: radial-gradient(1200px 600px at 50% -10%, #17316b 0%, transparent 60%), var(--bg);
    /* 기존 산 사진을 배경에 깔고 싶으면 아래 줄의 주석을 풀고 경로를 맞추세요
    background-image: linear-gradient(rgba(10,20,40,.7), #0a1428), url('/assets/front/assets/img/bg-masthead.jpg'); background-size: cover; background-position: center; */
}
.pf-orb { position: absolute; border-radius: 50%; filter: blur(90px); opacity: .5; animation: pfFloat 14s ease-in-out infinite; pointer-events: none; }
.pf-orb.o1 { width: 480px; height: 480px; background: #2f6bff; left: -120px; top: 10%; }
.pf-orb.o2 { width: 420px; height: 420px; background: #7c5cff; right: -100px; bottom: 5%; animation-delay: -5s; }
.pf-orb.o3 { width: 300px; height: 300px; background: #14b8a6; left: 45%; top: 62%; opacity: .25; animation-delay: -9s; }
@keyframes pfFloat { 0%, 100% { transform: translate(0, 0); } 50% { transform: translate(40px, -30px); } }
.pf-grid {
    position: absolute; inset: 0; pointer-events: none;
    background-image: linear-gradient(rgba(255,255,255,.05) 1px, transparent 1px), linear-gradient(90deg, rgba(255,255,255,.05) 1px, transparent 1px);
    background-size: 56px 56px;
    -webkit-mask-image: radial-gradient(ellipse at center, #000 30%, transparent 75%);
    mask-image: radial-gradient(ellipse at center, #000 30%, transparent 75%);
}
.pf-glow { position: absolute; inset: 0; pointer-events: none; background: radial-gradient(500px circle at var(--mx, 50%) var(--my, 40%), rgba(77,141,255,.18), transparent 60%); }
.pf-hero-inner { position: relative; z-index: 2; padding: 120px 24px 90px; }
.pf-eyebrow { display: inline-block; padding: 6px 16px; border: 1px solid var(--line); border-radius: 50px; background: rgba(17,30,58,.6); color: #9ec1ff; font-size: .78rem; font-weight: 700; letter-spacing: .25em; }
.pf-title { margin-top: 26px; font-size: clamp(2.8rem, 8vw, 6rem); font-weight: 800; letter-spacing: -.02em; line-height: 1.05; }
.pf-mask { display: block; overflow: hidden; padding-bottom: .1em; }
.pf-mask > span { display: inline-block; }
.pf-grad { background: linear-gradient(90deg, #fff, #9ec1ff 50%, #b9a8ff); -webkit-background-clip: text; background-clip: text; color: transparent; }
.pf-role { margin-top: 20px; min-height: 1.7em; font-size: clamp(1.1rem, 2.4vw, 1.6rem); color: var(--muted); }
.pf-role b { color: #fff; font-weight: 600; }
.pf-caret { display: inline-block; width: 2px; height: 1.1em; margin-left: 4px; background: var(--accent); vertical-align: -.15em; animation: pfBlink 1s steps(1) infinite; }
@keyframes pfBlink { 50% { opacity: 0; } }
.pf-btns { display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; margin-top: 38px; }
.pf-btn { padding: 13px 28px; border-radius: 50px; font-weight: 700; font-size: .95rem; transition: transform .2s, box-shadow .2s, border-color .2s; }
.pf-btn:hover { transform: translateY(-2px); }
.pf-btn.primary { background: linear-gradient(90deg, #4d8dff, #7c5cff); color: #fff !important; box-shadow: 0 8px 24px rgba(77,141,255,.35); }
.pf-btn.primary:hover { box-shadow: 0 12px 30px rgba(77,141,255,.5); }
.pf-btn.ghost { border: 1px solid var(--line); background: rgba(17,30,58,.6); }
.pf-btn.ghost:hover { border-color: var(--accent); }
.pf-scroll { position: absolute; left: 50%; bottom: 34px; z-index: 2; width: 24px; height: 38px; margin-left: -12px; border: 2px solid rgba(255,255,255,.35); border-radius: 14px; }
.pf-scroll i { position: absolute; left: 50%; top: 7px; width: 3px; height: 7px; margin-left: -1.5px; border-radius: 2px; background: #fff; animation: pfWheel 1.6s ease infinite; }
@keyframes pfWheel { 0% { opacity: 1; transform: translateY(0); } 100% { opacity: 0; transform: translateY(14px); } }

/* ---------- 통계 ---------- */
.pf-stats { position: relative; z-index: 3; display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-top: -48px; }
.pf-stat { background: var(--panel); border: 1px solid var(--line); border-radius: 16px; padding: 22px; text-align: center; box-shadow: 0 12px 32px rgba(0,0,0,.35); }
.pf-stat b { display: block; font-size: 2.2rem; font-weight: 800; background: linear-gradient(90deg, #9ec1ff, #b9a8ff); -webkit-background-clip: text; background-clip: text; color: transparent; }
.pf-stat span { color: var(--muted); font-size: .85rem; }

/* ---------- 섹션 ---------- */
.pf-sec { padding: 110px 0 10px; scroll-margin-top: 40px; }
.pf-sec-head { text-align: center; margin-bottom: 46px; }
.pf-sec-head small { color: var(--accent); font-weight: 700; letter-spacing: .25em; font-size: .78rem; }
.pf-sec-head h2 { margin-top: 8px; font-size: clamp(1.8rem, 4vw, 2.6rem); font-weight: 800; }
.pf-sec-head p { margin-top: 10px; color: var(--muted); }

/* 기술 스택 */
.pf-tech-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); gap: 16px; }
.pf-tech { text-align: center; background: var(--panel); border: 1px solid var(--line); border-radius: 18px; padding: 30px 14px 24px; transition: transform .25s, border-color .25s, box-shadow .25s; }
.pf-tech:hover { transform: translateY(-6px); border-color: var(--accent); box-shadow: 0 14px 32px rgba(77,141,255,.22); }
.pf-tech i { display: block; font-size: 3.2rem; margin-bottom: 14px; }
.pf-tech span { font-weight: 700; font-size: 1rem; }

/* 프로젝트 */
.pf-cards { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; align-items: start; }
.pf-card { background: var(--panel); border: 1px solid var(--line); border-radius: 18px; padding: 24px; }
.pf-card-head { display: flex; align-items: center; gap: 14px; margin-bottom: 18px; padding-bottom: 18px; border-bottom: 1px solid var(--line); }
.pf-badge { width: 42px; height: 42px; display: flex; align-items: center; justify-content: center; border-radius: 12px; background: linear-gradient(135deg, #4d8dff, #7c5cff); font-weight: 800; }
.pf-card-head h3 { font-size: 1.2rem; font-weight: 800; }
.pf-card-head p { color: var(--muted); font-size: .82rem; margin-top: 2px; }
.pf-count { margin-left: auto; font-size: 1.6rem; font-weight: 800; color: #9ec1ff; }
.pf-list li { position: relative; padding: 9px 10px 9px 24px; border-radius: 8px; font-size: .92rem; color: #c3d0ec; transition: background .2s, color .2s, padding-left .2s; }
.pf-list li::before { content: ''; position: absolute; left: 10px; top: 50%; width: 6px; height: 6px; margin-top: -3px; border-radius: 50%; background: var(--accent); }
.pf-list li:hover { background: rgba(77,141,255,.12); color: #fff; padding-left: 28px; }

/* 대표 프로젝트(Game) */
.pf-feature { display: flex; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap; margin-top: 20px; padding: 28px; border-radius: 18px; border: 1px solid #2c4a8c;
              background: linear-gradient(120deg, rgba(77,141,255,.18), rgba(124,92,255,.18)); }
.pf-feature small { color: #9ec1ff; font-weight: 700; letter-spacing: .2em; font-size: .75rem; }
.pf-feature h3 { margin-top: 6px; font-size: 1.4rem; font-weight: 800; }
.pf-feature p { margin-top: 6px; color: var(--muted); font-size: .9rem; }

.pf-end { height: 90px; }

@media (max-width: 800px) {
    .pf-cards, .pf-stats { grid-template-columns: 1fr; }
    .pf-stats { margin-top: -30px; }
}
@media (prefers-reduced-motion: reduce) {
    .pf-orb, .pf-caret, .pf-scroll i { animation: none; }
}
</style>

<!-- ================= 인트로 화면 ================= -->
<div id="pfIntro" class="pf-intro">
    <div class="pf-intro-text"></div>
    <div class="pf-intro-bar"><i></i></div>
</div>
<script>
/* 인트로가 필요한지 먼저 판단해서, 메인 화면이 한 프레임이라도 보이기 전에 표시 상태를 정함 */
(function () {
    var d = document.documentElement, s = false;
    var reduce = !!(window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches);
    try { s = sessionStorage.getItem('pfIntro') === '1'; } catch (e) {}
    d.classList.add('pf-js');
    document.body.classList.add('pf-home');
    if (!s && !reduce) d.classList.add('pf-intro');
    window.__pf = { reduce: reduce, intro: !s && !reduce };
})();
</script>

<div class="pf" id="top">

    <!-- ================= 히어로 ================= -->
    <section class="pf-hero" id="home">
        <div class="pf-orb o1"></div><div class="pf-orb o2"></div><div class="pf-orb o3"></div>
        <div class="pf-grid"></div>
        <div class="pf-glow"></div>

        <div class="pf-hero-inner">
            <span class="pf-eyebrow" data-rise style="--d:.1s">PORTFOLIO</span>
            <h1 class="pf-title">
                <span class="pf-mask"><span class="pf-grad" style="--d:.2s">Personal</span></span>
                <span class="pf-mask"><span style="--d:.35s">Project</span></span>
            </h1>
            <p class="pf-role" data-rise style="--d:.6s"><b id="pfType"></b><span class="pf-caret"></span></p>
            <div class="pf-btns" data-rise style="--d:.8s">
                <a href="#projects" class="pf-btn primary">프로젝트 보기</a>
                <a href="/front/game/gameList" class="pf-btn ghost">Game 바로가기</a>
            </div>
        </div>

        <a href="#services" class="pf-scroll" aria-label="아래로 스크롤"><i></i></a>
    </section>

    <div class="pf-wrap">

        <!-- ================= 통계 (목록 개수를 자동으로 셈) ================= -->
        <div class="pf-stats">
            <div class="pf-stat pf-reveal"><b data-count="#listWeb li">0</b><span>웹 개발 프로젝트</span></div>
            <div class="pf-stat pf-reveal" style="--d:.1s"><b data-count="#listMaint li">0</b><span>유지보수 프로젝트</span></div>
            <div class="pf-stat pf-reveal" style="--d:.2s"><b data-count="#pfTech li">0</b><span>사용 기술</span></div>
        </div>

        <!-- ================= 사용 기술 ================= -->
        <section class="pf-sec" id="services">
            <div class="pf-sec-head pf-reveal">
                <small>SKILLS</small>
                <h2>Use Technology</h2>
                <p>프로젝트에서 사용한 기술 스택</p>
            </div>
            <ul class="pf-tech-grid" id="pfTech">
                <li class="pf-tech pf-reveal"><i class="devicon-java-plain colored"></i><span>Java</span></li>
                <li class="pf-tech pf-reveal" style="--d:.08s"><i class="devicon-spring-plain colored"></i><span>Spring / SpringBoot</span></li>
                <li class="pf-tech pf-reveal" style="--d:.16s"><i class="devicon-javascript-plain colored"></i><span>JavaScript</span></li>
                <li class="pf-tech pf-reveal" style="--d:.24s"><i class="devicon-mysql-original colored"></i><span>MySQL</span></li>
                <li class="pf-tech pf-reveal" style="--d:.32s"><i class="devicon-oracle-original colored"></i><span>Oracle</span></li>
            </ul>
        </section>

        <!-- ================= 프로젝트 ================= -->
        <section class="pf-sec" id="projects">
            <div class="pf-sec-head pf-reveal">
                <small>WORK</small>
                <h2>Projects</h2>
                <p>구축과 유지보수를 진행한 프로젝트</p>
            </div>

            <div class="pf-cards">
                <article class="pf-card pf-reveal">
                    <header class="pf-card-head">
                        <span class="pf-badge">01</span>
                        <div><h3>웹 개발</h3><p>신규 구축</p></div>
                        <span class="pf-count" data-count="#listWeb li">0</span>
                    </header>
                    <ul class="pf-list" id="listWeb">
                        <li>횡성군청 민원 웹 시스템 구축</li>
                        <li>울산상공회의소 페이지</li>
                        <li>마리뷰 홈페이지</li>
                        <li>Stop-TB 결핵협회</li>
                        <li>K-Best 고등기술연구원</li>
                        <li>경우시스테크 DSP 관제/관측 페이지</li>
                        <li>컬처랜드 기프트플레이</li>
                        <li>인하우스카운슬포럼 페이지</li>
                    </ul>
                </article>

                <article class="pf-card pf-reveal" style="--d:.12s">
                    <header class="pf-card-head">
                        <span class="pf-badge">02</span>
                        <div><h3>유지보수</h3><p>운영 및 개선</p></div>
                        <span class="pf-count" data-count="#listMaint li">0</span>
                    </header>
                    <ul class="pf-list" id="listMaint">
                        <li>꼼꼼한 서울씨</li>
                        <li>고양시청 역사박물관</li>
                        <li>한국해양조사원협회</li>
                        <li>오토앤몰</li>
                        <li>삼성디스플레이</li>
                        <li>중증장애인생산품 수의계약 대행 지원시스템</li>
                        <li>한국지방세연구원 법령정보시스템</li>
                        <li>국제환경규제사전대응 지원시스템 ComPass</li>
                        <li>한국보건의료정보원</li>
                    </ul>
                </article>
            </div>

            <!-- 대표 프로젝트: Game 페이지 -->
            <a class="pf-feature pf-reveal" href="/front/game/gameList">
                <div>
                    <small>Hobby</small>
                    <h3>LoL 챔피언 분석</h3>
                    <p>op.gg 데이터를 활용한 챔피언 룬, 아이템 빌드, 카운터 분석 페이지</p>
                </div>
                <span class="pf-btn primary">보러 가기 →</span>
            </a>
        </section>

        <div class="pf-end"></div>
    </div>
</div>

<script>
(function () {
    var de = document.documentElement;
    var st = window.__pf || { reduce: false, intro: false };
    var ov = document.getElementById('pfIntro');
    function ready() { de.classList.add('pf-ready'); }

    /* ---------- 1. 인트로 → 메인 화면 열기 ---------- */
    if (st.intro && ov) {
        var box = ov.querySelector('.pf-intro-text');
        'PERSONAL PROJECT'.split('').forEach(function (ch, i) {
            var s = document.createElement('span');
            s.textContent = ch === ' ' ? '\u00a0' : ch;
            s.style.animationDelay = (i * 0.05) + 's';
            box.appendChild(s);
        });
        try { sessionStorage.setItem('pfIntro', '1'); } catch (e) {}
        setTimeout(function () { ov.classList.add('out'); }, 1700);              // 인트로가 위로 걷힘
        setTimeout(ready, 1950);                                                  // 걷히는 도중 메인 글자가 올라오기 시작
        setTimeout(function () { de.classList.remove('pf-intro'); }, 2800);      // 인트로 완전히 제거
    } else {
        setTimeout(ready, 60);
    }
    setTimeout(ready, 4000);   // 안전장치: 어떤 경우에도 4초 뒤엔 내용이 보이도록

    /* ---------- 2. 스크롤하면 navbar에 배경 ---------- */
    function onScroll() { document.body.classList.toggle('pf-scrolled', window.scrollY > 40); }
    window.addEventListener('scroll', onScroll, { passive: true });
    onScroll();

    /* ---------- 3. 마우스를 따라다니는 배경 불빛 ---------- */
    var hero = document.querySelector('.pf-hero');
    if (hero && !st.reduce) {
        hero.addEventListener('mousemove', function (e) {
            var r = hero.getBoundingClientRect();
            hero.style.setProperty('--mx', (e.clientX - r.left) + 'px');
            hero.style.setProperty('--my', (e.clientY - r.top) + 'px');
        });
    }

    /* ---------- 4. 역할 문구 타이핑 ---------- */
    var roles = ['Java Web Developer', 'Spring / SpringBoot', 'Back-End Engineer'];
    var typeEl = document.getElementById('pfType');
    var ri = 0, ci = 0, del = false;
    function tick() {
        var w = roles[ri];
        typeEl.textContent = w.substring(0, ci);
        if (!del && ci < w.length) { ci++; setTimeout(tick, 70); }
        else if (!del) { del = true; setTimeout(tick, 1400); }
        else if (ci > 0) { ci--; setTimeout(tick, 35); }
        else { del = false; ri = (ri + 1) % roles.length; setTimeout(tick, 300); }
    }
    if (typeEl) {
        if (st.reduce) typeEl.textContent = roles[0];
        else setTimeout(tick, st.intro ? 2400 : 700);
    }

    /* ---------- 5. 스크롤 등장 효과 ---------- */
    var items = document.querySelectorAll('.pf-reveal');
    if ('IntersectionObserver' in window) {
        var io = new IntersectionObserver(function (entries) {
            entries.forEach(function (e) {
                if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); }
            });
        }, { threshold: 0.15 });
        items.forEach(function (el) { io.observe(el); });
    } else {
        items.forEach(function (el) { el.classList.add('in'); });
    }

    /* ---------- 6. 숫자 카운터 (목록 <li> 개수를 세어 0에서 올라감) ---------- */
    function countUp(el, n) {
        if (st.reduce || n === 0) { el.textContent = n; return; }
        var start = null, dur = 900;
        function step(ts) {
            if (!start) start = ts;
            var p = Math.min((ts - start) / dur, 1);
            el.textContent = Math.round(n * (1 - Math.pow(1 - p, 3)));
            if (p < 1) requestAnimationFrame(step);
        }
        requestAnimationFrame(step);
    }
    var counters = document.querySelectorAll('[data-count]');
    if ('IntersectionObserver' in window) {
        var cio = new IntersectionObserver(function (entries) {
            entries.forEach(function (e) {
                if (!e.isIntersecting) return;
                var el = e.target;
                countUp(el, document.querySelectorAll(el.getAttribute('data-count')).length);
                cio.unobserve(el);
            });
        }, { threshold: 0.4 });
        counters.forEach(function (el) { cio.observe(el); });
    } else {
        counters.forEach(function (el) { el.textContent = document.querySelectorAll(el.getAttribute('data-count')).length; });
    }
})();
</script>