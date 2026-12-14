package com.project.etc.front.board;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.project.etc.admin.board.service.AdminBoardService;
import com.project.etc.vo.BoardVO;

@Controller
public class boardController {
	@Autowired
	AdminBoardService boardService;
	
	@RequestMapping("/front/board/boardList")
	public String List(Model model,BoardVO boardVO)throws Exception{
		List<BoardVO> list = boardService.selectBoardList(boardVO);
		model.addAttribute("list",list);
		model.addAttribute("pageVO", boardVO.getPageVO()); 
		return "board/List.front";
	}
	
	@RequestMapping("/front/board/{boardNo}")
	public String View(Model model,BoardVO boardVO)throws Exception {
		BoardVO board = boardService.selectBoard(boardVO);
		model.addAttribute("board",board);
		
		return "board/View.front";
	}
}
