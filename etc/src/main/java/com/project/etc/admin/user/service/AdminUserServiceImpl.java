package com.project.etc.admin.user.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.project.etc.admin.user.mapper.AdminUserMapper;
import com.project.etc.vo.PageVO;
import com.project.etc.vo.UserVO;

@Service
public class AdminUserServiceImpl implements AdminUserService{
	@Autowired
	AdminUserMapper mapper;
	
	@Override
	public List<UserVO> selectUserList(UserVO userVO) throws Exception {
		if(userVO.isPaging()) userVO.setPageVO(new PageVO(userVO.getBlockSize(), userVO.getListSize(), userVO.getPage(), mapper.selectUserListCount(userVO)));
		return mapper.selectUserList(userVO);
	}

	@Override
	public UserVO selectUser(UserVO userVO) throws Exception {
		// TODO Auto-generated method stub
		return mapper.selectUser(userVO);
	}

	@Override
	public int userInsert(UserVO userVO) throws Exception {
		int result = 0;
		if(userVO.getUserNo()==0) {
			result = mapper.userInsert(userVO);
		}else {
			result = mapper.userUpdate(userVO);
		}
		return result;
	}

	@Override
	public int userDelete(UserVO userVO) throws Exception {
		// TODO Auto-generated method stub
		return mapper.userDelete(userVO);
	}

}
