<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
html, body { margin: 0; padding: 0; background: #0a1428; }

.rift-bg {
    background: linear-gradient(rgba(0,0,0,.55), rgba(0,0,0,.55)),
                url('/assets/front/assets/img/summoner.jpg') center / cover fixed no-repeat;
    min-height: 100vh;
}

/* 패널: 회색 → 진한 군청색 (View 페이지와 같은 톤) */
.panel {
    background: rgba(10, 20, 40, .82);
    border: 1px solid #223560;
    border-radius: 12px;
    padding: 16px;
    color: #e6ecf8;
    box-shadow: 0 8px 24px rgba(0,0,0,.35);
}
.panel h6 { margin: 0 0 14px; font-size: .95rem; font-weight: 700; color: #e6ecf8; }
.panel .text-muted { color: #8da0c6 !important; }

/* 왼쪽 즐겨찾기 / 오른쪽 전체 챔피언 */
.game-layout { display: grid; grid-template-columns: 240px 1fr; gap: 16px; align-items: start; }
.fav-panel { position: sticky; top: 90px; max-height: calc(100vh - 110px); overflow-y: auto; }

/* 전체 챔피언 그리드 */
.champ-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(120px, 1fr)); gap: 12px; }

/* 챔피언 카드: 이미지 크기는 기존(높이 150px) 그대로 */
.champ-item { position: relative; }
.champ-item > a { display: block; text-decoration: none; color: inherit; }
.champ-item .card {
    background: #16264a; border: 1px solid #223560; border-radius: 10px; overflow: hidden;
    padding-top: 8px;
    transition: transform .15s, border-color .15s, box-shadow .15s;
}
.champ-item:hover .card { transform: translateY(-3px); border-color: #4d8dff; box-shadow: 0 8px 18px rgba(0,0,0,.4); }
.champ-item .card-img-top {
    display: block; margin: 0 auto;
    height: 150px; object-fit: cover; object-position: top;
    border-radius: 6px;
}
.champ-item .card-body { padding: 10px 8px 12px; text-align: center; }
.champ-item .card-title { margin: 0 0 2px; font-size: .95rem; font-weight: 700; color: #e6ecf8 !important;
                          white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.champ-item .card-text  { margin: 0; font-size: .75rem; color: #8da0c6 !important;
                          white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }

/* 즐겨찾기 별 버튼 */
.fav-btn { position: absolute; top: 6px; right: 6px; z-index: 2; width: 28px; height: 28px; padding: 0;
           border: 0; border-radius: 50%; background: rgba(0,0,0,.55); color: #fff; line-height: 28px; cursor: pointer; }
.fav-btn.on { color: #ffc107; }

/* 즐겨찾기: 작은 원형 썸네일 4열 */
.fav-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 12px 8px; }
.fav-item { position: relative; text-align: center; }
.fav-item a { display: block; color: #e6ecf8; text-decoration: none; }
.fav-item img { width: 40px; height: 40px; border-radius: 50%; object-fit: cover; object-position: top; border: 1px solid #223560; }
.fav-item span { display: block; font-size: .75rem; color: #c3d0ec; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.fav-item .fav-btn { top: -4px; right: 0; width: 18px; height: 18px; line-height: 18px; font-size: .65rem; }

/* 검색창 */
.search-wrap { max-width: 640px; margin: 0 auto 28px; }
.search-box { position: relative; }
.search-box .bi-search { position: absolute; left: 22px; top: 50%; transform: translateY(-50%); color: #6c757d; pointer-events: none; }
.search-box input {
    width: 100%; height: 56px; padding: 0 110px 0 54px;
    border: 2px solid transparent; border-radius: 50px;
    background: rgba(255,255,255,.95); font-size: 1.05rem;
    box-shadow: 0 6px 20px rgba(0,0,0,.35); outline: none;
    transition: border-color .2s, box-shadow .2s;
}
.search-box input:focus { border-color: #0d6efd; box-shadow: 0 6px 24px rgba(13,110,253,.45); }
.search-box button {
    position: absolute; right: 6px; top: 6px; height: 44px; padding: 0 22px;
    border: 0; border-radius: 50px; background: #0d6efd; color: #fff; font-weight: 600; cursor: pointer;
}
.search-box button:hover { background: #0b5ed7; }

/* 모바일: 위아래로 쌓기 */
@media (max-width: 768px) {
    .game-layout { grid-template-columns: 1fr; }
    .fav-panel { position: static; max-height: none; }
}

/*효과를 위한 스타일*/
.champ-zoom {
    position: fixed; inset: 0; z-index: 9999; pointer-events: none;
    background: #0a1428 center 20% / cover no-repeat;
    opacity: 0; transform: scale(1.04);
    transition: opacity .25s ease, transform .4s ease;
}
.champ-zoom.on { opacity: 1; transform: scale(1); }

/* View 페이지 진입 페이드인 */
.cv-enter-init {
    opacity: 0;
}
.cv-enter-active {
    opacity: 1;
    transition: opacity 0.65s ease;
}

/* View 쪽 스플래시 페이드아웃 레이어 */
.champ-intro {
    position: fixed;
    inset: 0;
    z-index: 9998;
    background-size: cover;
    background-position: center 20%;
    opacity: 1;
    pointer-events: none;
    transition: opacity 0.65s ease;
}
.champ-intro.out {
    opacity: 0;
}
</style>

<div class="rift-bg">
    <section style="padding-top: 110px; padding-bottom: 48px;">
        <div class="container px-4 px-lg-5">

            <!-- 상단 검색창 -->
            <form class="search-wrap" action="/front/game/gameList" method="get">
			    <div class="search-box">
			        <i class="bi bi-search"></i>
			       <input type="text" id="searchInput" name="keyword" value="<c:out value='${keyword}'/>"
			       		  placeholder="챔피언 이름을 검색하세요" autocomplete="off">
			        <button type="submit">검색</button>
			    </div>
			</form>

            <div class="game-layout">

                <!-- 왼쪽: 즐겨찾기 -->
                <aside class="panel fav-panel">
                    <h6 class="fw-bold mb-3">★ 즐겨찾기</h6>
                    <div id="favList"></div>
                </aside>

                <!-- 오른쪽: 모든 챔피언 -->
                <main class="panel">
                    <h6 class="fw-bold mb-3">모든 챔피언 (<span id="champCount">${list.size()}</span>명)</h6>
                    <div class="champ-grid">
                        <c:forEach var="champ" items="${list}">
                            <div class="champ-item" data-id="${champ.championId}" data-name="<c:out value='${champ.name}'/>">
                                <button type="button" class="fav-btn" aria-label="즐겨찾기">☆</button>
                                <a href="/front/game/${champ.championId}" class="text-decoration-none">
                                    <div class="card h-100 shadow-sm">
                                        <img src="https://ddragon.leagueoflegends.com/cdn/img/champion/loading/${champ.championId}_0.jpg"
                                             class="card-img-top" alt="${champ.championId}" loading="lazy">
                                        <div class="card-body text-center p-2">
                                            <h6 class="card-title text-dark mb-0">${champ.name}</h6>
                                            <p class="card-text small text-muted mb-0">${champ.title}</p>
                                        </div>
                                    </div>
                                </a>
                            </div>
                        </c:forEach>
                    </div>
                    <c:if test="${empty list}">
                        <p id="noResult" class="text-center text-muted mb-0" style="display:none;">검색 결과가 없습니다.</p>
                    </c:if>
                </main>

            </div>
        </div>
    </section>
</div>

<script>
(function () {
    var KEY = 'favChampions';   // localStorage 키: [{id, name}, ...]

    function load() {
        try { return JSON.parse(localStorage.getItem(KEY)) || []; } catch (e) { return []; }
    }
    function save(arr) { localStorage.setItem(KEY, JSON.stringify(arr)); }

    function toggle(id, name) {
        var favs = load();
        var idx = favs.findIndex(function (f) { return f.id === id; });
        if (idx > -1) favs.splice(idx, 1); else favs.push({ id: id, name: name });
        save(favs);
        render();
    }

    function render() {
        var favs = load();

        // 오른쪽 카드의 별 모양 갱신
        document.querySelectorAll('.champ-item').forEach(function (el) {
            var on = favs.some(function (f) { return f.id === el.dataset.id; });
            var btn = el.querySelector('.fav-btn');
            btn.textContent = on ? '★' : '☆';
            btn.classList.toggle('on', on);
        });

        // 왼쪽 즐겨찾기 목록 다시 그리기
        var box = document.getElementById('favList');
        box.innerHTML = '';
        box.className = favs.length ? 'fav-grid' : '';
        if (!favs.length) {
            var p = document.createElement('p');
            p.className = 'small text-muted mb-0';
            p.textContent = '카드의 ☆를 눌러 추가하세요';
            box.appendChild(p);
            return;
        }
        favs.forEach(function (f) {
            var item = document.createElement('div');
            item.className = 'fav-item';

            // ★ 버튼: 누르면 즐겨찾기 해제
            var rm = document.createElement('button');
            rm.type = 'button';
            rm.className = 'fav-btn on';
            rm.textContent = '★';
            rm.setAttribute('aria-label', '즐겨찾기 해제');
            rm.addEventListener('click', function () { toggle(f.id, f.name); });

            var a = document.createElement('a');
            a.href = '/front/game/' + encodeURIComponent(f.id);

            var img = document.createElement('img');
            img.src = 'https://ddragon.leagueoflegends.com/cdn/img/champion/loading/' + encodeURIComponent(f.id) + '_0.jpg';
            img.alt = f.id;

            var span = document.createElement('span');
            span.textContent = f.name;

            a.appendChild(img);
            a.appendChild(span);
            item.appendChild(rm);
            item.appendChild(a);
            box.appendChild(item);
        });
    }

    // 오른쪽 카드의 별 버튼 클릭
    document.querySelectorAll('.champ-item').forEach(function (el) {
        el.querySelector('.fav-btn').addEventListener('click', function () {
            toggle(el.dataset.id, el.dataset.name);
        });
    });

    render();   // 즐겨찾기를 먼저 그림 (아래 검색 코드에 문제가 있어도 영향 없음)

    // 실시간 검색 (이름 또는 영문 ID에 입력값이 포함되면 표시)
    var input = document.getElementById('searchInput');
    var items = document.querySelectorAll('.champ-grid .champ-item');

    function filter() {
        var q = input.value.trim().toLowerCase();
        var shown = 0;
        items.forEach(function (el) {
            var hit = !q
                   || el.dataset.name.toLowerCase().indexOf(q) > -1
                   || el.dataset.id.toLowerCase().indexOf(q) > -1;
            el.style.display = hit ? '' : 'none';
            if (hit) shown++;
        });
        var countEl = document.getElementById('champCount');
        var noEl = document.getElementById('noResult');
        if (countEl) countEl.textContent = shown;
        if (noEl) noEl.style.display = shown ? 'none' : '';
    }

    if (input) {
        input.addEventListener('input', filter);
        var form = input.closest('form');
        if (form) form.addEventListener('submit', function (e) { e.preventDefault(); });
        filter();
    }
})();
</script>


<script>
(function () {
    var SPLASH = 'https://ddragon.leagueoflegends.com/cdn/img/champion/splash/';

    // 뒤로가기로 돌아왔을 때 남아 있는 오버레이 제거
    window.addEventListener('pageshow', function () {
        document.querySelectorAll('.champ-zoom').forEach(function (el) { el.parentNode.removeChild(el); });
    });

    document.querySelectorAll('.champ-item > a').forEach(function (a) {
        var id = a.parentNode.dataset.id;
        if (!id) return;
        var src = SPLASH + encodeURIComponent(id) + '_0.jpg';

        // 마우스를 올리면 큰 이미지를 미리 받아 둠 (클릭했을 때 바로 나오도록)
        a.addEventListener('mouseenter', function () { (new Image()).src = src; }, { once: true });

        a.addEventListener('click', function (e) {
            if (e.ctrlKey || e.metaKey || e.shiftKey || e.button !== 0) return;   // 새 탭 열기는 원래 동작
            e.preventDefault();

            var url = a.href, moved = false;
            function go() { if (!moved) { moved = true; location.href = url; } }

            var img = new Image();
            img.onload = function () {
                try { sessionStorage.setItem('champIntro', id); } catch (err) {}
                var ov = document.createElement('div');
                ov.className = 'champ-zoom';
                ov.style.backgroundImage = "url('" + src + "')";
                document.body.appendChild(ov);
                requestAnimationFrame(function () { ov.classList.add('on'); });
                setTimeout(go, 280);          // 페이드(0.5초)가 완전히 끝난 뒤 이동
            };
            img.onerror = go;                 // 이미지를 못 받으면 효과 없이 이동
            img.src = src;
            setTimeout(go, 3000);             // 네트워크가 느려도 3초 후엔 이동
        });
    });
})();
</script>