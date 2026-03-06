package egovframework.ncts.research.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.research.vo.ResearchEvalVO;
import egovframework.ncts.research.vo.ResearchRespondVO;
import egovframework.ncts.research.vo.ResearchVO;

public interface EgovNctsResearchService {
	List<HashMap<String, Object>> selectResearchSetList(PageInfoVO pageVO) throws Exception;
	
	List<HashMap<String, Object>> selectResearchList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectResearchDetail(ResearchVO param) throws Exception;
	void researchProcess(ResearchVO param) throws Exception;
	
	List<HashMap<String, Object>> selectResearchRespondList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectResearchRespondDetail(ResearchRespondVO param) throws Exception;
	HashMap<String, Object> selectResearchRespondSet(ResearchRespondVO param) throws Exception;
	HashMap<String, Object> selectResearchRespondEvalDetail(ResearchRespondVO param) throws Exception;
	
	List<HashMap<String, Object>> selectResearchRealTimeRespondList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectResearchRealTimeRespondDetail(ResearchRespondVO param) throws Exception;
	HashMap<String, Object> selectResearchRealTimeRespondEvalDetail(ResearchRespondVO param) throws Exception;
	
	void respondDataCopy(ResearchRespondVO param) throws Exception;
	void researchRespondEvalProc(ResearchRespondVO param, ResearchEvalVO param2) throws Exception;

	HashMap<String, Object> selectNowDate() throws Exception;

	List<HashMap<String, Object>> selectResearchCodingBook(ResearchVO param) throws Exception;
	
	HashMap<String, Object> selectResearchCodingBookInfo(ResearchVO param) throws Exception;
	
	List<HashMap<String, Object>> selectGroupDownMainList(ResearchVO param) throws Exception;
}

