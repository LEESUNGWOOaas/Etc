package com.project.etc.front.game.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.project.etc.front.game.service.GameService;
import com.project.etc.front.game.service.OpggMcpClient;
import com.project.etc.vo.BoardVO;

@Controller
public class GameController {
	@Autowired
	private GameService gameService;
	//op.gg데이터 가져오는 코드
	@Autowired
	private OpggMcpClient opggMcpClient;
	
	@RequestMapping("/front/game/gameList")
	public String List(Model model, BoardVO boardVO,
	                   @RequestParam(required = false) String keyword) throws Exception {
	    if (gameService.selectChampionCount() == 0) {
	        gameService.syncChampions();          // 최초 1회: 전체 챔피언 저장 (몇 초 걸릴 수 있음)
	    }
	    model.addAttribute("list", gameService.selectChampionList(keyword));
	    model.addAttribute("keyword", keyword);
	    model.addAttribute("pageVO", boardVO.getPageVO());
	    return "front/game/List";               
	}

	@RequestMapping("/front/game/{championId}")
    public String View(Model model, @PathVariable String championId,
                       @RequestParam(required = false) String position) throws Exception {
        Map<String, Object> champion = gameService.selectChampion(championId);
        if (champion == null) {
            return "redirect:/front/game/gameList";
        }
        model.addAttribute("champion", champion);
        model.addAttribute("analysis", gameService.getAnalysis(championId, position));
        return "front/game/View";
    }
	
	/** 카운터 탭: 선택한 포지션의 모든 상대 챔피언 */
    @ResponseBody
    @RequestMapping(value = "/front/game/{championId}/counters", produces = "application/json;charset=UTF-8")
    public List<Map<String, Object>> counters(@PathVariable String championId,
                                              @RequestParam String position) throws Exception {
        return gameService.getLaneCounters(championId, position);
    }
    
	
	@ResponseBody
	@RequestMapping(value = "/front/game/{championId}/allCounters", produces = "application/json;charset=UTF-8")
	public List allCounters(@PathVariable String championId,
							 @RequestParam(required = false, 
							 defaultValue = "all") String position) throws Exception {
	    return gameService.getAllCounters(championId, position);
	}
	
	 /** 확인용(임시): MCP 도구 하나의 설명과 입력 규격 출력 */
	@ResponseBody
	@RequestMapping(value = "/front/game/mcpTools", produces = "application/json;charset=UTF-8")
	public String mcpTools() throws Exception {
	    return opggMcpClient.request("tools/list", null).toString();
	}
	
	
	@ResponseBody
	@RequestMapping(value = "/front/game/{championId}/counterData", produces = "application/json;charset=UTF-8")
	public Map<String, Object> counterData(@PathVariable String championId,
	                                       @RequestParam(required = false) String position) throws Exception {
	    return gameService.getAnalysis(championId, position);
	}
	
	@ResponseBody
	@RequestMapping(value = "/front/game/mcpTest", produces = "application/json;charset=UTF-8")
	public String mcpTest() throws Exception {
	    JsonNode res = opggMcpClient.request("tools/list", null);
	    for (JsonNode t : res.get("result").get("tools")) {
	        if ("lol_get_champion_analysis".equals(t.get("name").asText())) {
	            return t.toString();     // 이 도구의 설명과 inputSchema만 출력
	        }
	    }
	    return res.toString();
	}
	
	@ResponseBody
	@RequestMapping(value = "/front/game/mcpTest2", produces = "application/json;charset=UTF-8")
	public String mcpTest2() throws Exception {
	    ObjectMapper om = new ObjectMapper();
	    ObjectNode args = om.createObjectNode();
	    args.put("game_mode", "ranked");
	    args.put("champion", "GRAGAS");
	    args.put("position", "top");
	    args.put("lang", "ko_KR");

	    ArrayNode f = args.putArray("desired_output_fields");
	    f.add("champion");
	    f.add("position");
	    f.add("data.summary.average_stats.{win_rate,pick_rate,ban_rate,kda,tier,rank}");
	    f.add("data.summary.positions[].name");
	    f.add("data.runes.{primary_page_name,primary_rune_names[],secondary_page_name,secondary_rune_names[],stat_mod_names[],pick_rate,win}");
	    f.add("data.starter_items.{ids_names[],pick_rate,win}");
	    f.add("data.core_items.{ids_names[],pick_rate,win}");
	    f.add("data.boots.{ids_names[],pick_rate,win}");
	    f.add("data.summoner_spells.{ids_names[],pick_rate,win}");
	    f.add("data.skills.{order[],pick_rate,win}");
	    f.add("data.weak_counters[].{champion_name,counter_win_rate,my_win_rate,play}");
	    f.add("data.strong_counters");
	    f.add("data.trends.win.{created_at,rank,rate,version}");

	    return opggMcpClient.callTool("lol_get_champion_analysis", args).toString();
	}
	
	
	 @ResponseBody
	    @RequestMapping(value = "/front/game/{championId}/matchup", produces = "text/plain;charset=UTF-8")
	    public String matchup(@PathVariable String championId,
	                          @RequestParam String position,
	                          @RequestParam String opponent) throws Exception {
	        return gameService.getMatchupGuide(championId, position, opponent);
	    }
	 
	 @ResponseBody
	    @RequestMapping(value = "/front/game/{championId}/runes", produces = "application/json;charset=UTF-8")
	    public Map<String, Object> runes(@PathVariable String championId,
	                                     @RequestParam String position) throws Exception {
	        return gameService.getLaneRunes(championId, position);
	    }
}
