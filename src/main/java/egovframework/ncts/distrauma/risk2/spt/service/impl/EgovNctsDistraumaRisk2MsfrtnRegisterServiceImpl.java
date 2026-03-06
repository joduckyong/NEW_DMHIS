package egovframework.ncts.distrauma.risk2.spt.service.impl;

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
import egovframework.ncts.distrauma.risk2.spt.mapper.EgovNctsDistraumaRisk2MsfrtnRegisterMapper;
import egovframework.ncts.distrauma.risk2.spt.mapper.EgovNctsDistraumaRisk2RegisterRelMapper;
import egovframework.ncts.distrauma.risk2.spt.service.EgovNctsDistraumaRisk2MsfrtnRegisterService;
import egovframework.ncts.distrauma.risk2.spt.vo.DistraumaMsfrtnRegisterVO;
import egovframework.ncts.distrauma.risk2.svr.mapper.EgovNctsDistraumaInitialConsultMapper;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

@Service
public class EgovNctsDistraumaRisk2MsfrtnRegisterServiceImpl implements EgovNctsDistraumaRisk2MsfrtnRegisterService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaRisk2MsfrtnRegisterServiceImpl.class);
	
	@Autowired
	private EgovNctsDistraumaRisk2MsfrtnRegisterMapper egovNctsRisk2MsfrtnRegisterMapper;
	
	@Autowired
	private EgovNctsDistraumaRisk2RegisterRelMapper egovNctsRisk2RegisterRelMapper;
	
	@Autowired
	private EgovNctsDistraumaInitialConsultMapper egovNctsInitialConsultMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Override
    public List<HashMap<String, Object>> selectMsfrtnRegisterList(PageInfoVO searchVO) throws Exception {
        int cnt = egovNctsRisk2MsfrtnRegisterMapper.selectMsfrtnRegisterListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2MsfrtnRegisterMapper.selectMsfrtnRegisterList(searchVO);
    }
	

    @Override
    public HashMap<String, Object> selectMsfrtnRegisterDetail(DistraumaMsfrtnRegisterVO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsRisk2MsfrtnRegisterMapper.selectMsfrtnRegisterDetail(vo);
        return rs;
    }

    @Override
    public HashMap<String, Object> selectMsfrtnRegisterDetail2(DistraumaMsfrtnRegisterVO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsRisk2MsfrtnRegisterMapper.selectMsfrtnRegisterDetail2(vo);
        return rs;
    }

    
    @Override
    public List<Object> msfrtnRegisterProcess(DistraumaMsfrtnRegisterVO param) throws Exception {
    	ProcType procType = ProcType.findByProcType(param.getProcType());
    	List<Object> rslist = new ArrayList<>();
    	HashMap<String, Object> key = new HashMap<>();
    	
    	if (ProcType.INSERT.equals(procType)) {
    		for(DistraumaMsfrtnRegisterVO vo : param.getRegisterList()){
    			vo.setDistSeq(param.getDistSeq());
    			vo.setCenterCd(param.getCenterCd());
        		HashMap<String, Object> rs = egovNctsRisk2MsfrtnRegisterMapper.selectDistDetail(vo);
        		String cd = rs.get("DIST_DATE").toString()+rs.get("DIST_TYPE").toString()+param.getCenterCode();
        		vo.setRegisterNo(cd);
        		egovNctsRisk2MsfrtnRegisterMapper.insertMsfrtnRegister(vo);
        		String singleFam = vo.getSingleFam();
        		if("Y".equals(singleFam)){
        			egovNctsRisk2MsfrtnRegisterMapper.insertRegisterFamily(vo);
        		}
        		
        		key.put("registerSeq", vo.getRegisterSeq());
    			key.put("searchKeyword2", vo.getRegisterNm());
    			
    			//초기상담지 등록
    			/*DistraumaInitialConsultVO vo2 = new DistraumaInitialConsultVO();
        		vo2.setRegisterSeq(vo.getRegisterSeq());
        		vo2.setDistSeq(vo.getDistSeq());
        		vo2.setCstiType("N");
                egovNctsInitialConsultMapper.insertInitialConsult(vo2);
                egovNctsInitialConsultMapper.insertInitialConsultDetail(vo2);
                egovNctsInitialConsultMapper.insertInitialConsultCure(vo2);
    			
                key.put("cstiSeq", vo2.getCstiSeq());*/
    		}
    		rslist.add(key);
    	}else if (ProcType.UPDATE.equals(procType)) {
    		for(DistraumaMsfrtnRegisterVO vo : param.getRegisterList()){
    			vo.setDistSeq(param.getDistSeq());
        		vo.setRegisterSeq(param.getRegisterSeq());
        		egovNctsRisk2MsfrtnRegisterMapper.updateMsfrtnRegister(vo);
        		
        		key.put("cstiSeq", vo.getCstiSeq());
    		}
    		rslist.add(key);
    	}else if (ProcType.DELETE.equals(procType)) {
    		egovNctsRisk2MsfrtnRegisterMapper.deleteMsfrtnRegister(param);
    	}else{
    		throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
    	}
    	
    	return rslist;
    }
    
    @Override
    public List<Object> victimRegisterProcess(DistraumaMsfrtnRegisterVO param) throws Exception {
    	ProcType procType = ProcType.findByProcType(param.getProcType());
    	List<Object> rslist = new ArrayList<>();
    	HashMap<String, Object> key = new HashMap<>();
    	
    	if (ProcType.INSERT.equals(procType)) {
    		for(DistraumaMsfrtnRegisterVO vo : param.getRegisterItwList()){
    			vo.setDistSeq(param.getDistSeq());
        		
        		HashMap<String, Object> rs = egovNctsRisk2MsfrtnRegisterMapper.selectDistDetail(vo);
        		String cd = rs.get("DIST_DATE").toString()+rs.get("DIST_TYPE").toString()+param.getCenterCode();
        		vo.setRegisterNo(cd);
        		egovNctsRisk2MsfrtnRegisterMapper.insertMsfrtnRegister(vo);
        		
        		//초기상담지 등록
        		key.put("registerSeq", vo.getRegisterSeq());
    			key.put("searchKeyword2", vo.getRegisterNm());
    			DistraumaInitialConsultVO vo2 = new DistraumaInitialConsultVO();
        		vo2.setRegisterSeq(vo.getRegisterSeq());
        		vo2.setDistSeq(vo.getDistSeq());
        		vo2.setCstiType("N");
                egovNctsInitialConsultMapper.insertInitialConsult(vo2);
                egovNctsInitialConsultMapper.insertInitialConsultDetail(vo2);
                egovNctsInitialConsultMapper.insertInitialConsultCure(vo2);
    			
                key.put("cstiSeq", vo2.getCstiSeq());
    		}
    		rslist.add(key);
    	}else if (ProcType.UPDATE.equals(procType)) {
    		for(DistraumaMsfrtnRegisterVO vo : param.getRegisterItwList()){
    			vo.setDistSeq(param.getDistSeq());
        		vo.setRegisterSeq(param.getRegisterSeq());
        		egovNctsRisk2MsfrtnRegisterMapper.updateMsfrtnRegister(vo);
        		
        		key.put("cstiSeq", vo.getCstiSeq());
    		}
    		rslist.add(key);
    	}else if (ProcType.DELETE.equals(procType)) {
    		egovNctsRisk2MsfrtnRegisterMapper.deleteMsfrtnRegister(param);
    	}else{
    		throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
    	}
    	
    	return rslist;
    }
    
    @Override
    public void insertNotSzProcess(DistraumaMsfrtnRegisterVO param) throws Exception {
    		HashMap<String, Object> key = new HashMap<>();
    		
    		param.setDistSeq(param.getDistSeq());	
        	HashMap<String, Object> rs = egovNctsRisk2MsfrtnRegisterMapper.selectDistDetail(param);
        	String cd = rs.get("DIST_DATE").toString()+rs.get("DIST_TYPE").toString()+param.getCenterCode();
        	param.setRegisterNo(cd);
        	egovNctsRisk2MsfrtnRegisterMapper.insertNotSzProcess(param);
        	
        	//초기상담지 등록
    		key.put("registerSeq", param.getRegisterSeq());
			key.put("searchKeyword2", param.getRegisterNm());
			DistraumaInitialConsultVO vo2 = new DistraumaInitialConsultVO();
    		vo2.setRegisterSeq(param.getRegisterSeq());
    		vo2.setDistSeq(param.getDistSeq());
    		vo2.setCstiType("N");
            egovNctsInitialConsultMapper.insertInitialConsult(vo2);
            egovNctsInitialConsultMapper.insertInitialConsultDetail(vo2);
            egovNctsInitialConsultMapper.insertInitialConsultCure(vo2);
			
            key.put("cstiSeq", vo2.getCstiSeq());
        	
    }
	@Override
	public List<HashMap<String, Object>> msfrtnRegisterDplctCheck(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsRisk2MsfrtnRegisterMapper.selectMsfrtnRegisterDplctListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsRisk2MsfrtnRegisterMapper.selectMsfrtnRegisterDplctList(pageVO);
	}
	
	@Override
	public int selectFamilyYn(DistraumaMsfrtnRegisterVO param) throws Exception {
		return egovNctsRisk2MsfrtnRegisterMapper.selectFamilyYn(param);
	}
	
	@Override
    public void deleteFamilyRel(DistraumaMsfrtnRegisterVO param) throws Exception {
    	egovNctsRisk2MsfrtnRegisterMapper.deleteFamilyRel(param);
    	int familyCnt = egovNctsRisk2MsfrtnRegisterMapper.findFamilyRel(param);
    	if(familyCnt == 1){
    		egovNctsRisk2MsfrtnRegisterMapper.deleteFamilyRel2(param);
    		egovNctsRisk2MsfrtnRegisterMapper.deleteFamilyRel3(param);
    	}
    			egovNctsRisk2MsfrtnRegisterMapper.insertRegisterFamily(param);
    	}
	
	@Override
    public void deleteSingleFamilyRel(DistraumaMsfrtnRegisterVO param) throws Exception {
    	egovNctsRisk2MsfrtnRegisterMapper.deleteFamilyRel3(param);
    }
	
	@Override
    public void updateSingleFamilyRel(DistraumaMsfrtnRegisterVO param) throws Exception {
    	egovNctsRisk2MsfrtnRegisterMapper.updateFamilyRel(param);
    }
	
	@Override
    public void insertSingleFamilyRel(DistraumaMsfrtnRegisterVO param) throws Exception {
    	egovNctsRisk2MsfrtnRegisterMapper.insertRegisterFamily(param);
    	}
}
