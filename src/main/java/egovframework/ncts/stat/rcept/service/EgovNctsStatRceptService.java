package egovframework.ncts.stat.rcept.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;

public interface EgovNctsStatRceptService {
	List<HashMap<String, Object>> selectRceptStat001(PageInfoVO vo) throws Exception;
	List<HashMap<String, Object>> selectRceptStat002(PageInfoVO vo) throws Exception;
	List<HashMap<String, Object>> selectRceptStat003(PageInfoVO vo) throws Exception;
}