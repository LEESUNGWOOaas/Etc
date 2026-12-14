package com.project.etc.vo;

import java.sql.Timestamp;
import java.util.List;

import org.apache.ibatis.type.Alias;

import lombok.Data;

@Alias("boardVO")

@Data
public class BoardVO extends CommonVO{
	private String process = "board";
	
	private int BoardNo;
	private String boardName;
	private String title;
	private String content;
	private String writer;
	private Timestamp createDate; 
	private Timestamp updateDate;
	private String year;
	private int readCount;
	private String deleteYn;
	
	private String thumbnail;
	
	List<FileVO> fileList;
	
}
