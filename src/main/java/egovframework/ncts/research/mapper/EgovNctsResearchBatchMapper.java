package egovframework.ncts.research.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.ncts.research.vo.ResearchRespondVO;
import egovframework.ncts.research.vo.ResearchVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsResearchBatchMapper {
	void updateTargetRespondCheck(ResearchVO param) throws Exception;
	//void updateRespondMailAt(ResearchVO param) throws Exception;
	//void insertPdfSendMailBatchHistory(ResearchVO param) throws Exception;
	void updateRespondMailStatus(ResearchRespondVO param) throws Exception;
	void updateRealTimeRespondMailStatus(ResearchRespondVO param) throws Exception;
	void updateResearchRegistNmpr(ResearchVO rVO) throws Exception;
	
	void researchMailListProc(ResearchRespondVO param) throws Exception;
	
	List<HashMap<String, Object>> selectResearchRespondList(ResearchRespondVO param) throws Exception;
	List<HashMap<String, Object>> selectResearchRespondList33(ResearchRespondVO param) throws Exception;
	List<HashMap<String, Object>> selectResearchRespondRequestList(ResearchRespondVO param) throws Exception;
	List<HashMap<String, Object>> selectResearchRespondRequestList33(ResearchRespondVO param) throws Exception;
	
	// int selectResearchTemplateDetail(String gubun) throws Exception;
	HashMap<String, Object> selectResearchUbiInfo() throws Exception;
}
