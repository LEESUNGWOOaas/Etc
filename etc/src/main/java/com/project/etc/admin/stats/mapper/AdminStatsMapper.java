package com.project.etc.admin.stats.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AdminStatsMapper {

	List<Map<String, Object>> selectChart1()throws Exception;
	
	List<Map<String, Object>> selectChart2()throws Exception;
	
}
