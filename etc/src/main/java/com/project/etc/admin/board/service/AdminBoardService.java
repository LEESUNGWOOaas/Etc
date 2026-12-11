package com.project.etc.admin.board.service;

import com.project.etc.vo.BoardVO;

public interface AdminBoardService {

	BoardVO selectBoardList(BoardVO boardVO)throws Exception;

	BoardVO selectBoard(BoardVO boardVO)throws Exception;

	int insertBoard(BoardVO boardVO)throws Exception;

	int deleteBoard(BoardVO boardVO)throws Exception;

}
