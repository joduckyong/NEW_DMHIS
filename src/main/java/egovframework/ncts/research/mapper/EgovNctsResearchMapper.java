package egovframework.ncts.research.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.research.vo.ResearchEvalVO;
import egovframework.ncts.research.vo.ResearchRespondVO;
import egovframework.ncts.research.vo.ResearchVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsResearchMapper {
	List<HashMap<String, Object>> selectResearchSetList(PageInfoVO pageVO) throws Exception;
	
	int selectResearchListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectResearchList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectResearchDetail(ResearchVO param) throws Exception;
	void insertResearchProcess(ResearchVO param) throws Exception;
	void insertResearchSubProcess(ResearchVO param) throws Exception;
	void updateResearchProcess(ResearchVO param) throws Exception;
	void updateResearchSubProcess(ResearchVO param) throws Exception;
	void deleteResearchProcess(ResearchVO param) throws Exception;
	void deleteResearchSubProcess(ResearchVO param) throws Exception;
	
	int selectResearchRespondBatchListTotCnt(PageInfoVO pageVO) throws Exception;
	
	int selectResearchRespondListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectResearchRespondList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectResearchRespondDetail(ResearchRespondVO param) throws Exception;
	HashMap<String, Object> selectResearchRespondSet(ResearchRespondVO param) throws Exception;
	HashMap<String, Object> selectResearchRespondEvalDetail(ResearchRespondVO param) throws Exception;
	
	int selectResearchRealTimeRespondListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectResearchRealTimeRespondList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectResearchRealTimeRespondDetail(ResearchRespondVO param) throws Exception;
	HashMap<String, Object> selectResearchRealTimeRespondEvalDetail(ResearchRespondVO param) throws Exception;
	
	void insertPdfSendMailHistory(ResearchRespondVO param) throws Exception;
	
	void updateResearchRespondEval(ResearchEvalVO param) throws Exception;
	
	void insertRisk2ResearchResultMove1(ResearchRespondVO param) throws Exception;
	void insertRisk2ResearchResultMove2(ResearchRespondVO param) throws Exception;
	void insertRisk2ResearchResultMove3(ResearchRespondVO param) throws Exception;
	void insertRisk2ResearchResultMove4(ResearchRespondVO param) throws Exception;
	void insertRisk2ResearchResultMove5(ResearchRespondVO param) throws Exception;
	void insertRisk2ResearchResultMove6(ResearchRespondVO param) throws Exception;
	void insertRisk2ResearchResultMove8(ResearchRespondVO param) throws Exception;
	void insertRisk2ResearchResultMove12(ResearchRespondVO param) throws Exception;
	void insertRisk2ResearchResultEvalMove(ResearchRespondVO param) throws Exception;

	int selectRisk2RespondImportSn(ResearchRespondVO param) throws Exception;
	
	int selectResearchNewUrlOverlapCheck(ResearchVO param) throws Exception;
	
	List<HashMap<String, Object>> selectResearchCntList() throws Exception;

	List<HashMap<String, Object>> selectResearchMailAtList() throws Exception;
	
	List<HashMap<String, Object>> selectGroupDownMainList(ResearchVO param) throws Exception;

}
