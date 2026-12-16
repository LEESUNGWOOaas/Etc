<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<style>
html, body { margin: 0; padding: 0; background: #0a1428; }
.cv {
    --bg: #0a1428; --panel: #111e3a; --panel2: #16264a; --line: #223560;
    --text: #e6ecf8; --muted: #8da0c6; --accent: #4d8dff; --win: #5b9bff; --lose: #ff6b7a;
    background: var(--bg); color: var(--text); min-height: 100vh; padding-bottom: 60px;
}
.cv, .cv * { box-sizing: border-box; }
.cv a { color: inherit; text-decoration: none; }
.cv h1, .cv h2, .cv h3, .cv p { margin: 0; }
.cv-wrap { max-width: 1100px; margin: 0 auto; padding: 0 20px; }

/* ---------- 상단 히어로 ---------- */
.cv-hero {
    padding: 110px 0 32px;
    background: linear-gradient(180deg, rgba(10,20,40,.55) 0%, var(--bg) 100%),
                url('https://ddragon.leagueoflegends.com/cdn/img/champion/splash/${champion.championId}_0.jpg') center 20% / cover no-repeat;
}
.cv-hero .cv-wrap { display: flex; gap: 20px; align-items: center; flex-wrap: wrap; }
.cv-portrait { width: 96px; height: 96px; border-radius: 14px; border: 2px solid var(--accent); box-shadow: 0 6px 20px rgba(0,0,0,.5); }
.cv-name { font-size: 2rem; font-weight: 800; }
.cv-title { color: var(--muted); margin-top: 2px; }
.cv-tag { display: inline-block; margin: 8px 6px 0 0; padding: 2px 10px; border-radius: 20px; background: rgba(77,141,255,.18); border: 1px solid var(--line); font-size: .78rem; color: #b8cdf5; }
.cv-back { margin-left: auto; padding: 8px 16px; border: 1px solid var(--line); border-radius: 8px; background: rgba(17,30,58,.8); font-size: .9rem; }
.cv-back:hover { border-color: var(--accent); }

/* ---------- 탭 / 통계 카드 ---------- */
.cv-tabs { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; margin: 20px 0 16px; }
.cv-tab { padding: 7px 18px; border-radius: 8px; background: var(--panel); border: 1px solid var(--line); font-weight: 700; font-size: .9rem; color: var(--muted) !important; cursor: pointer; }
.cv-tab.on { background: var(--accent); border-color: var(--accent); color: #fff !important; }
.cv-ext { margin-left: auto; font-size: .85rem; color: var(--accent) !important; }

.cv-stats { display: grid; grid-template-columns: repeat(5, 1fr); gap: 12px; margin-bottom: 20px; }
.cv-stat { background: var(--panel); border: 1px solid var(--line); border-radius: 10px; padding: 16px; text-align: center; }
.cv-stat small { display: block; color: var(--muted); font-size: .8rem; margin-bottom: 6px; }
.cv-stat b { font-size: 1.6rem; }

/* ---------- 공통 레이아웃 ---------- */
.cv-grid { display: grid; grid-template-columns: 1.25fr 1fr; gap: 20px; align-items: start; }
.cv-col { display: flex; flex-direction: column; gap: 20px; min-width: 0; }
.cv-card { background: var(--panel); border: 1px solid var(--line); border-radius: 12px; padding: 18px; }
.cv-card h3 { font-size: 1rem; font-weight: 700; margin-bottom: 14px; display: flex; flex-wrap: wrap; align-items: baseline; gap: 10px; }
.cv-card h3 small { color: var(--muted); font-weight: 400; font-size: .78rem; }
.cv-win { color: var(--win); }
.cv-lose { color: var(--lose); }
.cv-empty { color: var(--muted); font-size: .85rem; }

/* ---------- 룬 ---------- */
.cv-rpos { padding: 14px 0; border-top: 1px solid var(--line); }
.cv-rpos:first-child { border-top: 0; padding-top: 0; }
.cv-rpos-head { display: flex; flex-wrap: wrap; align-items: baseline; gap: 10px; margin-bottom: 12px; font-weight: 700; }
.cv-rpos-head small { color: var(--muted); font-weight: 400; font-size: .78rem; }
.cv-rb { display: flex; gap: 22px; flex-wrap: wrap; align-items: flex-start; }
.cv-rt { min-width: 150px; }
.cv-rt-head { display: flex; align-items: center; gap: 6px; font-size: .8rem; color: var(--muted); margin-bottom: 10px; }
.cv-rt-head img { width: 20px; height: 20px; }
.cv-rt-row { display: flex; gap: 8px; margin-bottom: 10px; }
.cv-rune { width: 34px; height: 34px; border-radius: 50%; filter: grayscale(1) brightness(.55); opacity: .5; background: #0b1730; }
.cv-rt-row.key .cv-rune { width: 42px; height: 42px; }
.cv-rune.on { filter: none; opacity: 1; box-shadow: 0 0 0 2px var(--accent); }
.cv-shards { display: flex; gap: 8px; }
.cv-shard { width: 28px; height: 28px; border-radius: 50%; background: #0b1730; border: 1px solid var(--accent); display: inline-flex; align-items: center; justify-content: center; font-size: .6rem; overflow: hidden; }
.cv-shard img { width: 100%; height: 100%; }
.cv-rune-page { font-size: .8rem; color: var(--muted); margin-bottom: 6px; }
.cv-chip { display: inline-block; margin: 0 6px 6px 0; padding: 6px 12px; border-radius: 8px; background: var(--panel2); border: 1px solid var(--line); font-size: .85rem; }

/* ---------- 아이템 / 스킬 ---------- */
.cv-row { display: flex; align-items: center; gap: 12px; padding: 10px 0; border-top: 1px solid var(--line); flex-wrap: wrap; }
.cv-row:first-of-type { border-top: 0; padding-top: 0; }
.cv-row-label { width: 44px; color: var(--muted); font-size: .8rem; flex-shrink: 0; }
.cv-row-items { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; flex: 1; min-width: 0; }
.cv-item { width: 40px; height: 40px; border-radius: 6px; border: 1px solid var(--line); background: #0b1730; }
.cv-sep { color: var(--muted); font-size: .85rem; }
.cv-row-stat { margin-left: auto; text-align: right; font-size: .8rem; color: var(--muted); line-height: 1.4; }
.cv-row-stat b { font-size: .95rem; }
.cv-ibox { display: flex; gap: 6px; flex-wrap: wrap; align-items: center; }

.cv-skills { display: flex; flex-wrap: wrap; gap: 6px; }
.cv-sk { position: relative; width: 32px; height: 38px; display: flex; align-items: center; justify-content: center; border-radius: 6px; font-weight: 800; background: var(--panel2); border: 1px solid var(--line); }
.cv-sk em { position: absolute; bottom: 1px; right: 3px; font-size: .55rem; font-style: normal; color: var(--muted); font-weight: 400; }
.cv-sk-Q { color: #5ec8ff; } .cv-sk-W { color: #6df0b0; } .cv-sk-E { color: #ffd166; }
.cv-sk-R { background: var(--accent); border-color: var(--accent); color: #fff; }

/* ---------- 카운터 요약 (전체 보기) ---------- */
.cv-ctr { display: grid; grid-template-columns: 1fr 90px 52px; gap: 10px; align-items: center; padding: 8px 0; border-top: 1px solid var(--line); font-size: .88rem; }
.cv-ctr:first-of-type { border-top: 0; }
.cv-ctr small { color: var(--muted); display: block; font-size: .72rem; }
.cv-ctr b { text-align: right; }
.cv-bar { height: 6px; border-radius: 4px; background: #0b1730; overflow: hidden; }
.cv-bar i { display: block; height: 100%; border-radius: 4px; }
.cv-bar i.w { background: var(--win); }
.cv-bar i.l { background: var(--lose); }

/* ---------- 카운터 탭 (1:1 비교) ---------- */
.cv-vs-grid { display: grid; grid-template-columns: minmax(0, 1.5fr) minmax(0, 1fr); gap: 20px; align-items: start; }
.cv-vs-grid > * { min-width: 0; }
.cv-vs-head { display: flex; align-items: center; justify-content: space-between; gap: 16px; margin: 16px 0 22px; }
.cv-vs-side { display: flex; align-items: center; gap: 12px; }
.cv-vs-side.right { text-align: right; }
.cv-enemy-row { display: grid; grid-template-columns: 1fr 76px 68px; align-items: center; padding: 10px 14px; border-top: 1px solid var(--line); cursor: pointer; font-size: .88rem; }
.cv-enemy-row.on { background: rgba(77,141,255,.16); }
.cv-search { width: 100%; height: 38px; padding: 0 12px; border-radius: 8px; border: 1px solid var(--line); background: #0b1730; color: var(--text); outline: none; font-size: .9rem; }
.cv-search:focus { border-color: var(--accent); }

/* ---------- 매치업 가이드 ---------- */
.cv-guide { color: #c3d0ec; word-break: break-word; }
.cv-guide h4 { font-size: .9rem; font-weight: 700; margin: 16px 0 8px; color: var(--text); }
.cv-gkv { display: flex; gap: 12px; padding: 6px 0; border-top: 1px solid var(--line); font-size: .85rem; line-height: 1.5; }
.cv-gkv > span:first-child { color: var(--muted); min-width: 110px; flex-shrink: 0; }
.cv-gkv > span:last-child { word-break: break-word; min-width: 0; }
.cv-gbox { background: var(--panel2); border: 1px solid var(--line); border-radius: 8px; padding: 8px 12px; margin-bottom: 8px; font-size: .85rem; line-height: 1.6; }

/* ---------- 챔피언 정보 ---------- */
.cv-blurb { color: #c3d0ec; line-height: 1.6; font-size: .9rem; margin-bottom: 16px; }
.cv-info { margin-bottom: 8px; font-size: .85rem; }
.cv-info .cv-bar { margin-top: 4px; height: 8px; }
.cv-alert { background: var(--panel); border: 1px dashed var(--line); border-radius: 12px; padding: 20px; color: var(--muted); text-align: center; margin-bottom: 20px; }

@media (max-width: 900px) {
    .cv-grid, .cv-vs-grid { grid-template-columns: 1fr; }
    .cv-stats { grid-template-columns: repeat(3, 1fr); }
    .cv-back { margin-left: 0; }
}

/* 목록에서 넘어올 때의 전체화면 이미지 (서서히 사라짐) */
.champ-zoom {
    position: fixed;
    inset: 0;
    z-index: 9999;
    background-size: cover;
    background-position: center 20%;
    opacity: 0;
    pointer-events: none;
    transition: opacity 0.45s ease, transform 0.7s ease;
    transform: scale(1.03);
}
.champ-zoom.on {
    opacity: 1;
    transform: scale(1);
}

/* View 페이지 진입 페이드인 */
.cv-enter-init {
    opacity: 0;
}
.cv-enter-active {
    opacity: 1;
    transition: opacity 0.95s ease;
}
.champ-intro {
    display: none; position: fixed; inset: 0; z-index: 9999; pointer-events: none;
    background: #0a1428 center 20% / cover no-repeat;
    opacity: 1; transform: scale(1);
    transition: opacity .4s ease, transform .5s ease;
}
.champ-intro.out { opacity: 0; transform: scale(1.06); }
</style>
<!-- 첫화면 효과  -->
<!-- 목록에서 넘어올 때의 전체화면 이미지 효과 -->
<div id="champIntro" class="champ-intro"></div>
<script>
(function () {
    var el = document.getElementById('champIntro');
    var champId = "${champion.championId}";
    var fromId = null;
    try { fromId = sessionStorage.getItem('champIntro'); sessionStorage.removeItem('champIntro'); } catch (e) {}

    function remove() { if (el && el.parentNode) el.parentNode.removeChild(el); }

    // 목록에서 이 챔피언을 눌러 온 경우에만 실행 (주소 직접 입력, 새로고침은 효과 없음)
    if (!fromId || fromId.toLowerCase() !== champId.toLowerCase()) { remove(); return; }

    el.style.backgroundImage = "url('https://ddragon.leagueoflegends.com/cdn/img/champion/splash/" + encodeURIComponent(champId) + "_0.jpg')";
    el.style.display = 'block';

    // 이미지가 한 번 그려진 뒤(두 프레임 + 0.25초) 사라지기 시작
    requestAnimationFrame(function () {
        requestAnimationFrame(function () {
            setTimeout(function () { el.classList.add('out'); }, 60);
        });
    });
    setTimeout(remove, 800);

    window.addEventListener('pageshow', function (e) { if (e.persisted) remove(); });   // 뒤로가기 캐시 대응
})();
</script>
<div class="cv">

    <!-- ================= 챔피언 ================= -->
    <header class="cv-hero">
        <div class="cv-wrap">
            <img class="cv-portrait"
                 src="https://ddragon.leagueoflegends.com/cdn/${champion.version}/img/champion/${champion.championId}.png"
                 alt="${champion.championId}">
            <div>
                <h1 class="cv-name"><c:out value="${champion.name}"/></h1>
                <p class="cv-title"><c:out value="${champion.title}"/></p>
                <div>
                    <c:forEach var="t" items="${fn:split(champion.tags, ',')}">
                        <span class="cv-tag">${t}</span>
                    </c:forEach>
                </div>
            </div>
            <a href="/front/game/gameList" class="cv-back">← 목록으로</a>
        </div>
    </header>

    <div class="cv-wrap">

        <c:choose>
        <c:when test="${not empty analysis}">
            <c:set var="d" value="${analysis.data}"/>
            <c:set var="st" value="${d.summary.average_stats}"/>
            <c:set var="curPos" value="${not empty analysis.position ? fn:toLowerCase(analysis.position) : 'mid'}"/>

            <!-- ================= 포지션 탭 + 보기 탭 ================= -->
            <div class="cv-tabs">
                <c:forEach var="p" items="${d.summary.positions}">
                    <a class="cv-tab ${fn:toLowerCase(p.name) == curPos ? 'on' : ''}"
                       href="/front/game/${champion.championId}?position=${fn:toLowerCase(p.name)}">${p.name}</a>
                </c:forEach>

                <button type="button" class="cv-tab on" id="btnOverviewTab" onclick="switchViewTab('overview');">전체 보기</button>
                <button type="button" class="cv-tab" id="btnCounterTab" onclick="switchViewTab('counter');">카운터</button>

                <c:if test="${not empty analysis.opggUrl}">
                    <a class="cv-ext" href="<c:out value='${analysis.opggUrl}'/>" target="_blank" rel="noopener">OP.GG에서 자세히 보기 ↗</a>
                </c:if>
            </div>

            <!-- ================= 핵심 지표 ================= -->
            <div class="cv-stats">
                <div class="cv-stat"><small>티어</small><b>${st.tier}티어</b></div>
                <div class="cv-stat"><small>승률</small>
                    <b class="${st.win_rate >= 0.5 ? 'cv-win' : 'cv-lose'}"><fmt:formatNumber value="${st.win_rate}" type="percent" maxFractionDigits="1"/></b></div>
                <div class="cv-stat"><small>픽률</small>
                    <b><fmt:formatNumber value="${st.pick_rate}" type="percent" maxFractionDigits="1"/></b></div>
                <div class="cv-stat"><small>밴률</small>
                    <b><fmt:formatNumber value="${st.ban_rate}" type="percent" maxFractionDigits="1"/></b></div>
                <div class="cv-stat"><small>KDA</small>
                    <b><fmt:formatNumber value="${st.kda}" maxFractionDigits="2"/></b></div>
            </div>

            <!-- ================= 전체 보기 ================= -->
            <div class="cv-grid" id="mainOverviewGrid">

                <!-- 왼쪽: 룬 / 아이템 / 스킬 -->
                <div class="cv-col">

                    <!-- 포지션별 추천 룬 (아래 스크립트가 채움) -->
                    <section class="cv-card">
                        <h3>포지션별 추천 룬 <small>포지션마다 op.gg가 제공하는 대표 세트 1개</small></h3>
                        <div id="runeByPos"></div>
                    </section>

                    <section class="cv-card">
                        <h3>추천 아이템 빌드</h3>
                        <c:set var="rowKeys" value="${['starter_items','core_items','boots']}"/>
                        <c:set var="rowLabels" value="${['시작','핵심','신발']}"/>
                        <c:set var="rowSeps" value="${['+','→','/']}"/>
                        <c:forEach var="key" items="${rowKeys}" varStatus="rs">
                            <c:set var="it" value="${d[key]}"/>
                            <c:if test="${not empty it}">
                            <div class="cv-row">
                                <div class="cv-row-label">${rowLabels[rs.index]}</div>
                                <div class="cv-row-items">
                                    <c:forEach var="n" items="${it.ids_names}" varStatus="s">
                                        <c:set var="iid" value="${it.ids[s.index]}"/>
                                        <c:choose>
                                            <c:when test="${not empty iid}">
                                                <img class="cv-item" src="https://ddragon.leagueoflegends.com/cdn/${champion.version}/img/item/${iid}.png"
                                                     alt="<c:out value='${n}'/>" title="<c:out value='${n}'/>">
                                            </c:when>
                                            <c:otherwise><span class="cv-chip"><c:out value="${n}"/></span></c:otherwise>
                                        </c:choose>
                                        <c:if test="${!s.last}"><span class="cv-sep">${rowSeps[rs.index]}</span></c:if>
                                    </c:forEach>
                                </div>
                                <div class="cv-row-stat">
                                    <b class="${it.win / it.play >= 0.5 ? 'cv-win' : 'cv-lose'}"><fmt:formatNumber value="${it.win / it.play}" type="percent" maxFractionDigits="1"/></b>
                                    <br>픽률 <fmt:formatNumber value="${it.pick_rate}" type="percent" maxFractionDigits="1"/> · ${it.play}판
                                </div>
                            </div>
                            </c:if>
                        </c:forEach>
                    </section>

                    <c:if test="${not empty d.skills.order}">
                    <section class="cv-card">
                        <h3>스킬 순서
                            <small>픽률 <fmt:formatNumber value="${d.skills.pick_rate}" type="percent" maxFractionDigits="1"/></small></h3>
                        <div class="cv-skills">
                            <c:forEach var="k" items="${d.skills.order}" varStatus="s">
                                <span class="cv-sk cv-sk-${k}">${k}<em>${s.count}</em></span>
                            </c:forEach>
                        </div>
                    </section>
                    </c:if>
                </div>

                <!-- 오른쪽: 카운터 요약 (상위 3명) -->
                <div class="cv-col">
                    <section class="cv-card">
                        <h3>
                            상대하기 어려운 챔피언 <small>이 챔피언의 승률</small>
                            <a class="cv-ext"
                               href="https://op.gg/ko/lol/champions/${fn:toLowerCase(champion.championId)}/counters/${curPos}"
                               target="_blank" rel="noopener">OP.GG 카운터 ↗</a>
                        </h3>
                        <c:forEach var="c" items="${d.weak_counters}">
                            <c:set var="rawWr" value="${empty c.my_win_rate ? 0 : c.my_win_rate}"/>
                            <c:set var="wr" value="${rawWr > 1 ? rawWr / 100.0 : rawWr}"/>
                            <div class="cv-ctr">
                                <div><c:out value="${c.champion_name}"/><small><c:out value="${c.play}"/>판</small></div>
                                <div class="cv-bar"><i class="l" style="width:${wr * 100}%"></i></div>
                                <b class="cv-lose"><fmt:formatNumber value="${wr}" type="percent" maxFractionDigits="1"/></b>
                            </div>
                        </c:forEach>
                        <c:if test="${empty d.weak_counters}">
                            <p class="cv-empty">
                                <c:out value="${not empty d.counters_meta.message ? d.counters_meta.message : 'weak_counters 데이터가 없습니다.'}"/>
                            </p>
                        </c:if>
                    </section>

                    <section class="cv-card">
                        <h3>상대하기 쉬운 챔피언 <small>이 챔피언의 승률</small></h3>
                        <c:forEach var="c" items="${d.strong_counters}">
                            <c:set var="rawWr" value="${empty c.my_win_rate ? 0 : c.my_win_rate}"/>
                            <c:set var="wr" value="${rawWr > 1 ? rawWr / 100.0 : rawWr}"/>
                            <div class="cv-ctr">
                                <div><c:out value="${c.champion_name}"/><small><c:out value="${c.play}"/>판</small></div>
                                <div class="cv-bar"><i class="w" style="width:${wr * 100}%"></i></div>
                                <b class="cv-win"><fmt:formatNumber value="${wr}" type="percent" maxFractionDigits="1"/></b>
                            </div>
                        </c:forEach>
                        <c:if test="${empty d.strong_counters}">
                            <p class="cv-empty">strong_counters 데이터가 없습니다.</p>
                        </c:if>
                    </section>
                </div>

            </div>

            <!-- ================= 카운터 탭 (1:1 매치업 비교) ================= -->
            <div id="counterMatchupView" style="display:none; margin-top:16px;">

                <!-- 포지션 선택 -->
                <div style="display:flex; flex-wrap:wrap; align-items:center; gap:8px; margin-bottom:16px;">
                    <span style="font-size:.82rem; color:var(--muted); margin-right:4px;">카운터 포지션:</span>
                    <c:forEach var="p" items="${d.summary.positions}">
                        <c:set var="pLower" value="${fn:toLowerCase(p.name)}"/>
                        <button type="button"
                                class="cv-tab counter-lane-btn ${pLower == curPos ? 'on' : ''}"
                                data-lane="${pLower}"
                                onclick="selectCounterLane('${pLower}');">
                            <input type="radio" name="counterLaneRadio" value="${pLower}"
                                   style="display:none;" ${pLower == curPos ? 'checked' : ''}>
                            ${p.name}
                        </button>
                    </c:forEach>
                    <span id="counterLaneStatus" style="margin-left:auto; font-size:.8rem; color:var(--muted);"></span>
                </div>

                <div class="cv-vs-grid">

                    <!-- 왼쪽: 선택한 상대와의 1:1 비교 + 매치업 가이드 -->
                    <section class="cv-card" id="matchupDetailCard">
                        <div style="display:flex; justify-content:space-between; align-items:center; gap:10px; flex-wrap:wrap;">
                            <h3 style="margin-bottom:0;">
                                <c:out value="${champion.name}"/> vs <span id="enemyName">상대 챔피언 선택</span>
                            </h3>
                            <a id="opggCounterLink" class="cv-ext" style="margin-left:0;"
                               href="https://op.gg/ko/lol/champions/${fn:toLowerCase(champion.championId)}/counters/${curPos}"
                               target="_blank" rel="noopener">OP.GG 카운터 페이지 ↗</a>
                        </div>

                        <div class="cv-vs-head">
                            <div class="cv-vs-side">
                                <img class="cv-portrait" style="width:68px; height:68px;"
                                     src="https://ddragon.leagueoflegends.com/cdn/${champion.version}/img/champion/${champion.championId}.png"
                                     alt="<c:out value='${champion.name}'/>">
                                <div>
                                    <b id="myMainWinRate" class="cv-win" style="font-size:1.5rem;">-</b>
                                    <div style="font-size:.82rem; color:var(--muted);"><c:out value="${champion.name}"/></div>
                                </div>
                            </div>

                            <div style="text-align:center; color:var(--muted); font-size:.85rem; font-weight:700;">VS</div>

                            <div class="cv-vs-side right">
                                <div>
                                    <b id="enemyMainWinRate" class="cv-lose" style="font-size:1.5rem;">-</b>
                                    <div id="enemySubName" style="font-size:.82rem; color:var(--muted);">상대</div>
                                </div>
                                <img id="enemyPortrait" class="cv-portrait" style="width:68px; height:68px;"
                                     src="https://ddragon.leagueoflegends.com/cdn/${champion.version}/img/champion/${champion.championId}.png"
                                     alt="상대 챔피언">
                            </div>
                        </div>

                        <div id="matchupMetrics"></div>
                    </section>

                    <!-- 오른쪽: 해당 포지션의 전체 상대 챔피언 -->
                    <section class="cv-card" style="padding:0; overflow:hidden;">
                        <div style="padding:10px 14px; border-bottom:1px solid var(--line);">
                            <input type="text" id="enemySearch" class="cv-search" placeholder="챔피언 검색 (가렌, 아리 ...)" autocomplete="off">
                        </div>
                        <div style="display:grid; grid-template-columns:1fr 76px 68px; padding:12px 14px; border-bottom:1px solid var(--line); color:var(--muted); font-size:.8rem; font-weight:700;">
                            <div>상대 챔피언 (<span id="enemyTotalCount">0</span>)</div>
                            <div id="sortWinRate" style="text-align:right; cursor:pointer;" onclick="sortEnemies('winRate');">승률</div>
                            <div id="sortPlay" style="text-align:right; cursor:pointer; color:var(--accent);" onclick="sortEnemies('play');">게임</div>
                        </div>
                        <div id="enemyListBox" style="max-height:540px; overflow-y:auto;"></div>
                    </section>

                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="cv-alert" style="margin-top:24px;">op.gg 데이터를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.</div>
        </c:otherwise>
        </c:choose>

        <!-- ================= 챔피언 기본 정보 ================= -->
        <section class="cv-card" style="margin-top:20px;">
            <h3>챔피언 정보</h3>
            <p class="cv-blurb"><c:out value="${champion.blurb}"/></p>
            <div class="cv-grid" style="grid-template-columns:1fr 1fr; gap:12px 24px;">
                <div class="cv-info">공격 ${champion.attack}<div class="cv-bar"><i class="l" style="width:${champion.attack * 10}%"></i></div></div>
                <div class="cv-info">방어 ${champion.defense}<div class="cv-bar"><i class="w" style="width:${champion.defense * 10}%"></i></div></div>
                <div class="cv-info">마법 ${champion.magic}<div class="cv-bar"><i class="w" style="width:${champion.magic * 10}%"></i></div></div>
                <div class="cv-info">난이도 ${champion.difficulty}<div class="cv-bar"><i class="w" style="width:${champion.difficulty * 10}%"></i></div></div>
            </div>
        </section>

    </div>
</div>

<script>
/* ================================================================
   0. 공통 변수 / 유틸
   ================================================================ */
var ddragonVersion = "${empty champion.version ? '14.24.1' : champion.version}";
var myChampionId   = "${champion.championId}";
var curLane        = "${empty curPos ? 'mid' : curPos}";   // 카운터 탭에서 선택 중인 포지션

var DD_CDN   = 'https://ddragon.leagueoflegends.com/cdn/';
var RUNE_IMG = DD_CDN + 'img/';

function esc(s) {
    return String(s == null ? '' : s).replace(/[&<>"']/g, function (ch) {
        return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[ch];
    });
}
// 승률 표시 함수 2종
// pct()    : 소수 둘째 자리까지 표시 (예: 46.15%). 승리 횟수 ÷ 판수로 직접 계산한 값에만 사용.
// pctInt() : 정수로 표시 (예: 49%). op.gg의 lane meta 응답은 win_rate, pick_rate를
//            0.49처럼 이미 소수 둘째 자리로 반올림해서 주기 때문에, pct()로 표시하면
//            49.00%처럼 실제 없는 정밀도가 있는 것처럼 보임.
function pct(v)    { return (Number(v || 0) * 100).toFixed(2) + '%'; }
function pctInt(v) { return Math.round(Number(v || 0) * 100) + '%'; }
function champImg(id) { return DD_CDN + ddragonVersion + '/img/champion/' + encodeURIComponent(id) + '.png'; }

function rateBadge(hasVs) {
    return '<span style="display:inline-block; padding:2px 8px; border-radius:10px; font-size:.72rem; font-weight:700; margin-right:6px;'
         + ' background:' + (hasVs ? 'rgba(77,141,255,.2)' : 'rgba(141,160,198,.18)') + ';'
         + ' color:' + (hasVs ? 'var(--accent)' : 'var(--muted)') + ';">'
         + (hasVs ? '상대 승률' : '전체 승률') + '</span>';
}

function metricBarRow(label, leftText, rightText, leftSharePct) {
    var p = Math.max(0, Math.min(100, Number(leftSharePct || 50)));
    return '<div style="margin-bottom:14px;">'
         + '<div style="display:flex; justify-content:space-between; font-size:.9rem; font-weight:700; margin-bottom:5px;">'
         + '<span style="color:var(--win);">' + leftText + '</span>'
         + '<span style="color:var(--muted); font-weight:500; font-size:.8rem;">' + label + '</span>'
         + '<span style="color:#a78bfa;">' + rightText + '</span></div>'
         + '<div style="height:7px; border-radius:4px; background:#7c5cff; overflow:hidden;">'
         + '<div style="width:' + p + '%; height:100%; background:#14b8a6;"></div></div></div>';
}

/* ================================================================
   1. 룬 보드 (op.gg 스타일: 선택된 룬만 컬러, 나머지는 회색)
   ================================================================ */
var runeTreesPromise = null;
function loadRuneTrees() {
    if (!runeTreesPromise) {
        runeTreesPromise = fetch(DD_CDN + ddragonVersion + '/data/ko_KR/runesReforged.json')
            .then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); });
    }
    return runeTreesPromise;
}

// 능력치 파편: [Data Dragon 이미지 파일, 이름]  (파일명은 직접 확인하지 못했고, 이미지가 없으면 이름 글자로 대체됨)
var SHARD = {
    5008: ['StatModsAdaptiveForceIcon.png', '적응형 능력치'],
    5005: ['StatModsAttackSpeedIcon.png',   '공격 속도'],
    5007: ['StatModsCDRScalingIcon.png',    '스킬 가속'],
    5002: ['StatModsArmorIcon.png',         '방어력'],
    5003: ['StatModsMagicResIcon.png',      '마법 저항력'],
    5001: ['StatModsHealthScalingIcon.png', '체력(성장)'],
    5011: ['StatModsHealthPlusIcon.png',    '체력'],
    5010: ['StatModsMovementSpeedIcon.png', '이동 속도'],
    5013: ['StatModsTenacityIcon.png',      '강인함']
};

function nums(arr) { return (arr || []).map(Number).filter(function (n) { return n > 0; }); }
function runeSel(o) {
    return {
        primaryPage: Number(o.primary_page_id || 0),
        secondaryPage: Number(o.secondary_page_id || 0),
        primary: nums(o.primary_rune_ids),
        secondary: nums(o.secondary_rune_ids),
        shards: nums(o.stat_mod_ids),
        primaryName: o.primary_page_name || '',
        secondaryName: o.secondary_page_name || '',
        primaryNames: o.primary_rune_names || [],
        secondaryNames: o.secondary_rune_names || []
    };
}
function chipList(names) {
    return (names || []).map(function (n) { return '<span class="cv-chip">' + esc(n) + '</span>'; }).join('');
}
function treeHtml(tree, selected, minor) {
    var h = '<div class="cv-rt"><div class="cv-rt-head"><img src="' + RUNE_IMG + tree.icon + '" alt=""> ' + esc(tree.name) + '</div>';
    tree.slots.forEach(function (slot, i) {
        if (minor && i === 0) return;                       // 보조 룬에는 핵심 룬 줄이 없음
        h += '<div class="cv-rt-row' + (i === 0 ? ' key' : '') + '">';
        slot.runes.forEach(function (r) {
            h += '<img class="cv-rune' + (selected.indexOf(r.id) > -1 ? ' on' : '') + '" src="' + RUNE_IMG + r.icon
               + '" alt="' + esc(r.name) + '" title="' + esc(r.name) + '">';
        });
        h += '</div>';
    });
    return h + '</div>';
}
function shardHtml(ids) {
    if (!ids.length) return '';
    var h = '<div class="cv-rt"><div class="cv-rt-head">능력치 파편</div><div class="cv-shards">';
    ids.forEach(function (id) {
        var s = SHARD[id];
        h += '<span class="cv-shard" title="' + esc(s ? s[1] : id) + '">'
           + (s ? '<img src="' + RUNE_IMG + 'perk-images/StatMods/' + s[0] + '" alt="' + esc(s[1]) + '" onerror="this.parentNode.textContent=this.alt">' : esc(id))
           + '</span>';
    });
    return h + '</div></div>';
}
function renderRuneBoard(el, sel) {
    function fallback() {                                   // 그림을 못 만들면 이름 칩으로 대체
        el.innerHTML = '<div style="width:100%;"><div class="cv-rune-page">' + esc(sel.primaryName) + '</div>' + chipList(sel.primaryNames)
                     + '<div class="cv-rune-page" style="margin-top:8px;">' + esc(sel.secondaryName) + '</div>' + chipList(sel.secondaryNames) + '</div>';
    }
    if (!sel.primary.length || !sel.secondary.length) { fallback(); return; }
    loadRuneTrees().then(function (trees) {
        var p = trees.filter(function (t) { return t.id === sel.primaryPage; })[0];
        var s = trees.filter(function (t) { return t.id === sel.secondaryPage; })[0];
        if (!p || !s) { fallback(); return; }
        el.innerHTML = treeHtml(p, sel.primary, false) + treeHtml(s, sel.secondary, true) + shardHtml(sel.shards);
    }).catch(fallback);
}

/* ================================================================
   2. 전체 보기: 포지션별 추천 룬
   ================================================================ */
var RUNE_POS = [<c:forEach var="p" items="${d.summary.positions}" varStatus="s">"${fn:toLowerCase(p.name)}"<c:if test="${!s.last}">,</c:if></c:forEach>];
var PAGE_POS = "${empty curPos ? 'mid' : curPos}";
var runePosCache = {};

function runeStat(r) {
    var play = Number(r.play || 0), win = Number(r.win || 0), parts = [];
    if (play > 0) parts.push('승률 <b style="color:' + (win / play >= 0.5 ? 'var(--win)' : 'var(--lose)') + ';">' + (win / play * 100).toFixed(1) + '%</b>');
    if (r.pick_rate != null) parts.push('픽률 ' + (Number(r.pick_rate) * 100).toFixed(1) + '%');
    if (play > 0) parts.push(play.toLocaleString() + '판');
    return parts.join(' · ');
}

function loadPosRune(pos) {
    var head = document.getElementById('runeStat_' + pos);
    var board = document.getElementById('runeBoard_' + pos);
    var muted = '<span style="color:var(--muted); font-size:.85rem;">';
    function show(r) {
        if (!r || !r.primary_rune_ids) {
            head.textContent = '';
            board.innerHTML = muted + '이 포지션의 룬 데이터가 없습니다.</span>';
            return;
        }
        head.innerHTML = runeStat(r);
        renderRuneBoard(board, runeSel(r));
    }
    if (runePosCache[pos]) { show(runePosCache[pos]); return; }
    fetch('/front/game/' + encodeURIComponent(myChampionId) + '/runes?position=' + encodeURIComponent(pos))
        .then(function (res) { if (!res.ok) throw new Error(res.status); return res.json(); })
        .then(function (r) { runePosCache[pos] = r; show(r); })
        .catch(function () { head.textContent = ''; board.innerHTML = muted + '룬을 불러오지 못했습니다.</span>'; });
}

(function () {
    var box = document.getElementById('runeByPos');
    if (!box || !RUNE_POS.length) return;
    var order = RUNE_POS.slice().sort(function (a, b) { return (b === PAGE_POS) - (a === PAGE_POS); });   // 현재 포지션이 맨 위
    var html = '';
    order.forEach(function (pos) {
        html += '<div class="cv-rpos"><div class="cv-rpos-head">' + pos.toUpperCase()
              + '<small id="runeStat_' + pos + '">불러오는 중...</small></div>'
              + '<div class="cv-rb" id="runeBoard_' + pos + '"></div></div>';
    });
    box.innerHTML = html;
    order.forEach(function (pos) { loadPosRune(pos); });
})();

/* ================================================================
   3. 카운터 탭: 매치업 가이드 표시
   ================================================================ */
var guideCache = {};
var guideRunes = [];

// 소환사 주문 번호 → [Data Dragon 이미지, 이름]
var SPELL = {
    1:['SummonerBoost','정화'], 3:['SummonerExhaust','탈진'], 4:['SummonerFlash','점멸'], 6:['SummonerHaste','유체화'],
    7:['SummonerHeal','회복'], 11:['SummonerSmite','강타'], 12:['SummonerTeleport','순간이동'], 13:['SummonerMana','총명'],
    14:['SummonerDot','점화'], 21:['SummonerBarrier','방어막'], 32:['SummonerSnowball','표식']
};

// 가이드에 표시할 항목: [응답의 키, 화면 제목, 최대 개수]
// 가이드 응답에는 counters, single_items, combination_items, single_runes, rune_pages, trends 등
// 길고 복잡한 항목도 들어 있어서 아래 항목만 골라서 보여줌
var GSHOW = [
    ['opponent_champion_tip', '상대 팁',     1],
    ['summoner_spells',       '소환사 주문', 3],
    ['runes',                 '추천 룬',     2],
    ['core_items',            '핵심 아이템', 3],
    ['boots',                 '신발',        2],
    ['starter_items',         '시작 아이템', 2],
    ['skills',                '스킬 순서',   2]
];

function statLine(o) {
    var play = Number(o.play || 0), win = Number(o.win || 0), parts = [];
    if (play > 0) parts.push('승률 <b>' + (win / play * 100).toFixed(1) + '%</b>');
    if (o.pick_rate != null) parts.push('픽률 ' + (Number(o.pick_rate) * 100).toFixed(1) + '%');
    if (play > 0) parts.push(play.toLocaleString() + '판');
    return parts.length ? '<div style="color:var(--muted); font-size:.78rem; margin-top:6px;">' + parts.join(' · ') + '</div>' : '';
}
function spellsHtml(o) {
    var ids = o.ids || [], names = [], h = '<div class="cv-ibox">';
    ids.forEach(function (id, i) {
        var s = SPELL[id];
        if (s) {
            names.push(s[1]);
            h += '<img class="cv-item" src="' + DD_CDN + ddragonVersion + '/img/spell/' + s[0] + '.png" alt="' + s[1] + '" title="' + s[1] + '">';
        } else {
            var nm = (o.ids_names && o.ids_names[i]) || id;
            names.push(nm);
            h += '<span class="cv-chip">' + esc(nm) + '</span>';
        }
    });
    return h + '</div>'
         + (names.length ? '<div style="font-size:.8rem; margin-top:4px;">' + esc(names.join(' + ')) + '</div>' : '')
         + statLine(o);
}
function itemsHtml(o) {
    var ids = o.ids || [], names = o.ids_names || [], n = Math.max(ids.length, names.length);
    var h = '<div class="cv-ibox">';
    for (var i = 0; i < n; i++) {
        h += ids[i] != null
            ? '<img class="cv-item" src="' + DD_CDN + ddragonVersion + '/img/item/' + ids[i] + '.png" alt="' + esc(names[i] || '') + '" title="' + esc(names[i] || '') + '">'
            : '<span class="cv-chip">' + esc(names[i]) + '</span>';
    }
    return h + '</div>' + statLine(o);
}
function skillsHtml(o) {
    var h = '<div class="cv-skills">';
    o.order.forEach(function (k, i) { h += '<span class="cv-sk cv-sk-' + esc(k) + '">' + esc(k) + '<em>' + (i + 1) + '</em></span>'; });
    return h + '</div>' + statLine(o);
}
function gSection(k, v) {
    if (typeof v === 'string') return '<div class="cv-gbox">' + esc(v) + '</div>';
    var arr = Array.isArray(v) ? v : [v];
    if (k === 'summoner_spells') return arr.map(spellsHtml).join('<div style="height:8px;"></div>');
    if (k === 'runes') {
        guideRunes = arr;
        return arr.map(function (r, i) {
            return '<div class="cv-gbox"><div id="guideRuneBoard_' + i + '" class="cv-rb"></div>' + statLine(r) + '</div>';
        }).join('');
    }
    if (k === 'skills') return arr.map(skillsHtml).join('');
    return arr.map(itemsHtml).join('');       // core_items, boots, starter_items
}
function renderGuide(text) {
    guideRunes = [];
    var obj;
    try { obj = JSON.parse(text); } catch (e) { return esc(text); }
    var d = (obj && obj.data !== undefined) ? obj.data : obj;
    if (d === null || typeof d !== 'object') return esc(text);

    var html = '';
    GSHOW.forEach(function (g) {
        var v = d[g[0]];
        if (v === null || v === undefined || v === '' || (Array.isArray(v) && !v.length)) return;
        if (Array.isArray(v)) v = v.slice(0, g[2]);
        html += '<h4>' + g[1] + '</h4>' + gSection(g[0], v);
    });
    return html || '<span style="color:var(--muted)">표시할 가이드 내용이 없습니다.</span>';
}
function showGuide(text) {
    var box = document.getElementById('matchupGuide');
    if (!box) return;
    box.innerHTML = text ? renderGuide(text) : '가이드 데이터가 없습니다.';
    guideRunes.forEach(function (r, i) {
        var gb = document.getElementById('guideRuneBoard_' + i);
        if (gb) renderRuneBoard(gb, runeSel(r));
    });
}

/* ================================================================
   4. 카운터 탭: 상대 챔피언 목록 / 검색 / 정렬
   ================================================================ */
var laneCache = {};
var counterEnemies = [];
var shown = [];
var sortKey = 'games';         // 'games'(게임 수) 또는 'rate'(승률)
var query = '';
var selectedOpp = '';

// 목록 항목마다 표시할 승률/게임 수를 정함: 상대 전적이 있으면 그 값, 없으면 포지션 평균
function normalizeEnemy(it) {
    it.hasVs = it.vsWinRate != null;
    it.rate  = it.hasVs ? it.vsWinRate : it.laneWinRate;
    it.games = it.hasVs ? it.vsPlay : it.play;
}

function visibleList() {
    var q = query.trim().toLowerCase();
    var list = counterEnemies.filter(function (it) {
        return !q || it.name.toLowerCase().indexOf(q) > -1 || String(it.imageId || '').toLowerCase().indexOf(q) > -1;
    });
    list.sort(function (a, b) { return b[sortKey] - a[sortKey]; });
    return list;
}

function renderEnemyList(autoSelect) {
    var box = document.getElementById('enemyListBox');
    shown = visibleList();
    document.getElementById('enemyTotalCount').textContent = shown.length;
    var hw = document.getElementById('sortWinRate'), hp = document.getElementById('sortPlay');
    hw.textContent = '승률';
    hw.title = '파란 "상대 승률": 내 챔피언과 맞붙은 판의 승률 / 회색 "전체 승률": 이 챔피언의 포지션 전체 평균';
    hw.style.color = sortKey === 'rate' ? 'var(--accent)' : '';
    hp.style.color = sortKey === 'games' ? 'var(--accent)' : '';

    if (!counterEnemies.length) {
        box.innerHTML = '<div style="padding:18px; color:var(--muted); font-size:.85rem;">해당 포지션의 챔피언 데이터를 불러오지 못했습니다.</div>';
        document.getElementById('matchupMetrics').innerHTML = '';
        return;
    }
    if (!shown.length) {
        box.innerHTML = '<div style="padding:18px; color:var(--muted); font-size:.85rem;">검색 결과가 없습니다.</div>';
        return;
    }

    var html = '';
    for (var i = 0; i < shown.length; i++) {
        var it = shown[i];
        var color = it.rate >= 0.5 ? 'var(--win)' : 'var(--lose)';
        html += '<div class="cv-enemy-row' + (it.opponentKey === selectedOpp ? ' on' : '') + '" id="enemyRow_' + i + '" onclick="selectEnemy(' + i + ')">'
        + '<div style="display:flex; align-items:center; gap:8px; min-width:0;">'
        + (it.imageId ? '<img src="' + champImg(it.imageId) + '" alt="" style="width:28px; height:28px; border-radius:50%; flex-shrink:0;">' : '')
        + '<span style="overflow:hidden; text-overflow:ellipsis; white-space:nowrap;">' + esc(it.name) + '</span></div>'
        + '<div style="text-align:right;">'
        +   '<div style="font-weight:700; color:' + color + ';">' + (it.hasVs ? pct(it.rate) : pctInt(it.rate)) + '</div>'
        +   '<div style="font-size:.65rem; color:' + (it.hasVs ? 'var(--accent)' : 'var(--muted)') + ';">' + (it.hasVs ? '상대 승률' : '전체 승률') + '</div>'
        + '</div>'
        + '<div style="text-align:right;">'
        +   '<div style="color:var(--muted);">' + Number(it.games).toLocaleString() + '</div>'
        +   '<div style="font-size:.65rem; color:var(--muted);">' + (it.hasVs ? '맞대결' : '전체') + '</div>'
        + '</div>'
        + '</div>';
    }
    box.innerHTML = html;

    if (autoSelect) selectEnemy(0);
}

function selectEnemy(idx) {
    var it = shown[idx];
    if (!it) return;
    selectedOpp = it.opponentKey;

    document.querySelectorAll('.cv-enemy-row').forEach(function (r) { r.classList.remove('on'); });
    var row = document.getElementById('enemyRow_' + idx);
    if (row) row.classList.add('on');

    document.getElementById('enemyName').textContent = it.name;
    document.getElementById('enemySubName').textContent = it.name;
    var img = document.getElementById('enemyPortrait');
    img.style.visibility = it.imageId ? 'visible' : 'hidden';
    if (it.imageId) img.src = champImg(it.imageId);

    var html;
    if (it.hasVs) {
        document.getElementById('myMainWinRate').textContent = pct(it.vsWinRate);
        document.getElementById('enemyMainWinRate').textContent = pct(1 - it.vsWinRate);
        html = metricBarRow('상대 승률', pct(it.vsWinRate), pct(1 - it.vsWinRate), it.vsWinRate * 100)
             + '<div style="color:var(--muted); font-size:.82rem; margin-bottom:14px;">' + rateBadge(true)
             + '맞붙은 ' + Number(it.vsPlay).toLocaleString() + '판 기준</div>';
    } else {
        document.getElementById('myMainWinRate').textContent = '-';
        document.getElementById('enemyMainWinRate').textContent = '-';
        var anyVs = counterEnemies.some(function (x) { return x.hasVs; });
        html = '<div style="font-size:.9rem; margin-bottom:6px;">' + rateBadge(false)
             + esc(it.name) + ' <b>' + pctInt(it.laneWinRate) + '</b>'
             + ' <span style="color:var(--muted); font-size:.8rem;">(' + curLane.toUpperCase() + ' 모든 상대 평균)</span></div>'
             + '<div style="color:var(--muted); font-size:.82rem; margin-bottom:14px;">'
             + (anyVs ? '이 상대와의 맞대결 기록이 없어 상대 승률은 표시할 수 없습니다.'
                      : 'op.gg에서 이 포지션의 상대 전적을 받지 못했습니다. (표본이 적거나 조회에 실패했습니다)')
             + '</div>';
    }
    html += '<div style="color:var(--muted); font-size:.82rem; margin-bottom:6px;">'
        + esc(it.name) + ' · ' + curLane.toUpperCase() + ' 픽률 ' + pctInt(it.pickRate) + (it.tier ? ' · ' + it.tier + '티어' : '') + '</div>'
        + '<div id="matchupGuide" class="cv-guide"><span style="color:var(--muted)">매치업 가이드 불러오는 중...</span></div>';
  document.getElementById('matchupMetrics').innerHTML = html;

    loadGuide(it);
}

function loadGuide(it) {
    var key = curLane + '|' + it.opponentKey;

    if (guideCache[key] !== undefined) { showGuide(guideCache[key]); return; }

    fetch('/front/game/' + encodeURIComponent(myChampionId) + '/matchup?position=' + encodeURIComponent(curLane)
          + '&opponent=' + encodeURIComponent(it.opponentKey))
        .then(function (res) { if (!res.ok) throw new Error(res.status); return res.text(); })
        .then(function (text) {
            guideCache[key] = text;
            if (selectedOpp === it.opponentKey) showGuide(text);
        })
        .catch(function () {
            if (selectedOpp === it.opponentKey) {
                var b = document.getElementById('matchupGuide');
                if (b) b.textContent = '가이드를 불러오지 못했습니다.';
            }
        });
}

function sortEnemies(key) {
    sortKey = (key === 'winRate') ? 'rate' : 'games';
    renderEnemyList(false);
}

/* ================================================================
   5. 카운터 탭: 포지션 선택 / 탭 전환 / 검색
   ================================================================ */
function selectCounterLane(laneArg) {
    var lane = (laneArg || 'mid').toLowerCase();
    curLane = lane;
    selectedOpp = '';

    document.querySelectorAll('.counter-lane-btn').forEach(function (btn) {
        var on = btn.getAttribute('data-lane') === lane;
        btn.classList.toggle('on', on);
        var radio = btn.querySelector('input[type="radio"]');
        if (radio) radio.checked = on;
    });
    document.getElementById('opggCounterLink').href =
        'https://op.gg/ko/lol/champions/' + myChampionId.toLowerCase() + '/counters/' + lane;

    var statusEl = document.getElementById('counterLaneStatus');

    if (laneCache[lane]) {
        counterEnemies = laneCache[lane];
        statusEl.textContent = lane.toUpperCase() + ' 챔피언 ' + counterEnemies.length + '명';
        renderEnemyList(true);
        return;
    }

    statusEl.textContent = lane.toUpperCase() + ' 데이터 불러오는 중... (처음엔 몇 초 걸립니다)';
    fetch('/front/game/' + encodeURIComponent(myChampionId) + '/counters?position=' + encodeURIComponent(lane))
        .then(function (res) { if (!res.ok) throw new Error(res.status); return res.json(); })
        .then(function (list) {
            list.forEach(normalizeEnemy);
            laneCache[lane] = list;
            if (lane !== curLane) return;            // 응답이 오기 전에 다른 포지션을 눌렀으면 무시
            counterEnemies = list;
            statusEl.textContent = lane.toUpperCase() + ' 챔피언 ' + list.length + '명';
            renderEnemyList(true);
        })
        .catch(function () {
            if (lane !== curLane) return;
            counterEnemies = [];
            statusEl.textContent = '조회 실패';
            renderEnemyList(false);
        });
}

function switchViewTab(mode) {
    var overviewGrid = document.getElementById('mainOverviewGrid');
    var matchupView = document.getElementById('counterMatchupView');
    var btnCounter = document.getElementById('btnCounterTab');
    var btnOverview = document.getElementById('btnOverviewTab');

    if (mode === 'counter') {
        if (overviewGrid) overviewGrid.style.display = 'none';
        if (matchupView) matchupView.style.display = 'block';
        if (btnCounter) btnCounter.classList.add('on');
        if (btnOverview) btnOverview.classList.remove('on');
        selectCounterLane(curLane);
    } else {
        if (overviewGrid) overviewGrid.style.display = 'grid';
        if (matchupView) matchupView.style.display = 'none';
        if (btnOverview) btnOverview.classList.add('on');
        if (btnCounter) btnCounter.classList.remove('on');
    }
}

// 상대 챔피언 검색: 입력할 때마다 즉시 필터 (선택한 상대와 가이드는 유지)
var enemySearchEl = document.getElementById('enemySearch');
if (enemySearchEl) {
    enemySearchEl.addEventListener('input', function () {
        query = this.value;
        renderEnemyList(false);
    });
}
</script>