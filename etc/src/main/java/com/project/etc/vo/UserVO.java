package com.project.etc.vo;

import java.sql.Timestamp;

import org.apache.ibatis.type.Alias;

import lombok.Data;

@Alias("userVO")
@Data
public class UserVO extends CommonVO{
	private String process = "user";
	
	private int userNo;
	private String userId;
	private String password;
	private String userName;
	private String phone;
	private String address;
	private String team;
	private String email;
	private Timestamp createDate;
	private Timestamp updateDate;
	private String deleteYn;
	
	
	private String salt;
}
