package com.project.etc.admin.board.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.project.etc.vo.BoardVO;

@Mapper
public interface AdminBoardMapper {

	List<BoardVO> selectBoardList(BoardVO boardVO)throws Exception;

	BoardVO selectBoard(BoardVO boardVO)throws Exception;

	int insertBoard(BoardVO boardVO)throws Exception;

	int updateBoard(BoardVO boardVO)throws Exception;

	int deleteBoard(BoardVO boardVO)throws Exception;

	int selectBoardListCount(BoardVO boardVO)throws Exception;

}
