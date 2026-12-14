package com.project.etc.vo;

import java.sql.Timestamp;

import org.apache.ibatis.type.Alias;

import lombok.Data;

@Alias("fileVO")
@Data
public class FileVO {

	private int fileNo;
	private String process;
	private int ref;
	private String kind;
	private String fileName;
	private String savePath;
	private String saveName;
	private String fileExt;
	private long fileSize;
	
	private String insertUser;
	private Timestamp insertDate;
	private int exceptNo;
	
}
