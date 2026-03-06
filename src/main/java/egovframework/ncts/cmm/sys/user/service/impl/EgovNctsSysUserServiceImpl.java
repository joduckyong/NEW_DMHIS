package egovframework.ncts.cmm.sys.user.service.impl;

import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.penta.scpdb.ScpDbAgent;
import com.penta.scpdb.ScpDbAgentException;

import egovframework.com.Sha256Crypto;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.cmm.sys.user.mapper.EgovNctsSysUserMapper;
import egovframework.ncts.cmm.sys.user.service.EgovNctsSysUserService;
import egovframework.ncts.cmm.sys.user.vo.UserVO;

@Service
public class EgovNctsSysUserServiceImpl implements EgovNctsSysUserService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsSysUserServiceImpl.class);
	
	@Autowired
	private EgovNctsSysUserMapper sysUserMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	String strEnc = "";
    String strEnc2 = "";
    String iniFilePath = "/penta/scpdb_agent.ini";
    //String iniFilePath = "C:\\scp\\scpdb_agent.ini";
	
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
			
			
			
			sysUserMapper.insertUser(param);
			sysUserMapper.insertUserRole(param);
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
			
			sysUserMapper.updateUser(param);	
			
			List<UserVO> userMadAddrList = param.getUserList();	
			if(null != userMadAddrList){
				for(UserVO vo : userMadAddrList){
					vo.setUserId(param.getUserId());
					vo.setFrstRegisterId(param.getFrstRegisterId());
					if(null != vo.getMacSeq() && !"".equals(vo.getMacSeq())) sysUserMapper.updateUserMacAddr(vo);
					else sysUserMapper.insertUserMacAddr(vo); 
				}
			}
		}else if (ProcType.DELETE.equals(procType)) {
			sysUserMapper.deleteUser(param);
			sysUserMapper.deleteUserAuthMapping(param);
			sysUserMapper.deleteUserMacAddr(param);
		}else{
			throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
		}
	}

	@Override
	public HashMap<String, Object> selectUserDetail(UserVO vo) throws Exception {
		ScpDbAgent agt = new ScpDbAgent();
		HashMap<String, Object> resultVO = sysUserMapper.selectUserDetail(vo);
		resultVO.put("USER_EMAIL", agt.ScpDecB64(iniFilePath, "KEY1",resultVO.get("USER_EMAIL").toString(),"UTF-8"));
		resultVO.put("USER_HP",agt.ScpDecB64(iniFilePath, "KEY1",resultVO.get("USER_HP").toString(),"UTF-8"));
		return resultVO;
	}

	@Override
	public List<HashMap<String, Object>> selectUserList(PageInfoVO searchVO) throws Exception {
		ScpDbAgent agt = new ScpDbAgent();
		int cnt = sysUserMapper.selectUserListTotCnt(searchVO);
		searchVO.setTotalRecordCount(cnt);
		List<HashMap<String, Object>> rs = sysUserMapper.selectUserList(searchVO);
		List<HashMap<String, Object>> total = sysUserMapper.selectUserList3(searchVO);
		for(HashMap<String, Object> tmp : total){
			String userId = tmp.get("USER_ID").toString();
			UserVO vo = new UserVO();
			vo.setUserId(userId);
			List<HashMap<String, Object>> userList =sysUserMapper.selectUserList2(vo);	
			for(HashMap<String, Object> tmp2 : userList){
				vo.setUserId(userId);
				vo.setUserHp(agt.ScpEncB64(iniFilePath, "KEY1",tmp2.get("USER_HP").toString()));
				vo.setUserEmail(agt.ScpEncB64(iniFilePath, "KEY1",tmp2.get("USER_EMAIL").toString()));
				//sysUserMapper.updateUser(vo);
			}			
		}
		
		for(HashMap<String, Object> tmp : rs){
			if(Sha256Crypto.authenticate(Sha256Crypto.INIT_PWD, (String) tmp.get("USER_PWD"))) tmp.put("INIT_PW_STAT", "Y");
			else  tmp.put("INIT_PW_STAT", "N");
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
		sysUserMapper.userInitPwd(param);
	}
	
	@Override
	public List<HashMap<String, Object>> selectUserMacAddr(UserVO vo) throws Exception {	
		return sysUserMapper.selectUserMacAddr(vo);
	}
	
	@Override
	public void deleteMacAddr(UserVO param) throws Exception {
		sysUserMapper.deleteMacAddr(param);
	}
	
	@Override
	public void updateUsealbeMacAddr(UserVO param) throws Exception {
		sysUserMapper.updateUsealbeMacAddr(param);
	}

	@Override
	public void updateMacPort(UserVO param) throws Exception {
		sysUserMapper.updateMacPort(param);
	}
}
