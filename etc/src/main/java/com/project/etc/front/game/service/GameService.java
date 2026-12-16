package com.project.etc.front.game.service;

import java.util.List;
import java.util.Map;

public interface GameService {

    int selectChampionCount() throws Exception;

    List<Map<String, Object>> selectChampionList(String keyword) throws Exception;

    Map<String, Object> selectChampion(String championId) throws Exception;

    /** Data Dragon에서 최신 버전의 전체 챔피언을 받아 DB에 저장 */
    int syncChampions() throws Exception;

    //24시간 이내에 저장된 값이 있으면 op.gg를 호출
    Map<String, Object> getAnalysis(String championId, String lane) throws Exception;

	List getAllCounters(String championId, String position)throws Exception;
	
	List<Map<String, Object>> getLaneCounters(String championId, String lane) throws Exception;
	
	String getMatchupGuide(String championId, String lane, String opponentKey) throws Exception;
	
	Map<String, Object> getLaneRunes(String championId, String lane) throws Exception;
}