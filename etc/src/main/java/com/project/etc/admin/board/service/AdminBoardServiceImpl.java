package com.project.etc.admin.board.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.project.etc.admin.board.mapper.AdminBoardMapper;
import com.project.etc.vo.BoardVO;

@Service
public class AdminBoardServiceImpl implements AdminBoardService{
	@Autowired
	AdminBoardMapper mapper;
	
	@Override
	public BoardVO selectBoard(BoardVO boardVO) throws Exception {
		
		return mapper.selectBoard(boardVO);
	}

}
