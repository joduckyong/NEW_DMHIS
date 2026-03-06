package egovframework.ncts.distrauma.risk2.svr.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlVO;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

public interface EgovNctsDistraumaProgressRecordService {
	List<HashMap<String, Object>> selectProgressRecordList(PageInfoVO searchVO) throws Exception;
    HashMap<String, Object> selectProgressRecordDetail(DistraumaInitialConsultVO vo) throws Exception;
    int selectProgressRecordRound(DistraumaInitialConsultVO vo) throws Exception;
    HashMap<String, Object> selectAllCstiDetail(DistraumaInitialConsultVO param) throws Exception;	
    HashMap<String, Object> selectCstiChk(DistraumaInitialConsultVO vo) throws Exception;
}
