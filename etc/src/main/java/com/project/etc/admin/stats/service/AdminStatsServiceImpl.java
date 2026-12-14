package com.project.etc.admin.stats.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.project.etc.admin.stats.mapper.AdminStatsMapper;

@Service
public class AdminStatsServiceImpl implements AdminStatsService{

	@Autowired
	AdminStatsMapper mapper;

	@Override
	public List<Map<String, Object>> selectChart1() throws Exception {
		// TODO Auto-generated method stub
		return mapper.selectChart1();
	}

	@Override
	public List<Map<String, Object>> selectChart2() throws Exception {
		// TODO Auto-generated method stub
		return mapper.selectChart2();
	}
	
	
}
