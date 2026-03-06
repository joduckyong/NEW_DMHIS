package egovframework.ncts.cmm.sys.center.service.impl;

import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.penta.scpdb.ScpDbAgent;
import com.penta.scpdb.ScpDbAgentException;

import egovframework.com.SessionUtil;
import egovframework.com.Sha256Crypto;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.cmm.sys.center.mapper.EgovNctsSysCenterMapper;
import egovframework.ncts.cmm.sys.center.service.EgovNctsSysCenterService;
import egovframework.ncts.cmm.sys.center.vo.DeptVO;
import egovframework.ncts.cmm.sys.user.mapper.EgovNctsSysUserMapper;
import egovframework.ncts.cmm.sys.user.vo.UserVO;

@Service
public class EgovNctsSysCenterServiceImpl implements EgovNctsSysCenterService {
	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsSysCenterServiceImpl.class);
	 
	@Autowired
	private EgovNctsSysCenterMapper sysCenterMapper;
	
	@Autowired
	private EgovNctsSysUserMapper sysUserMapper;	
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	String strEnc = "";
    String strEnc2 = "";
    String iniFilePath = "/penta/scpdb_agent.ini";
	
	@Override
	public void centerProcess(DeptVO param) throws Exception {

		ProcType procType = ProcType.findByProcType(param.getProcType());
		
		if (ProcType.INSERT.equals(procType)) {
			sysCenterMapper.insertCenter(param);
			System.out.println(param.getDeptCd());
			sysCenterMapper.updateCenterMapping(param);
		}else if (ProcType.UPDATE.equals(procType)) {
			sysCenterMapper.updateCenter(param);
			sysCenterMapper.updateCenterMapping(param);
		}else{
			throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
		}
	}

 
	@Override
	public HashMap<String, Object> selectCenterDetail(DeptVO vo) throws Exception {
		HashMap<String, Object> resultVO = sysCenterMapper.selectCenterDetail(vo);
		return resultVO;
	}

	@Override
	public List<HashMap<String, Object>> selectCenterList(PageInfoVO searchVO) throws Exception {
		int cnt = sysCenterMapper.selectCenterListTotCnt(searchVO);
		searchVO.setTotalRecordCount(cnt);
		return sysCenterMapper.selectCenterList(searchVO);
	}
	
	public List<HashMap<String, Object>> selectDeptList(PageInfoVO searchVO) throws Exception {
		int cnt = sysCenterMapper.selectDeptListTotCnt(searchVO);
		searchVO.setTotalRecordCount(cnt);
		return sysCenterMapper.selectDeptList(searchVO);
	}


	

	@Override
	public void userProcess(UserVO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		
		if (ProcType.INSERT.equals(procType)) {
			param.setUserPwd(Sha256Crypto.encryption(Sha256Crypto.INIT_PWD));
ScpDbAgent agt = new ScpDbAgent();
			
			try {
				strEnc = agt.ScpEncB64(iniFilePath, "KEY1",param.getUserEmail());
				 strEnc2 = agt.ScpEncB64(iniFilePath, "KEY1",param.getUserHp());
				 param.setUserEmail(strEnc);
				 param.setUserHp(strEnc2);
				
			 }
		    catch (ScpDbAgentException e1) {
		      System.out.println(e1.toString());
		      e1.printStackTrace();
		    }
		    catch (Exception e) {
		      e.printStackTrace();      
		    }
			sysCenterMapper.insertUser(param);
			sysCenterMapper.insertUserRole(param);
			sysCenterMapper.insertAuthUserMapping(param);
			List<UserVO> userMadAddrList = param.getUserList(); 
			if(null != userMadAddrList){
				for(UserVO vo : userMadAddrList){
					vo.setUserId(param.getUserId());
					vo.setFrstRegisterId(param.getFrstRegisterId());
					sysUserMapper.insertUserMacAddr(vo);
				}
			}			
		}else if (ProcType.UPDATE.equals(procType)) {
			ScpDbAgent agt = new ScpDbAgent();
			 strEnc = agt.ScpEncB64(iniFilePath, "KEY1",param.getUserEmail());
			 strEnc2 = agt.ScpEncB64(iniFilePath, "KEY1",param.getUserHp());
			 
			 param.setUserEmail(strEnc);
			 param.setUserHp(strEnc2);
			sysCenterMapper.updateUser(param);
			//sysCenterMapper.updateUserRole(param);
			sysCenterMapper.updateAuthUserMapping(param);
			
			List<UserVO> userMadAddrList = param.getUserList();	// 맥주소list
			if(null != userMadAddrList){
				for(UserVO vo : userMadAddrList){
					vo.setUserId(param.getUserId());
					vo.setFrstRegisterId(param.getFrstRegisterId());
					if(null != vo.getMacSeq() && !"".equals(vo.getMacSeq())) sysUserMapper.updateUserMacAddr(vo);
					else sysUserMapper.insertUserMacAddr(vo); 
				}
			}			
		}else if (ProcType.DELETE.equals(procType)) {
			sysCenterMapper.deleteUser(param);
			//맵핑된 권한 삭제
			sysCenterMapper.deleteUserAuthMapping(param);
			// 사용자의 맥주소 삭제 처리
			sysUserMapper.deleteUserMacAddr(param);			
		}else{
			throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
		}
	}

	@Override
	public HashMap<String, Object> selectUserDetail(UserVO vo) throws Exception {
		ScpDbAgent agt = new ScpDbAgent();
		HashMap<String, Object> resultVO = sysCenterMapper.selectUserDetail(vo);
		resultVO.put("USER_EMAIL", agt.ScpDecB64(iniFilePath, "KEY1",resultVO.get("USER_EMAIL").toString(),"UTF-8"));
		resultVO.put("USER_HP",agt.ScpDecB64(iniFilePath, "KEY1",resultVO.get("USER_HP").toString(),"UTF-8"));
		return resultVO;
	}

	@Override
	public List<HashMap<String, Object>> selectUserList(PageInfoVO searchVO) throws Exception {
		ScpDbAgent agt = new ScpDbAgent();
		int cnt = sysCenterMapper.selectUserListTotCnt(searchVO);
		searchVO.setTotalRecordCount(cnt);
		List<HashMap<String, Object>> rs = sysCenterMapper.selectUserList(searchVO);
		for(HashMap<String, Object> tmp : rs){
			if(Sha256Crypto.authenticate(Sha256Crypto.INIT_PWD, (String) tmp.get("USER_PWD"))) tmp.put("INIT_PW_STAT", "Y");
			else tmp.put("INIT_PW_STAT", "N");
			try {
				tmp.put("USER_EMAIL", agt.ScpDecB64(iniFilePath, "KEY1",tmp.get("USER_EMAIL").toString(),"UTF-8"));
				tmp.put("USER_HP", agt.ScpDecB64(iniFilePath, "KEY1",tmp.get("USER_HP").toString(),"UTF-8"));
			 }
		    catch (ScpDbAgentException e1) {
		      System.out.println(e1.toString());
		      e1.printStackTrace();
		    }
		    catch (Exception e) {
		      e.printStackTrace();      
		    }
		}
		
		return rs;
	}

	@Override
	public void userInitPwd(UserVO param) throws Exception {
		param.setUserPwd(Sha256Crypto.encryption(Sha256Crypto.INIT_PWD));
		sysCenterMapper.userInitPwd(param);
	}


	@Override
	public List<HashMap<String, Object>> selectAuthList() throws Exception {
		return sysCenterMapper.selectAuthList();
	}


	@Override
	public HashMap<String, Object> selectUserIdDupChk(UserVO param) throws Exception {
		HashMap<String, Object> rs = sysCenterMapper.selectUserIdDupChk(param);
		return rs;
	}


	@Override
	public List<HashMap<String, Object>> selectTeamList(PageInfoVO searchVO) throws Exception {
		int cnt = sysCenterMapper.selectTeamListTotCnt(searchVO);
		searchVO.setTotalRecordCount(cnt);
		return sysCenterMapper.selectTeamList(searchVO);
	}


}
