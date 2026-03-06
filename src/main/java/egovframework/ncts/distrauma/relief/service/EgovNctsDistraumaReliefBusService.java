package egovframework.ncts.distrauma.relief.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.relief.vo.ReliefBusVO;

public interface EgovNctsDistraumaReliefBusService {
	List<HashMap<String, Object>> selectDistraumaReliefBusList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectDistraumaReliefBusDetail(ReliefBusVO param) throws Exception;
	HashMap<String, Object> selectReliefBusExcel(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectReliefMinorClassCodeList(ReliefBusVO param) throws Exception;
	void distraumaReliefBusProc(ReliefBusVO param) throws Exception;
}

