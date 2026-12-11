package com.project.etc.admin.user.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.project.etc.vo.UserVO;

@Mapper
public interface AdminUserMapper {

	List<UserVO> selectUserList(UserVO userVO)throws Exception;

	UserVO selectUser(UserVO userVO)throws Exception;

	int userInsert(UserVO userVO)throws Exception;

	int userDelete(UserVO userVO)throws Exception;

	int userUpdate(UserVO userVO)throws Exception;

	int selectUserListCount(UserVO userVO)throws Exception;

}
