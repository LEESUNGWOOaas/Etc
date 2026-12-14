package com.project.etc.front.main;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.project.etc.admin.board.service.AdminBoardService;
import com.project.etc.vo.BoardVO;

@Controller
public class MainController {
	@Autowired
	AdminBoardService boardService;
	@RequestMapping({"/","/front"})
	public String index() {
		
		return "redirect:/front/main";
	}
	
	@RequestMapping("/front/main")
	public String main(BoardVO boardVO,Model model)throws Exception{
		boardVO.setListSize(3);
		List<BoardVO> list = boardService.selectBoardList(boardVO);
		model.addAttribute("list","list");
		model.addAttribute("pageVO",boardVO.getPageVO());
		
		return "front/main";
	}
}
