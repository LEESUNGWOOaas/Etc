package com.project.etc.admin.user.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import com.project.etc.admin.user.service.AdminUserService;

@Controller
public class AdminUserController {
	@Autowired
	AdminUserService userService;
	
	@RequestMapping("/admin/user/userList")	
	public String list() throws Exception {
		
		return "user/List.admin";
	}
	
	public String View() throws Exception {
		
		return "user/View.admin";
	}
	
	public String Form() throws Exception {
		
		return "user/Form.admin";
	}
	
}
