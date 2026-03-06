package egovframework.ncts.distrauma.research.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlScoreVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlVO;
import egovframework.ncts.recvry2.sojinprogrs.vo.Recvry2SojinResearchRespondVO;

public interface EgovNctsDistraumaResearchTrlService {
	void insertResearchEvlTempSeq(DistraumaResearchEvlVO param) throws Exception;
	void insertResearchEvlTempEvalScore(DistraumaResearchEvlScoreVO param) throws Exception;
	
	void deleteResearchEvlTempSeq(DistraumaResearchEvlVO param) throws Exception;
	
	
	List<HashMap<String, Object>> selectResearchEvlManageList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectResearchEvlManageDetail(DistraumaResearchEvlVO param) throws Exception;
	void researchEvlManageProc(DistraumaResearchEvlVO param) throws Exception;
	
	// evl
	HashMap<String, Object> selectResearchEvlScoreSeqDetail(DistraumaResearchEvlVO param) throws Exception;
	HashMap<String, Object> selectResearchEvlAllDetail(DistraumaResearchEvlVO param) throws Exception;
	
	// respond
	List<HashMap<String, Object>> selectDistraumaResearchManualList(PageInfoVO pageVO) throws Exception;
	void updateDistraumaResearchManualImport(DistraumaResearchEvlVO param) throws Exception;
	
	List<HashMap<String, Object>> selectCstiEvlDataList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectCstiEvlDataDetail(DistraumaResearchEvlVO param) throws Exception;
	void evlCnncProcess(DistraumaResearchEvlVO param) throws Exception;
	void evlDisCnncProcess(DistraumaResearchEvlVO param) throws Exception;
	
	List<HashMap<String, Object>> selectCnncEvlList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectCnncEvlDetail(DistraumaResearchEvlVO param) throws Exception;	
	
	List<HashMap<String, Object>> selectDistraumaResearchUrlList(PageInfoVO pageVO) throws Exception;
	// excel
	List<HashMap<String, Object>> selectResearchEvlListCodingbook(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectResearchEvlListCodingbook2(PageInfoVO pageVO) throws Exception;
	
}

