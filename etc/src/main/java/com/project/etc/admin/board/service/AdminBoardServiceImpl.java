package com.project.etc.admin.board.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.project.etc.admin.board.mapper.AdminBoardMapper;
import com.project.etc.vo.BoardVO;
import com.project.etc.vo.PageVO;

@Service
public class AdminBoardServiceImpl implements AdminBoardService{
	@Autowired
	AdminBoardMapper mapper;
	
	@Override
	public List<BoardVO> selectBoardList(BoardVO boardVO) throws Exception {
		if(boardVO.isPaging()) boardVO.setPageVO(new PageVO(boardVO.getBlockSize(), boardVO.getListSize(), boardVO.getPage(), mapper.selectBoardListCount(boardVO)));
		return mapper.selectBoardList(boardVO);
	}

	@Override
	public BoardVO selectBoard(BoardVO boardVO) throws Exception {
		// TODO Auto-generated method stub
		return mapper.selectBoard(boardVO);
	}

	@Override
	public int insertBoard(BoardVO boardVO) throws Exception {
		int result = 0;
		
		if(boardVO.getBoardNo() == 0) {
			result = mapper.insertBoard(boardVO);
		}else {
			result = mapper.updateBoard(boardVO);
		}
		
		return result;
	}

	@Override
	public int deleteBoard(BoardVO boardVO) throws Exception {
		// TODO Auto-generated method stub
		return mapper.deleteBoard(boardVO);
	}

}
