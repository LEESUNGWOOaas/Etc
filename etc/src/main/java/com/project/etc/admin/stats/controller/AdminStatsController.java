package com.project.etc.admin.stats.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.project.etc.admin.stats.service.AdminStatsService;

@Controller
public class AdminStatsController {
	@Autowired
	private AdminStatsService statsService;
	
	@RequestMapping("/admin/stats/chartList")
	public String list(Model model)throws Exception{
		List<Map<String, Object>> chart1 = statsService.selectChart1();
		model.addAttribute("chart1",chart1);
		
		List<Map<String, Object>> chart2 = statsService.selectChart2();
		model.addAttribute("chart2",chart2);
		return "/stats/index.admin";
	}
}
