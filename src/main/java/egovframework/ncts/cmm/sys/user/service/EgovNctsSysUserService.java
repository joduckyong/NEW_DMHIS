package egovframework.ncts.cmm.sys.user.service;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.cmm.sys.user.vo.UserVO;

public interface EgovNctsSysUserService {
	void userProcess(UserVO param) throws Exception;

	HashMap<String, Object> selectUserDetail(UserVO vo) throws Exception;

	List<HashMap<String, Object>> selectUserList(PageInfoVO searchVO) throws Exception;
	
	void userInitPwd(UserVO param) throws Exception;
	
	//사용자의 맥주소 조회
	List<HashMap<String, Object>> selectUserMacAddr(UserVO vo) throws Exception;
	
	//사용자의 맥주소 삭제 처리
	void deleteMacAddr(UserVO param) throws Exception;

	void updateUsealbeMacAddr(UserVO param) throws Exception;

	void updateMacPort(UserVO param) throws Exception;
}
