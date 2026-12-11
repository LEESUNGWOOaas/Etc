package com.project.etc.admin.board.mapper;

import org.apache.ibatis.annotations.Mapper;

import com.project.etc.vo.BoardVO;

@Mapper
public interface AdminBoardMapper {

	 BoardVO selectBoard(BoardVO boardVO)throws Exception;

}
