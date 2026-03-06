package egovframework.ncts.distrauma.risk2.svr.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsDistraumaInitialConsultMapper {

	List<HashMap<String, Object>> selectInitialConsultList(PageInfoVO searchVO) throws Exception;
    int selectInitialConsultListTotCnt(PageInfoVO searchVO) throws Exception;
    
    List<HashMap<String, Object>> selectRisk2CurtList(PageInfoVO searchVO) throws Exception;
    int selectRisk2CurtListToCnt(PageInfoVO searchVO) throws Exception;
    List<HashMap<String, Object>> selectRisk2CurtListExcel(PageInfoVO searchVO) throws Exception;

    HashMap<String, Object> selectInitialConsultDetail(DistraumaInitialConsultVO vo) throws Exception;
    HashMap<String, Object> selectInitialConsultYn(DistraumaInitialConsultVO vo) throws Exception;

    int insertInitialConsult(DistraumaInitialConsultVO vo) throws Exception;
    int insertInitialConsultDetail(DistraumaInitialConsultVO vo) throws Exception;
    int insertInitialConsultCure(DistraumaInitialConsultVO vo) throws Exception;
    
    int updateInitialConsult(DistraumaInitialConsultVO vo) throws Exception;
    int updateInitialConsultDetail(DistraumaInitialConsultVO vo) throws Exception;
    int updateInitialConsultCure(DistraumaInitialConsultVO vo) throws Exception;
    
    void deleteInitialConsult(DistraumaInitialConsultVO vo) throws Exception;
    void deleteInitialConsultDetail(DistraumaInitialConsultVO vo) throws Exception;
    void deleteInitialConsultCure(DistraumaInitialConsultVO vo) throws Exception;
    
    HashMap<String, Object> selectCstiChk(DistraumaInitialConsultVO vo) throws Exception;
    HashMap<String, Object> selectCstiNChk(DistraumaInitialConsultVO vo) throws Exception;
	void insertInitialConsultRegister(DistraumaInitialConsultVO param) throws Exception;
}