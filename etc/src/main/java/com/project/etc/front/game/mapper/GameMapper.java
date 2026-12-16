package com.project.etc.front.game.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface GameMapper {
	
    int selectChampionCount();
    
    List<Map<String, Object>> selectChampionList(@Param("keyword") String keyword);
    
    Map<String, Object> selectChampion(@Param("championId") String championId);
    
    void insertChampion(Map<String, Object> param);
    
    String selectAnalysis(@Param("championId") String championId, 
    					  @Param("lane") String lane);
    
    void upsertAnalysis(@Param("championId") String championId, 
    					@Param("lane") String lane, 
    					@Param("json") String json);
    
    List<Map<String, Object>> selectChampionKeyList();
}