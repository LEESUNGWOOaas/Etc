package com.project.etc.front.game.service;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.project.etc.front.game.mapper.GameMapper;
import java.util.concurrent.ConcurrentHashMap;
@Service
public class GameServiceImpl implements GameService {

    private static final Logger log = LoggerFactory.getLogger(GameServiceImpl.class);
    private static final String DD = "https://ddragon.leagueoflegends.com";
    private static final String[] LANES = {"top", "mid", "jungle", "adc", "support"};
    private static final String[] FIELDS = {
    		"champion",
    	    "position",
    	    "data.summary.average_stats.{win_rate,pick_rate,ban_rate,kda,tier}",
    	    "data.summary.positions[].name",
    	    "data.summary.positions[].counters[].{champion_id,champion_name,play,win}", 
    	    "data.summary.positions[].counters.{champion_id,champion_name,play,win}",
    	    "data.runes.{primary_page_name,primary_rune_names[],secondary_page_name,secondary_rune_names[],pick_rate,play,win}",
    	    "data.starter_items.{ids_names[],pick_rate,play,win}",
    	    "data.core_items.{ids_names[],pick_rate,play,win}",
    	    "data.boots.{ids_names[],pick_rate,play,win}",
    	    "data.weak_counters[].{champion_id,champion_name,counter_win_rate,my_win_rate,play,win,win_rate}",
    	    "data.strong_counters",
    	    "data.runes.{primary_page_id,primary_page_name,primary_rune_ids[],primary_rune_names[],secondary_page_id,secondary_page_name,secondary_rune_ids[],secondary_rune_names[],stat_mod_ids[],pick_rate,play,win}",
    };

    @Autowired
    private GameMapper gameMapper;

    @Autowired
    private OpggMcpClient opggMcpClient;

    private final ObjectMapper om = new ObjectMapper();
    private final HttpClient client = HttpClient.newHttpClient();

    private final Map<String, String> guideCache = new ConcurrentHashMap<>();

    private String toSnake(String id) {
        return id.replaceAll("([a-z])([A-Z])", "$1_$2").toUpperCase();   // LeeSin → LEE_SIN
    }

    private String norm(String s) {
        return s == null ? "" : s.replaceAll("[\\s_'’.\\-]", "").toLowerCase();
    }

    private double pct01(Object v) {
        double d = toDouble(v);
        return d > 1 ? d / 100.0 : d;
    }
    
    
    
    
    
