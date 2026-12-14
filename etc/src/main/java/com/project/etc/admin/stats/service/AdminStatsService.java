package com.project.etc.admin.stats.service;

import java.util.List;
import java.util.Map;

public interface AdminStatsService {

	List<Map<String, Object>> selectChart1()throws Exception;
	
	List<Map<String, Object>> selectChart2()throws Exception;

}
