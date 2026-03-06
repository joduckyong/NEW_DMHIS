package egovframework.ncts.distrauma.research.service.impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.distrauma.research.mapper.EgovNctsDistraumaResearchEvlMapper;
import egovframework.ncts.distrauma.research.mapper.EgovNctsDistraumaResearchRespondMapper;
import egovframework.ncts.distrauma.research.mapper.EgovNctsDistraumaResearchTrlMapper;
import egovframework.ncts.distrauma.research.service.EgovNctsDistraumaResearchTrlService;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlScoreVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlVO;
import egovframework.ncts.research.mapper.EgovNctsResearchMapper;

@Service
public class EgovNctsDistraumaResearchTrlServiceImpl implements EgovNctsDistraumaResearchTrlService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaResearchTrlServiceImpl.class);
	
	@Autowired
	private EgovNctsDistraumaResearchTrlMapper egovNctsDistraumaResearchTrlMapper;
	@Autowired
	private EgovNctsDistraumaResearchEvlMapper egovNctsDistraumaResearchEvlMapper;
	@Autowired
	private EgovNctsDistraumaResearchRespondMapper egovNctsDistraumaResearchRespondMapper;
	@Autowired
	private EgovNctsResearchMapper egovNctsResearchMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Override
	public void insertResearchEvlTempSeq(DistraumaResearchEvlVO param) throws Exception {
		egovNctsDistraumaResearchTrlMapper.insertResearchEvlTempSeq(param);
	}

	@Override
	public void insertResearchEvlTempEvalScore(DistraumaResearchEvlScoreVO param) throws Exception {
		egovNctsDistraumaResearchTrlMapper.insertResearchEvlTempEvalScore(param);
	}
	
	
	@Override
	public void deleteResearchEvlTempSeq(DistraumaResearchEvlVO param) throws Exception {
		egovNctsDistraumaResearchTrlMapper.deleteResearchEvlTempSeq(param);
		egovNctsDistraumaResearchTrlMapper.deleteResearchEvlTempEvalScore(param);
	}


	
	@Override
	public HashMap<String, Object> selectResearchEvlManageDetail(DistraumaResearchEvlVO param) throws Exception {
		return egovNctsDistraumaResearchTrlMapper.selectResearchEvlManageDetail(param);
	}

	@Override
	public void researchEvlManageProc(DistraumaResearchEvlVO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		
		if(ProcType.INSERT.equals(procType)) {
			egovNctsDistraumaResearchTrlMapper.insertResearchEvlManage(param);
			egovNctsDistraumaResearchTrlMapper.moveResearchEvlScore(param);
			egovNctsDistraumaResearchTrlMapper.deleteResearchEvlTempSeq(param);
			egovNctsDistraumaResearchTrlMapper.deleteResearchEvlTempEvalScore(param);
		} else if(ProcType.UPDATE.equals(procType)) {
			egovNctsDistraumaResearchTrlMapper.updateResearchEvlManage(param);
		} else if(ProcType.DELETE.equals(procType)){
			egovNctsDistraumaResearchTrlMapper.deleteResearchEvlManage(param);
			if(null != param.getEvalTy() && "".equals(param.getEvalTy())) egovNctsDistraumaResearchTrlMapper.deleteResearchEvlScore(param);
			egovNctsDistraumaResearchTrlMapper.deleteCstiCnncScore(param);
			egovNctsDistraumaResearchTrlMapper.deleteCstiCnncManage(param);
		} else {
    		throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
    	}
	}


	@Override
	public HashMap<String, Object> selectResearchEvlScoreSeqDetail(DistraumaResearchEvlVO param) throws Exception {
		param.setForeachData(evlListOnSettings());
		return egovNctsDistraumaResearchEvlMapper.selectResearchEvlScoreSeqDetail(param);
	}
	
	@Override
	public HashMap<String, Object> selectResearchEvlAllDetail(DistraumaResearchEvlVO param) throws Exception {
		param.setForeachData(evlListOnSettings());
		return egovNctsDistraumaResearchTrlMapper.selectResearchEvlAllDetail(param);
	}
	
	@Override
	public List<HashMap<String, Object>> selectResearchEvlManageList(PageInfoVO pageVO) throws Exception {
		pageVO.setResearchRegistGubun("4");
		pageVO.setForeachData(setListOnSettings(pageVO));
		
		int cnt = egovNctsDistraumaResearchTrlMapper.selectResearchEvlManageListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsDistraumaResearchTrlMapper.selectResearchEvlManageList(pageVO);
	}
	

	@Override
	public List<HashMap<String, Object>> selectDistraumaResearchManualList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsDistraumaResearchRespondMapper.selectDistraumaResearchManualListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		List<HashMap<String, Object>> rslist = egovNctsDistraumaResearchRespondMapper.selectDistraumaResearchManualList(pageVO);
		/*HashMap<String, Object> rs = egovNctsDistraumaResearchRespondMapper.selectDistraumaResearchRegistDetail(pageVO);
		
		if(!(null == rs || "".equals(rs))) {		
			pageVO.setResearchRegistSeq(String.valueOf(rs.get("RESEARCH_REGIST_SEQ")));
			pageVO.setResearchRegistSet(String.valueOf(rs.get("RESEARCH_REGIST_SET")));
			pageVO.setResearchRegistNewUrl(String.valueOf(rs.set("RESEARCH_REGIST_NEW_URL")));
			cnt = egovNctsDistraumaResearchRespondMapper.selectDistraumaResearchManualListTotCnt(pageVO);
			pageVO.setTotalRecordCount(cnt);
			rslist = egovNctsDistraumaResearchRespondMapper.selectDistraumaResearchManualList(pageVO);
		}*/
		return rslist;
	}

	@Override
	public void updateDistraumaResearchManualImport(DistraumaResearchEvlVO param) throws Exception {
		PageInfoVO pageVO = new PageInfoVO();
		pageVO.setResearchRegistGubun(param.getResearchRegistGubun());
		param.setForeachData(setListOnSettings(pageVO));
		HashMap<String, Object> overlap = egovNctsDistraumaResearchRespondMapper.selectDistraumaResearchRespondOverlap(param);
		if(null == overlap || "".equals(overlap)) {
			if("12".equals(param.getResearchRegistSet())) egovNctsDistraumaResearchRespondMapper.insertDistraumaResearchResultMove12(param);				
			if("13".equals(param.getResearchRegistSet())) egovNctsDistraumaResearchRespondMapper.insertDistraumaResearchResultMove13(param);
			if("31".equals(param.getResearchRegistSet())) egovNctsDistraumaResearchRespondMapper.insertDistraumaResearchResultMove31(param);				
			if("32".equals(param.getResearchRegistSet())) egovNctsDistraumaResearchRespondMapper.insertDistraumaResearchResultMove32(param);
			egovNctsDistraumaResearchRespondMapper.insertDistraumaResearchResultEvalMove(param);
		} else throw new Exception("overlap");
		
	}

	@Override
	public List<HashMap<String, Object>> selectResearchEvlListCodingbook(PageInfoVO pageVO) throws Exception {
		return egovNctsDistraumaResearchTrlMapper.selectResearchEvlListCodingbook(pageVO);
	}

	@Override
	public List<HashMap<String, Object>> selectResearchEvlListCodingbook2(PageInfoVO pageVO) throws Exception {
		return egovNctsDistraumaResearchTrlMapper.selectResearchEvlListCodingbook2(pageVO);
	}
	
	@Override
	public void evlCnncProcess(DistraumaResearchEvlVO param) throws Exception {
		HashMap<String, Object> detail = egovNctsDistraumaResearchTrlMapper.selectEvlVas(param);
		if(null != detail)	{
			if(null != detail.get("VAS")) param.setVas(detail.get("VAS").toString());
			if(null != detail.get("EVAL_DE")) param.setEvalDe(detail.get("EVAL_DE").toString());
		}
		egovNctsDistraumaResearchTrlMapper.insertCstiCnncManage(param);
		egovNctsDistraumaResearchTrlMapper.insertCstiCnncScore(param);
	}
	
	@Override
	public void evlDisCnncProcess(DistraumaResearchEvlVO param) throws Exception {
		HashMap<String, Object> detail = egovNctsDistraumaResearchTrlMapper.selectEvlVas(param);
		if(null != detail)	{
			if(null != detail.get("VAS")) param.setVas(detail.get("VAS").toString());
			if(null != detail.get("EVAL_DE")) param.setEvalDe(detail.get("EVAL_DE").toString());
		}
		egovNctsDistraumaResearchTrlMapper.updateCstiCnncManage(param);
		egovNctsDistraumaResearchTrlMapper.deleteCstiCnncScore(param);
	}

	@Override
	public List<HashMap<String, Object>> selectCstiEvlDataList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsDistraumaResearchTrlMapper.selectCstiEvlDataListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsDistraumaResearchTrlMapper.selectCstiEvlDataList(pageVO);
	}
	
	@Override
	public HashMap<String, Object> selectCstiEvlDataDetail(DistraumaResearchEvlVO param) throws Exception {
		return egovNctsDistraumaResearchTrlMapper.selectCstiEvlDataDetail(param);
	}

	@Override
	public List<HashMap<String, Object>> selectCnncEvlList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsDistraumaResearchTrlMapper.selectCnncEvlListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsDistraumaResearchTrlMapper.selectCnncEvlList(pageVO);
	}

	@Override
	public HashMap<String, Object> selectCnncEvlDetail(DistraumaResearchEvlVO param) throws Exception {
		param.setForeachData(evlListOnSettings());
		return egovNctsDistraumaResearchTrlMapper.selectCnncEvlDetail(param);
	}
	@Override
	public List<HashMap<String, Object>> selectDistraumaResearchUrlList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsDistraumaResearchRespondMapper.selectDistraumaResearchUrlListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		List<HashMap<String, Object>> rslist = egovNctsDistraumaResearchRespondMapper.selectDistraumaResearchUrlList(pageVO);
		return rslist;
	}

	
	public HashMap<String, Object> evlListOnSettings() throws Exception {
		List<HashMap<String, Object>> evlList = egovNctsDistraumaResearchEvlMapper.selectResearchEvlCommonList();
		HashMap<String, Object> rs = new HashMap<>();
		rs.put("evlList", evlList);
		return rs;
	}
	public HashMap<String, Object> setListOnSettings(PageInfoVO pageVO) throws Exception {
		pageVO.setSearchCondition4("MULTI");
		List<HashMap<String, Object>> setList = egovNctsResearchMapper.selectResearchSetList(pageVO);
		HashMap<String, Object> rs = new HashMap<>();
		rs.put("setList", setList);
		return rs;
	}


}
