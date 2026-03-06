package egovframework.ncts.distrauma.research.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlScoreVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlVO;
import egovframework.ncts.recvry2.sojinprogrs.vo.Recvry2SojinResearchRespondVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsDistraumaResearchRespondMapper {
	// respond
	int selectDistraumaResearchManualListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectDistraumaResearchManualList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectDistraumaResearchRegistDetail(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectDistraumaResearchRespondOverlap(DistraumaResearchEvlVO param) throws Exception;
	void insertDistraumaResearchResultMove12(DistraumaResearchEvlVO param) throws Exception;
	void insertDistraumaResearchResultMove13(DistraumaResearchEvlVO param) throws Exception;
	void insertDistraumaResearchResultMove31(DistraumaResearchEvlVO param) throws Exception;
	void insertDistraumaResearchResultMove32(DistraumaResearchEvlVO param) throws Exception;
	void insertDistraumaResearchResultEvalMove(DistraumaResearchEvlVO param) throws Exception;
	int selectDistraumaResearchUrlListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectDistraumaResearchUrlList(PageInfoVO pageVO) throws Exception;
	
}
