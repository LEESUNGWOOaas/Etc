package com.project.etc.admin.board.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.project.etc.admin.board.service.AdminBoardService;
import com.project.etc.vo.BoardVO;

@Controller
public class AdminBoardController {
	@Autowired
	AdminBoardService boardService;
	
	@RequestMapping("/admin/board/boardList")
	public String BoardList() throws Exception {
		
		return "board/List.admin";
	}
	
	@RequestMapping("/admin/board/{boardNo}")
	public String boardView() throws Exception {
		
		return "board/View.admin";
	}
	
	@RequestMapping("/admin/board/form")
	public String boardForm(Model model,BoardVO boardVO)throws Exception {
		BoardVO board = boardService.selectBoard(boardVO);
		model.addAttribute("board",board);
		return "board/Form.admin";
	}
	
}
