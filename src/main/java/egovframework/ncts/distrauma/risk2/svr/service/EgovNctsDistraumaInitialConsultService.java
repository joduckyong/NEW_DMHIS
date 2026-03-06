package egovframework.ncts.distrauma.risk2.svr.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

public interface EgovNctsDistraumaInitialConsultService {
	List<HashMap<String, Object>> selectInitialConsultList(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectRisk2CurtList(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectRisk2CurtListExcel(PageInfoVO searchVO) throws Exception;
    HashMap<String, Object> selectInitialConsultDetail(DistraumaInitialConsultVO vo) throws Exception;
    HashMap<String, Object> selectInitialConsultYn(DistraumaInitialConsultVO vo) throws Exception;
    void initialConsultProcess(DistraumaInitialConsultVO param) throws Exception;
	void smsGuideProcess(DistraumaInitialConsultVO param) throws Exception;
	HashMap<String, Object> selectCstiNChk(DistraumaInitialConsultVO vo) throws Exception;
}
