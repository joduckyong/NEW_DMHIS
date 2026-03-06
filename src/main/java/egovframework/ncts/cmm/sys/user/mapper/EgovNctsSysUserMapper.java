package egovframework.ncts.cmm.sys.user.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.cmm.sys.user.vo.UserVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsSysUserMapper {
	void insertUser(UserVO vo) throws Exception;

	int updateUser(UserVO vo) throws Exception;

	void deleteUser(UserVO vo) throws Exception;
	
	void insertUserRole(UserVO vo) throws Exception;
	
	int updateUserRole(UserVO vo) throws Exception;

	HashMap<String, Object> selectUserDetail(UserVO vo) throws Exception;

	List<HashMap<String, Object>> selectUserList(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectUserList2(UserVO vo) throws Exception;
	List<HashMap<String, Object>> selectUserList3(PageInfoVO searchVO) throws Exception;
	

	int selectUserListTotCnt(PageInfoVO searchVO) throws Exception;
	

	void deleteUserAuthMapping(UserVO vo) throws Exception;
	
	void userInitPwd(UserVO param) throws Exception;
	// 사용자 맥주소 관련
	List<HashMap<String, Object>> selectUserMacAddr(UserVO vo) throws Exception;	// 사용자의 MAC주소 조회
	
	void insertUserMacAddr(UserVO vo) throws Exception;	// 사용자의 MAC주소 등록
	
	int updateUserMacAddr(UserVO vo) throws Exception; //사용자의  MAC주소 수정
	
	int deleteMacAddr(UserVO vo) throws Exception; // 사용자의 MAC주소 단건 삭제
	
	int deleteUserMacAddr(UserVO vo) throws Exception; //사용자의  MAC주소 전체 삭제
	
	void updateUsealbeMacAddr(UserVO vo) throws Exception;	// 사용자의 MAC주소 조회

	void updateMacPort(UserVO param) throws Exception;
	
}