    private String get(String url) throws Exception {
        HttpRequest req = HttpRequest.newBuilder(URI.create(url)).build();
        return client.send(req, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8)).body();
    }

    @Override
    public int selectChampionCount() throws Exception {
        return gameMapper.selectChampionCount();
    }

    @Override
    public List<Map<String, Object>> selectChampionList(String keyword) throws Exception {
        return gameMapper.selectChampionList(keyword);
    }

    @Override
    public Map<String, Object> selectChampion(String championId) throws Exception {
        return gameMapper.selectChampion(championId);
    }

    @Override
    public int syncChampions() throws Exception {
        String ver = om.readTree(get(DD + "/api/versions.json")).get(0).asText();
        JsonNode data = om.readTree(get(DD + "/cdn/" + ver + "/data/ko_KR/champion.json")).get("data");

        int n = 0;
        for (JsonNode c : data) {
            Map<String, Object> p = new HashMap<>();
            p.put("championId", c.get("id").asText());
            p.put("championKey", c.get("key").asInt());
            p.put("name", c.get("name").asText());
            p.put("title", c.get("title").asText());
            p.put("blurb", c.get("blurb").asText());

            List<String> tags = new ArrayList<>();
            c.get("tags").forEach(t -> tags.add(t.asText()));
            p.put("tags", String.join(",", tags));

            JsonNode info = c.get("info");
            p.put("attack", info.get("attack").asInt());
            p.put("defense", info.get("defense").asInt());
            p.put("magic", info.get("magic").asInt());
            p.put("difficulty", info.get("difficulty").asInt());
            p.put("version", ver);

            gameMapper.insertChampion(p);
            n++;
        }
        return n;
    }

    @Override
    @SuppressWarnings("unchecked")
    public Map<String, Object> getAnalysis(String championId, String lane) throws Exception {
        Map<String, Object> target = null;

        if (lane != null && !lane.isBlank() && !"all".equalsIgnoreCase(lane)) {
            // 포지션을 지정한 경우: 그 포지션 데이터
            target = analysisByLane(championId, lane.toLowerCase());
        } else {
            // 포지션을 지정하지 않은 경우: 이 챔피언의 주 포지션을 찾아서 사용
            String autoCached = gameMapper.selectAnalysis(championId, "auto");
            if (autoCached != null) {
                target = om.convertValue(om.readTree(autoCached), LinkedHashMap.class);
            } else {
                Map<String, Object> first = null;
                String firstLane = null;

                // 아무 포지션이나 한 번 호출해서 이 챔피언의 실제 포지션 목록을 얻음
                for (String l : LANES) {
                    Map<String, Object> a = analysisByLane(championId, l);
                    if (a != null) {
                        first = a;
                        firstLane = l;
                        break;
                    }
                }

                if (first != null) {
                    String main = mainLane(first);   // positions 목록의 첫 번째 = 주 포지션
                    target = (main == null || main.equals(firstLane)) ? first : analysisByLane(championId, main);
                    if (target == null) target = first;
                    gameMapper.upsertAnalysis(championId, "auto", om.writeValueAsString(target));
                }
            }
        }

        // 첫 화면의 카운터 요약은 상위 3명만 표시 + 추천 룬 목록 정렬 및 대표 룬 지정
        if (target != null && target.get("data") instanceof Map) {
            Map<String, Object> dataMap = new LinkedHashMap((Map) target.get("data"));
            dataMap.put("weak_counters", limitList(dataMap.get("weak_counters"), 3));
            dataMap.put("strong_counters", limitList(dataMap.get("strong_counters"), 3));

            // runes가 Map이든 List든 상관없이 승률순 List로 만들어 runes_list에 저장
            List runeList = normalizeRunes(dataMap.get("runes"));
            if (!runeList.isEmpty()) {
                dataMap.put("runes_list", runeList);
                dataMap.put("runes", runeList.get(0));
            }

            target = new LinkedHashMap(target);
            target.put("data", dataMap);
        }

        return target;
    }

    @Override
    @SuppressWarnings("unchecked")
    public List getAllCounters(String championId, String lane) throws Exception {
        Map merged = new LinkedHashMap();

        String[] targetLanes = (lane != null && !lane.isBlank() && !"all".equalsIgnoreCase(lane))
                ? new String[]{lane.toLowerCase()}
                : LANES;

        for (String l : targetLanes) {
            Map a = analysisByLane(championId, l);
            if (a == null || !(a.get("data") instanceof Map)) continue;

            Map dataMap = (Map) a.get("data");
            collectCounters(dataMap.get("weak_counters"), l, "weak", merged);
            collectCounters(dataMap.get("strong_counters"), l, "strong", merged);

            if (dataMap.get("summary") instanceof Map) {
                Map summaryMap = (Map) dataMap.get("summary");
                if (summaryMap.get("positions") instanceof List) {
                    for (Object pObj : (List) summaryMap.get("positions")) {
                        if (pObj instanceof Map) {
                            Map pMap = (Map) pObj;
                            String pName = String.valueOf(pMap.getOrDefault("name", l)).toLowerCase();
                            collectCounters(pMap.get("counters"), pName, "lane", merged);
                        }
                    }
                }
            }
        }

        List result = new ArrayList(merged.values());
        result.sort((x, y) -> Integer.compare(
                parseIntSafe(((Map) y).get("play")),
                parseIntSafe(((Map) x).get("play"))
        ));
        return result;
    }

    @SuppressWarnings("unchecked")
    private List limitList(Object listObj, int maxSize) {
        if (!(listObj instanceof List)) return Collections.emptyList();
        List src = (List) listObj;
        if (src.size() <= maxSize) return src;
        return new ArrayList(src.subList(0, maxSize));
    }

    @SuppressWarnings("unchecked")
    private void collectCounters(Object listObj, String lane, String kind, Map targetMap) {
        if (!(listObj instanceof List)) return;
        for (Object itemObj : (List) listObj) {
            if (!(itemObj instanceof Map)) continue;
            Map raw = (Map) itemObj;
            Object nameObj = raw.get("champion_name");
            Object idObj = raw.get("champion_id");
            String name = nameObj != null ? String.valueOf(nameObj) : (idObj != null ? String.valueOf(idObj) : "");
            if (name.isBlank()) continue;

            String key = lane.toUpperCase() + "_" + name;
            Map entry = targetMap.containsKey(key) ? new LinkedHashMap((Map) targetMap.get(key)) : new LinkedHashMap(raw);
            entry.put("champion_name", name);
            if (idObj != null) entry.put("champion_id", idObj);
            entry.put("lane", lane.toUpperCase());
            entry.put("counter_type", kind);
            if (raw.get("play") != null) entry.put("play", raw.get("play"));
            if (raw.get("my_win_rate") != null) entry.put("my_win_rate", raw.get("my_win_rate"));
            if (raw.get("counter_win_rate") != null) entry.put("counter_win_rate", raw.get("counter_win_rate"));
            if (raw.get("win") != null) entry.put("win", raw.get("win"));
            targetMap.put(key, entry);
        }
    }

    private int parseIntSafe(Object val) {
        if (val == null) return 0;
        try {
            return Integer.parseInt(String.valueOf(val));
        } catch (NumberFormatException e) {
            return 0;
        }
    }
    @Override
    @SuppressWarnings("unchecked")
    public List<Map<String, Object>> getLaneCounters(String championId, String lane) throws Exception {
        lane = lane.toLowerCase();
        List<Map<String, Object>> result = new ArrayList<>();

        List<Map<String, Object>> laneList = laneMeta(lane);
        if (laneList.isEmpty()) return result;

        // 변환표: 숫자 key ↔ Data Dragon ID, 이름/ID → {ID, 한글이름}
        Map<String, String> keyToId = new HashMap<>();
        Map<String, String> idToKey = new HashMap<>();
        for (Map<String, Object> m : gameMapper.selectChampionKeyList()) {
            String k = String.valueOf(m.get("championKey")), id = String.valueOf(m.get("championId"));
            keyToId.put(k, id);
            idToKey.put(id, k);
        }
        Map<String, String[]> nameToInfo = new HashMap<>();
        for (Map<String, Object> m : gameMapper.selectChampionList(null)) {
            String[] info = {String.valueOf(m.get("championId")), String.valueOf(m.get("name"))};
            nameToInfo.put(norm(info[1]), info);
            nameToInfo.put(norm(info[0]), info);
        }

        // 1) 포지션의 전체 챔피언 목록
        for (Map<String, Object> e : laneList) {
            String raw = String.valueOf(e.get("champion"));
            String imageId = keyToId.get(raw);                        // 숫자 key로 온 경우
            if (imageId == null && nameToInfo.get(norm(raw)) != null) imageId = nameToInfo.get(norm(raw))[0];
            if (imageId != null && imageId.equals(championId)) continue;   // 자기 자신 제외

            String display = raw;
            if (imageId != null && nameToInfo.get(norm(imageId)) != null) display = nameToInfo.get(norm(imageId))[1];

            Map<String, Object> row = new LinkedHashMap<>();
            row.put("name", display);
            row.put("imageId", imageId);
            row.put("opponentKey", imageId != null ? toSnake(imageId) : raw.toUpperCase().replace(' ', '_'));
            row.put("laneWinRate", pct01(e.get("win_rate")));
            row.put("pickRate", pct01(e.get("pick_rate")));
            row.put("play", (int) toDouble(e.get("play")));
            row.put("tier", e.get("tier"));
            result.add(row);
        }
        result.sort((x, y) -> Integer.compare((Integer) y.get("play"), (Integer) x.get("play")));

        // 2) 내 챔피언의 상대 전적: 가이드 응답의 data.counters (포지션 전체 상대, 한 번 호출로 전부)
        Map<String, double[]> vs = new HashMap<>();
        for (int i = 0; i < Math.min(3, result.size()) && vs.isEmpty(); i++) {
            vs = laneVsRecords(championId, lane, (String) result.get(i).get("opponentKey"));
        }
        for (Map<String, Object> row : result) {
            String imageId = (String) row.get("imageId");
            String key = (imageId == null) ? null : idToKey.get(imageId);
            double[] v = (key == null) ? null : vs.get(key);
            if (v != null) {
                row.put("vsWinRate", v[0]);
                row.put("vsPlay", (int) v[1]);
            }
        }
        return result;
    }

    /** lol_list_lane_meta_champions: 포지션별 전체 챔피언 (DB에 24시간 캐시) */
    @SuppressWarnings("unchecked")
    private List<Map<String, Object>> laneMeta(String lane) {
        try {
            String cached = gameMapper.selectAnalysis("_LANE_META", lane);
            if (cached != null) {
                return om.readValue(cached, new TypeReference<List<Map<String, Object>>>() {});
            }

            ObjectNode args = om.createObjectNode();
            args.put("position", lane);
            args.put("lang", "ko_KR");
            args.putArray("desired_output_fields")
                .add("data.positions." + lane + "[].{champion,win_rate,pick_rate,ban_rate,play,kda,tier}");

            JsonNode res = opggMcpClient.callTool("lol_list_lane_meta_champions", args);
            JsonNode result = (res == null) ? null : res.get("result");
            if (result == null || result.path("isError").asBoolean(false)) {
                log.warn("lane meta 응답 이상: {} -> {}", lane, res);
                return new ArrayList<>();
            }
            String text = null;
            for (JsonNode c : result.get("content")) {
                String t = c.path("text").asText("");
                if (text == null && !t.startsWith("OP.GG page:")) text = t;
            }
            if (text == null) return new ArrayList<>();

            List<Map<String, Object>> list = new ArrayList<>();
            Object parsed = OpggTextParser.parse(text);
            if (parsed instanceof Map) {
                Object d = ((Map<String, Object>) parsed).get("data");
                Object p = (d instanceof Map) ? ((Map<String, Object>) d).get("positions") : null;
                Object l = (p instanceof Map) ? ((Map<String, Object>) p).get(lane) : null;
                if (l instanceof List) {
                    for (Object o : (List<?>) l) if (o instanceof Map) list.add((Map<String, Object>) o);
                }
            }
            if (list.isEmpty()) {
                log.warn("lane meta 목록 없음: {} -> {}", lane, text);
                return list;
            }
            gameMapper.upsertAnalysis("_LANE_META", lane, om.writeValueAsString(list));
            return list;
        } catch (Exception e) {
            log.warn("lane meta 조회 실패: {}", lane, e);
            return new ArrayList<>();
        }
    }
    
    /** lol_get_lane_matchup_guide 응답의 data.counters → {상대 챔피언 숫자 key: {내 승률, 판수}} (DB에 24시간 캐시) */
    @SuppressWarnings("unchecked")
    private Map<String, double[]> laneVsRecords(String championId, String lane, String anyOpponentKey) {
        Map<String, double[]> out = new HashMap<>();
        try {
            String cacheLane = "vs_" + lane;
            List<Map<String, Object>> list = null;

            String cached = gameMapper.selectAnalysis(championId, cacheLane);
            if (cached != null) {
                list = om.readValue(cached, new TypeReference<List<Map<String, Object>>>() {});
            } else {
                String text = getMatchupGuide(championId, lane, anyOpponentKey);
                if (text != null && !text.isEmpty()) {
                    JsonNode counters = om.readTree(text).path("data").path("counters");
                    if (counters.isArray() && counters.size() > 0) {
                        list = om.convertValue(counters, new TypeReference<List<Map<String, Object>>>() {});
                        gameMapper.upsertAnalysis(championId, cacheLane, om.writeValueAsString(list));
                    }
                }
            }
            if (list != null) {
                for (Map<String, Object> c : list) {
                    double play = toDouble(c.get("play"));
                    if (play > 0) out.put(String.valueOf(c.get("champion_id")), new double[]{toDouble(c.get("win")) / play, play});
                }
            }
        } catch (Exception e) {
            log.warn("상대 전적 조회 실패: {} / {}", championId, lane, e);
        }
        return out;
    }

    /** lol_get_lane_matchup_guide: 상대 한 명과의 매치업 가이드 (응답 텍스트를 그대로 전달) */
    @Override
    public String getMatchupGuide(String championId, String lane, String opponentKey) throws Exception {
        String key = championId + "|" + lane + "|" + opponentKey;
        String cached = guideCache.get(key);
        if (cached != null) return cached;

        ObjectNode args = om.createObjectNode();
        args.put("position", lane.toLowerCase());
        args.put("my_champion", toSnake(championId));
        args.put("opponent_champion", opponentKey);
        args.put("lang", "ko_KR");

        JsonNode res = opggMcpClient.callTool("lol_get_lane_matchup_guide", args);
        JsonNode result = (res == null) ? null : res.get("result");
        if (result == null || result.path("isError").asBoolean(false)) {
            log.warn("매치업 가이드 응답 이상: {} -> {}", key, res);
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (JsonNode c : result.get("content")) {
            String t = c.path("text").asText("");
            if (!t.isEmpty() && !t.startsWith("OP.GG page:")) sb.append(t).append("\n\n");
        }
        String text = sb.toString().trim();
        if (!text.isEmpty()) guideCache.put(key, text);   // 서버 재시작 전까지 메모리 캐시
        return text;
    }

    private double toDouble(Object v) {
        if (v instanceof Number) return ((Number) v).doubleValue();
        try { return Double.parseDouble(String.valueOf(v)); } catch (Exception e) { return 0; }
    }
    
    
    private Map<String, Object> analysisByLane(String championId, String lane) {
        try {
            String cached = gameMapper.selectAnalysis(championId, lane);
            if (cached != null) {
                return om.readValue(cached, new TypeReference<Map<String, Object>>() {});
            }
            Map<String, Object> a = fetchAnalysis(championId, lane);
            if (a != null) {
                gameMapper.upsertAnalysis(championId, lane, om.writeValueAsString(a));
            }
            return a;
        } catch (Exception e) {
            log.warn("op.gg 분석 조회 실패: {} / {}", championId, lane, e);
            return null;   // 실패해도 상세 페이지의 기본 정보는 그대로 표시
        }
    }

    @SuppressWarnings("unchecked")
    private Map<String, Object> fetchAnalysis(String championId, String lane) throws Exception {
        ObjectNode args = om.createObjectNode();
        args.put("game_mode", "ranked");
        args.put("champion", championId.replaceAll("([a-z])([A-Z])", "$1_$2").toUpperCase()); // LeeSin → LEE_SIN
        args.put("position", lane);
        args.put("lang", "ko_KR");
        ArrayNode f = args.putArray("desired_output_fields");
        for (String s : FIELDS) f.add(s);

        JsonNode res = opggMcpClient.callTool("lol_get_champion_analysis", args);
        JsonNode result = (res == null) ? null : res.get("result");
        if (result == null || result.path("isError").asBoolean(false)) {
            log.warn("MCP 응답 이상: {} / {} -> {}", championId, lane, res);
            return null;
        }

        String text = null, link = null;
        for (JsonNode c : result.get("content")) {
            String t = c.path("text").asText("");
            if (t.startsWith("OP.GG page:")) link = t.substring("OP.GG page:".length()).trim();
            else if (text == null) text = t;
        }
        if (text == null) return null;

        Object parsed = OpggTextParser.parse(text);
        if (!(parsed instanceof Map)) {
            log.warn("파싱 결과 이상: {} / {} -> {}", championId, lane, text);
            return null;
        }
        Map<String, Object> m = (Map<String, Object>) parsed;
        if (m.get("data") == null) {
            log.warn("data 없음: {} / {} -> {}", championId, lane, text);
            return null;
        }
        if (link != null) m.put("opggUrl", link);
        return m;
    }
    //카운터 데이터
    @SuppressWarnings("unchecked")
    private boolean hasCounterData(Map<String, Object> analysis) {
        if (analysis == null || !(analysis.get("data") instanceof Map)) return false;
        Map<String, Object> data = (Map<String, Object>) analysis.get("data");
        List<?> weak = data.get("weak_counters") instanceof List ? (List<?>) data.get("weak_counters") : Collections.emptyList();
        List<?> strong = data.get("strong_counters") instanceof List ? (List<?>) data.get("strong_counters") : Collections.emptyList();
        return !weak.isEmpty() || !strong.isEmpty();
    }
    
    @SuppressWarnings("unchecked")
    private String mainLane(Map<String, Object> a) {
        Object data = a.get("data");
        if (!(data instanceof Map)) return null;
        Object sum = ((Map<String, Object>) data).get("summary");
        if (!(sum instanceof Map)) return null;
        Object pos = ((Map<String, Object>) sum).get("positions");
        if (!(pos instanceof List) || ((List<?>) pos).isEmpty()) return null;
        Object p0 = ((List<?>) pos).get(0);
        if (!(p0 instanceof Map)) return null;
        Object name = ((Map<String, Object>) p0).get("name");
        return name == null ? null : String.valueOf(name).toLowerCase();
    }
    
    @SuppressWarnings("unchecked")
    private List normalizeRunes(Object runesObj) {
        List list = new ArrayList();
        if (runesObj instanceof List) {
            for (Object item : (List) runesObj) {
                if (item instanceof Map) {
                    list.add(item);
                }
            }
        } else if (runesObj instanceof Map) {
            list.add(runesObj);
        }
        list.sort((a, b) -> Double.compare(runeScore(b), runeScore(a)));
        return list;
    }
    
    
    @SuppressWarnings("unchecked")
    private double runeScore(Object runeObj) {
        if (!(runeObj instanceof Map)) return -1.0;
        Map m = (Map) runeObj;
        double play = toDouble(m.get("play"));
        double win = toDouble(m.get("win"));
        if (play > 0 && win >= 0) {
            return win / play;
        }
        return toDouble(m.get("pick_rate"));
    }

    @Override
    @SuppressWarnings("unchecked")
    public Map<String, Object> getLaneRunes(String championId, String lane) throws Exception {
        Map<String, Object> a = analysisByLane(championId, lane.toLowerCase());
        if (a == null || !(a.get("data") instanceof Map)) return new LinkedHashMap<>();
        List runes = normalizeRunes(((Map<String, Object>) a.get("data")).get("runes"));
        return runes.isEmpty() ? new LinkedHashMap<>() : (Map<String, Object>) runes.get(0);
    }
    
}