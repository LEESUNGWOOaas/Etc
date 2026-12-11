package com.project.etc.admin.user.service;

import java.util.List;

import com.project.etc.vo.UserVO;

public interface AdminUserService {

	List<UserVO> selectUserList(UserVO userVO)throws Exception;

	UserVO selectUser(UserVO userVO)throws Exception;

	int userInsert(UserVO userVO)throws Exception;

	int userDelete(UserVO userVO)throws Exception;

}
