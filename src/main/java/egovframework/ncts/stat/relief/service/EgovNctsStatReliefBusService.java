package egovframework.ncts.stat.relief.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;

public interface EgovNctsStatReliefBusService {
	List<HashMap<String, Object>> selectReliefBusStat001(PageInfoVO pageVO) throws Exception;
}