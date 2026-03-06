package egovframework.ncts.distrauma.research.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlScoreVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlVO;
import egovframework.ncts.recvry2.sojinprogrs.vo.Recvry2SojinResearchRespondVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsDistraumaResearchTrlMapper {
	// tmp
    void insertResearchEvlTempSeq(DistraumaResearchEvlVO param) throws Exception;
    void deleteResearchEvlTempSeq(DistraumaResearchEvlVO param) throws Exception;
	void insertResearchEvlTempEvalScore(DistraumaResearchEvlScoreVO param) throws Exception;
	void deleteResearchEvlTempEvalScore(DistraumaResearchEvlVO param) throws Exception;
	
	// manage
	void insertResearchEvlManage(DistraumaResearchEvlVO param) throws Exception;
	void updateResearchEvlManage(DistraumaResearchEvlVO param) throws Exception;
	void deleteResearchEvlManage(DistraumaResearchEvlVO param) throws Exception;
	int selectResearchEvlManageListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectResearchEvlManageList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectResearchEvlManageDetail(DistraumaResearchEvlVO param) throws Exception;
	
	// evl
	HashMap<String, Object> selectResearchEvlAllDetail(DistraumaResearchEvlVO param) throws Exception;
	void moveResearchEvlScore(DistraumaResearchEvlVO param) throws Exception;
	void deleteResearchEvlScore(DistraumaResearchEvlVO param) throws Exception;
	
	// result
	HashMap<String, Object> selectEvlVas(DistraumaResearchEvlVO param) throws Exception;
	int selectCstiEvlDataListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectCstiEvlDataList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectCstiEvlDataDetail(DistraumaResearchEvlVO param) throws Exception;
	void insertCstiCnncManage(DistraumaResearchEvlVO param) throws Exception;
	void insertCstiCnncScore(DistraumaResearchEvlVO param) throws Exception;
	void deleteCstiCnncScore(DistraumaResearchEvlVO param) throws Exception;
	void deleteCstiCnncManage(DistraumaResearchEvlVO param) throws Exception;
	
	void updateCstiCnncManage(DistraumaResearchEvlVO param) throws Exception;

	int selectCnncEvlListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectCnncEvlList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectCnncEvlDetail(DistraumaResearchEvlVO param) throws Exception;
	// excel
	List<HashMap<String, Object>> selectResearchEvlListCodingbook(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectResearchEvlListCodingbook2(PageInfoVO pageVO) throws Exception;
}
