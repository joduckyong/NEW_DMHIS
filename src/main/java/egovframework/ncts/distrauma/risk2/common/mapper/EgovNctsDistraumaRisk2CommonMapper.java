package egovframework.ncts.distrauma.risk2.common.mapper;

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
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaSmsSendVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsDistraumaRisk2CommonMapper {

	int selectRiskDisasterListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectRiskDisasterList(PageInfoVO pageVO) throws Exception;
	
	List<HashMap<String, Object>> selectUtilsList(PageInfoVO searchVO) throws Exception;
    int selectUtilsListTotCnt(PageInfoVO searchVO) throws Exception;

    HashMap<String, Object> selectUtilsDetail(DistraumaUtilsVO vo) throws Exception;

    int insertUtils(DistraumaUtilsVO vo) throws Exception;
    int updateUtils(DistraumaUtilsVO vo) throws Exception;
    void deleteUtils(DistraumaUtilsVO vo) throws Exception;
    
	int selectRiskHnListTotCnt(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectRiskHnList(PageInfoVO pageVO)  throws Exception;
	
	List<HashMap<String, Object>> selectUtilsHnList(DistraumaHnsVO vo) throws Exception;
	void insertUtilsHn(DistraumaHnsVO vo) throws Exception;
	void deleteUtilsHn(DistraumaUtilsVO param) throws Exception;
	
	List<HashMap<String, Object>> selectUtilsTimeList(DistraumaUtilsTimeVO vo) throws Exception;
	void insertUtilsTime(DistraumaUtilsTimeVO vo) throws Exception;
	void deleteUtilsTime(DistraumaUtilsVO param) throws Exception;
	
	int selectNoticeListTotCnt(PageInfoVO searchVO) throws Exception;
	List<HashMap<String, Object>> selectNoticeList(PageInfoVO searchVO) throws Exception;
	HashMap<String, Object> selectNoticeDetail(DistraumaRiskNoticeVO param) throws Exception;
	void insertNotice(DistraumaRiskNoticeVO param) throws Exception;
	void updateNotice(DistraumaRiskNoticeVO param) throws Exception;
	void deleteNotice(DistraumaRiskNoticeVO param) throws Exception;
	List<HashMap<String, Object>> selectNoticeReplyList(DistraumaRiskNoticeReplyVO riskNoticeReplyVO) throws Exception;
	void insertNoticeReply(DistraumaRiskNoticeReplyVO param) throws Exception;
	void updateNoticeReply(DistraumaRiskNoticeReplyVO param) throws Exception;
	void deleteNoticeReply(DistraumaRiskNoticeReplyVO param) throws Exception;

	HashMap<String, Object> selectRiskHnfDetail(DistraumaRiskCommonVO param) throws Exception;
	
	int selectRisk2RegisterListTotCnt(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectRisk2RegisterList(PageInfoVO pageVO)  throws Exception;
	
	int selectRecvry2RegisterListTotCnt(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectRecvry2RegisterList(PageInfoVO pageVO)  throws Exception;
	

	int selectRegisterListTotCnt(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectRegisterList(PageInfoVO pageVO)  throws Exception;
	
	int selectRegisterList3TotCnt(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectRegisterList3(PageInfoVO pageVO)  throws Exception;
	
	int selectRegisterList2TotCnt(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectRegisterList2(PageInfoVO pageVO)  throws Exception;
	

	HashMap<String, Object> selectFamilySeq(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectFamilyList(PageInfoVO pageVO)  throws Exception;
	
	
	int selectAgencyListTotCnt(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectAgencyList(PageInfoVO pageVO)  throws Exception;
	int selectEmcListTotCnt(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectEmcList(PageInfoVO pageVO)  throws Exception;
	List<HashMap<String, Object>> selectCodeDistSeList(HashMap<String, Object> param)throws Exception;
	List<HashMap<String, Object>> selectRiskDistSeList(String distSeq) throws Exception;
	
	// 모니터링 대상자 목록 조회
	int selectRisk2ListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectRisk2List(PageInfoVO pageVO) throws Exception;
	
	// 대량문자 대상자 등록
	void insertSmsSendProc(DistraumaSmsSendVO tempVo) throws Exception;
	
	List<HashMap<String, Object>> selectCstiList(DistraumaInitialConsultVO param)  throws Exception;
}
