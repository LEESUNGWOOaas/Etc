package com.project.etc.Util.file.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.project.etc.vo.FileVO;

@Mapper
public interface FileMapper {
	
	int insert(FileVO fileVO) throws Exception;
	
	int delete(FileVO fileVO) throws Exception;
	
	List<FileVO> selectFileList(FileVO fileVO) throws Exception;
	
	FileVO getFile(FileVO fileVO) throws Exception;
}
