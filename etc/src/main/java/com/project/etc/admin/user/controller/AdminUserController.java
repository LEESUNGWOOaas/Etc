package com.project.etc.admin.user.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.project.etc.admin.user.service.AdminUserService;
import com.project.etc.vo.UserVO;

@Controller
public class AdminUserController {
	@Autowired
	AdminUserService userService;
	
	@RequestMapping("/admin/user/userList")	
	public String userList(Model model,UserVO userVO) throws Exception {
		List<UserVO> list = userService.selectUserList(userVO);
		model.addAttribute("list",list);
		model.addAttribute("pageVO", userVO.getPageVO()); 
		return "user/List.admin";
	}
	
	@RequestMapping("/admin/user/{userNo}")
	public String userView(Model model,UserVO userVO) throws Exception {
		UserVO user = userService.selectUser(userVO);
		model.addAttribute("user",user);
		return "user/View.admin";
	}
	
	@RequestMapping("/admin/user/form")
	public String userForm(Model model,UserVO userVO) throws Exception {
		UserVO user = userService.selectUser(userVO);
		model.addAttribute("user",user);
		return "user/Form.admin";
	}
	
	@ResponseBody
	@RequestMapping("/admin/user/save")
	public Map<String, Object> userInsert(Model model,UserVO userVO) throws Exception {
		Map<String, Object> resultMap = new HashMap<String,Object>();
		int result = userService.userInsert(userVO);
		
		if(result > 0) {
			resultMap.put("result",true);
			resultMap.put("msg","저장되었습니다.");
		}else {
			resultMap.put("result",false);
			resultMap.put("msg","오류가 발생했습니다.");
		}
		return resultMap;
	}
	
	@ResponseBody
	@RequestMapping("/admin/user/delete")
	public Map<String, Object> userDelete(Model model,UserVO userVO) throws Exception {
		Map<String, Object> resultMap = new HashMap<String,Object>();
		int result = userService.userDelete(userVO);
		
		if(result > 0) {
			resultMap.put("result",true);
			resultMap.put("msg","삭제되었습니다.");
		}else {
			resultMap.put("result",false);
			resultMap.put("msg","오류가 발생했습니다.");
		}
		return resultMap;
	}
}
