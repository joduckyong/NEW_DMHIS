package egovframework.ncts.distrauma.risk2.common.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.risk.common.vo.DistraumaRiskCommonVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaHnsVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaRiskNoticeReplyVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaRiskNoticeVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaUtilsTimeVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaUtilsVO;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

public interface EgovNctsDistraumaRisk2CommonService {

	List<HashMap<String, Object>> selectRiskDisasterList(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectRiskDistSeList(String distSeq) throws Exception;
	
	//회의, 현장일지
	List<HashMap<String, Object>> selectUtilsList(PageInfoVO searchVO) throws Exception;
    HashMap<String, Object> selectUtilsDetail(DistraumaUtilsVO vo) throws Exception;
    void utilsProcess(DistraumaUtilsVO param) throws Exception;
    List<HashMap<String, Object>> selectRiskHnList(PageInfoVO pageVO)  throws Exception;
    List<HashMap<String, Object>> selectUtilsHnList(DistraumaHnsVO vo) throws Exception;
    List<HashMap<String, Object>> selectUtilsTimeList(DistraumaUtilsTimeVO vo) throws Exception;
	
    //공지사항, 자료
    List<HashMap<String, Object>> selectNoticeList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectNoticeDetail(DistraumaRiskNoticeVO param) throws Exception;
	void noticeProcess(DistraumaRiskNoticeVO param) throws Exception;
	List<HashMap<String, Object>> selectNoticeReplyList(DistraumaRiskNoticeReplyVO riskNoticeReplyVO) throws Exception;
	void noticeReplyProcess(DistraumaRiskNoticeReplyVO param) throws Exception;
	
	HashMap<String, Object> selectRiskHnfDetail(DistraumaRiskCommonVO param) throws Exception;
	
	List<HashMap<String, Object>> selectRegisterList(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectRegisterList3(PageInfoVO searchVO) throws Exception;
	
	List<HashMap<String, Object>> selectRisk2RegisterList(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectRecvry2RegisterList(PageInfoVO searchVO) throws Exception;
	
	List<HashMap<String, Object>> selectRegisterList2(PageInfoVO searchVO) throws Exception;
	

	List<HashMap<String, Object>> selectFamilyList(PageInfoVO pageVO)  throws Exception;
	
	List<HashMap<String, Object>> selectAgencyList(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectEmcList(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectCodeDistSeList(String distSeq) throws Exception;
	List<HashMap<String, Object>> selectRisk2List(PageInfoVO pageVO) throws Exception;
	void saveSmsSendListProc(DistraumaInitialConsultVO param) throws Exception;
	List<HashMap<String, Object>> selectCstiList(DistraumaInitialConsultVO param) throws Exception;
}
