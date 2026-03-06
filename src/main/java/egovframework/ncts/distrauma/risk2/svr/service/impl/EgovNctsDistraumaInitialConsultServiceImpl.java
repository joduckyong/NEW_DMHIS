package egovframework.ncts.distrauma.risk2.svr.service.impl;

import java.util.HashMap;
import java.util.LinkedList;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.ParamUtils;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.distrauma.risk2.common.mapper.EgovNctsDistraumaRisk2EvalCommonMapper;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaRisk2EvalCommonVO;
import egovframework.ncts.distrauma.risk2.spt.mapper.EgovNctsDistraumaRisk2MsfrtnRegisterMapper;
import egovframework.ncts.distrauma.risk2.spt.mapper.EgovNctsDistraumaRisk2RegisterEdMapper;
import egovframework.ncts.distrauma.risk2.spt.vo.DistraumaMsfrtnRegisterVO;
import egovframework.ncts.distrauma.risk2.spt.vo.DistraumaRisk2RegisterEdVO;
import egovframework.ncts.distrauma.risk2.svr.mapper.EgovNctsDistraumaInitialConsultMapper;
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaInitialConsultService;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

@Service
public class EgovNctsDistraumaInitialConsultServiceImpl implements EgovNctsDistraumaInitialConsultService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaInitialConsultServiceImpl.class);
	
	@Autowired
	private EgovNctsDistraumaInitialConsultMapper egovNctsInitialConsultMapper;
	
	@Autowired
	private EgovNctsDistraumaRisk2EvalCommonMapper egovNctsRisk2EvalCommonMapper;

	@Autowired
	private EgovNctsDistraumaRisk2MsfrtnRegisterMapper egovNctsRisk2MsfrtnRegisterMapper;
	
	@Autowired
	private EgovNctsDistraumaRisk2RegisterEdMapper egovNctsRisk2RegisterEdMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Override
    public List<HashMap<String, Object>> selectInitialConsultList(PageInfoVO searchVO) throws Exception {
        int cnt = egovNctsInitialConsultMapper.selectInitialConsultListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsInitialConsultMapper.selectInitialConsultList(searchVO);
    }
	
	@Override
    public HashMap<String, Object> selectCstiNChk(DistraumaInitialConsultVO vo) throws Exception {
    	HashMap<String, Object> rs = egovNctsInitialConsultMapper.selectCstiNChk(vo);
    	return rs;
    }

    @Override
    public HashMap<String, Object> selectInitialConsultDetail(DistraumaInitialConsultVO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsInitialConsultMapper.selectInitialConsultDetail(vo);
        rs.put("CSTI_CN1", ParamUtils.reverseHtmlTag((String)rs.get("CSTI_CN1")));
        rs.put("CSTI_CN2", ParamUtils.reverseHtmlTag((String)rs.get("CSTI_CN2")));
        rs.put("CSTI_CN3", ParamUtils.reverseHtmlTag((String)rs.get("CSTI_CN3")));
        rs.put("CSTI_CN4", ParamUtils.reverseHtmlTag((String)rs.get("CSTI_CN4")));
        return rs;
    }
    
    @Override
    public HashMap<String, Object> selectInitialConsultYn(DistraumaInitialConsultVO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsInitialConsultMapper.selectInitialConsultYn(vo);
        return rs;
    }


    @Override
    public void initialConsultProcess(DistraumaInitialConsultVO param) throws Exception {
        ProcType procType = ProcType.findByProcType(param.getProcType());
        DistraumaRisk2EvalCommonVO evalVo = new DistraumaRisk2EvalCommonVO();
    	HashMap<String, Object> evalRs =null;
    	
        if (ProcType.INSERT.equals(procType)) {
        	
           egovNctsInitialConsultMapper.insertInitialConsult(param); 
           egovNctsInitialConsultMapper.insertInitialConsultDetail(param);
           egovNctsInitialConsultMapper.insertInitialConsultCure(param);

           DistraumaMsfrtnRegisterVO updRegister = new DistraumaMsfrtnRegisterVO();
           	updRegister.setRegisterSeq(param.getRegisterSeq());
           	updRegister.setReleaseAt(param.getReleaseAt());
           	updRegister.setReleaseDe(param.getReleaseDe());
           	updRegister.setIsolProgAt(param.getIsolProgAt());
           	updRegister.setIsolProgDe(param.getIsolProgDe());
           	updRegister.setIsolationDetail(param.getIsolationDetail());
           	
           	updRegister.setInfectionStat(param.getInfectionStat());
           	updRegister.setInfectionStatDetail(param.getInfectionStatDetail());
           	updRegister.setConfirmDe(param.getConfirmDe());
           	updRegister.setIsolationAt(param.getIsolationAt());
           	updRegister.setIsolationDe(param.getIsolationDe());
           	updRegister.setIsolationStat(param.getIsolationStat());
           	
			egovNctsRisk2MsfrtnRegisterMapper.updateCstiRegister(updRegister);
			
			HashMap<String, Object> cstichk = egovNctsInitialConsultMapper.selectCstiChk(param);
			
			if("M".equals(param.getCstiType())) {
				DistraumaMsfrtnRegisterVO vo = new DistraumaMsfrtnRegisterVO();
	           	vo.setRegisterSeq(param.getRegisterSeq());
	           	vo.setMntrngEnd(param.getMntrngAt());
	           	vo.setCstiProgress("종결");
	           	
	           	/*if(param.getContinuAt().equals("N") && (!param.getMntrngRsAt02().equals("01"))){
	           		vo.setCstiProgress("종결");}
	           	else if(param.getContinuAt().equals("Y") && param.getMntrngRsAt02().equals("01")){
	           		vo.setCstiProgress("지속");}*/
	           	
	           	egovNctsRisk2MsfrtnRegisterMapper.updateEndRegister(vo);
			}
			else {
				DistraumaMsfrtnRegisterVO vo = new DistraumaMsfrtnRegisterVO();
				vo.setRegisterSeq(param.getRegisterSeq());
				vo.setMntrngAt(param.getMntrngAt());
				vo.setCstiResult(param.getCstiResult());
				
				if(!cstichk.get("CSTI_TYPE").equals("M")) {
					if(param.getContinuAt().equals("0") && param.getMntrngAt().equals("N"))
						vo.setCstiProgress("종결");
					else
						vo.setCstiProgress("지속");
				}
	           	egovNctsRisk2MsfrtnRegisterMapper.updateEndRegister(vo);
			}
		
           if("01".equals( param.getCstiResult()) || "01".equals(param.getMntrngRsAt03()) ){
	           	param.getMntrngAt();
	           	DistraumaRisk2RegisterEdVO edVo = new DistraumaRisk2RegisterEdVO();
	           	edVo.setRegisterSeq(param.getRegisterSeq());
	           	edVo.setConnDe(param.getCstiDe());
	           	edVo.setConnAgency(param.getSupportAgency());

	           	int cnt = egovNctsRisk2RegisterEdMapper.selectRisk2RegisterEdCnt(edVo);
	           	if(cnt<1) egovNctsRisk2RegisterEdMapper.insertRisk2RegisterEd(edVo);
           }
        }else if (ProcType.UPDATE.equals(procType)) {
    		evalVo.setCstiSeq(param.getCstiSeq());
    		evalVo.setCstiType(param.getCstiType());
    		evalVo.setDistSeq(param.getDistSeq());
    		evalVo.setRegisterNo(param.getRegisterNo());
    		evalRs = egovNctsRisk2EvalCommonMapper.selectEvalCommonResultDetail(evalVo);
			if(null == evalRs){
				egovNctsRisk2EvalCommonMapper.insertEvalCommonResult(evalVo);
				evalRs = egovNctsRisk2EvalCommonMapper.selectEvalCommonResultDetail(evalVo);
			}
    		
        	evalVo.setResultSeq(evalRs.get("RESULT_SEQ").toString());
        	evalVo.setRegisterNo(evalRs.get("REGISTER_NO").toString());
        	
			if(null!=param.getPcPtsd() && !"".equals(param.getPcPtsd())){
				evalVo.setAllMaxTotal("5");
				evalVo.setAllTotal(param.getPcPtsd());
        		evalVo.setEvalCd("216");
        		if(null!=evalRs.get("PC_PTSD") && !"".equals(evalRs.get("PC_PTSD"))){
        			evalVo.setProcType(ProcType.UPDATE.key());
            		evalVo.setScoreSeq(evalRs.get("PC_PTSD").toString());
        		}else{
        			evalVo.setProcType(ProcType.INSERT.key());
        		}
        		cstiEvalProcess(evalVo);
        	}
			if(null!=param.getPhq9() && !"".equals(param.getPhq9())){
				evalVo.setAllMaxTotal("21");
				evalVo.setAllTotal(param.getPhq9());
        		evalVo.setEvalCd("205");
        		if(null!=evalRs.get("PHQ_9") && !"".equals(evalRs.get("PHQ_9"))){
        			evalVo.setProcType(ProcType.UPDATE.key());
            		evalVo.setScoreSeq(evalRs.get("PHQ_9").toString());
        		}else{
        			evalVo.setProcType(ProcType.INSERT.key());
        		}
        		cstiEvalProcess(evalVo);
			}
			if(null!=param.getGad7() && !"".equals(param.getGad7())){
				evalVo.setAllMaxTotal("27");
				evalVo.setAllTotal(param.getGad7());
        		evalVo.setEvalCd("207");
        		if(null!=evalRs.get("GAD_7") && !"".equals(evalRs.get("GAD_7"))){
        			evalVo.setProcType(ProcType.UPDATE.key());
            		evalVo.setScoreSeq(evalRs.get("GAD_7").toString());
        		}else{
        			evalVo.setProcType(ProcType.INSERT.key());
        		}
        		cstiEvalProcess(evalVo);
			}
			if(null!=param.getPhq15() && !"".equals(param.getPhq15())){
				evalVo.setAllMaxTotal("30");
				evalVo.setAllTotal(param.getPhq15());
        		evalVo.setEvalCd("204");
        		if(null!=evalRs.get("PHQ_15") && !"".equals(evalRs.get("PHQ_15"))){
        			evalVo.setProcType(ProcType.UPDATE.key());
            		evalVo.setScoreSeq(evalRs.get("PHQ_15").toString());
        		}else{
        			evalVo.setProcType(ProcType.INSERT.key());
        		}
        		cstiEvalProcess(evalVo);
			}

        	if(null!=param.getP4() && !"".equals(param.getP4())){
        		evalVo.setEvalCn04(param.getP4());
        		evalVo.setEvalCd("206");
        		if(null!=evalRs.get("P4") && !"".equals(evalRs.get("P4"))){
        			evalVo.setProcType(ProcType.UPDATE.key());
            		evalVo.setScoreSeq(evalRs.get("P4").toString());
        		}else{
        			evalVo.setProcType(ProcType.INSERT.key());
        		}
        		cstiEvalProcess(evalVo);
        	}
            egovNctsInitialConsultMapper.updateInitialConsult(param);
            egovNctsInitialConsultMapper.updateInitialConsultDetail(param);
            egovNctsInitialConsultMapper.updateInitialConsultCure(param);


            DistraumaMsfrtnRegisterVO updRegister = new DistraumaMsfrtnRegisterVO();
           	updRegister.setRegisterSeq(param.getRegisterSeq());
           	updRegister.setReleaseAt(param.getReleaseAt());
           	updRegister.setReleaseDe(param.getReleaseDe());
           	updRegister.setIsolProgAt(param.getIsolProgAt());
           	updRegister.setIsolProgDe(param.getIsolProgDe());
           	updRegister.setIsolationDetail(param.getIsolationDetail());
           	
           	updRegister.setInfectionStat(param.getInfectionStat());
           	updRegister.setInfectionStatDetail(param.getInfectionStatDetail());
           	updRegister.setConfirmDe(param.getConfirmDe());
           	updRegister.setIsolationAt(param.getIsolationAt());
           	updRegister.setIsolationDe(param.getIsolationDe());
           	updRegister.setIsolationStat(param.getIsolationStat());
			egovNctsRisk2MsfrtnRegisterMapper.updateCstiRegister(updRegister);
			
			HashMap<String, Object> cstichk = egovNctsInitialConsultMapper.selectCstiChk(param);
			
				if("M".equals(param.getCstiType())) {
					DistraumaMsfrtnRegisterVO vo = new DistraumaMsfrtnRegisterVO();
					vo.setRegisterSeq(param.getRegisterSeq());
					vo.setMntrngEnd(param.getMntrngAt());
					
					vo.setCstiProgress("종결");
					
					/*if(cstichk.get("CSTI_SEQ").toString().equals(param.getCstiSeq())) {
						if(param.getContinuAt().equals("N") && (!param.getMntrngRsAt02().equals("01"))){
			           		vo.setCstiProgress("종결");}
			           	else if(param.getContinuAt().equals("Y") && param.getMntrngRsAt02().equals("01")){
			           		vo.setCstiProgress("지속");}
					}*/
					
					egovNctsRisk2MsfrtnRegisterMapper.updateEndRegister(vo);
				}
				else {
					DistraumaMsfrtnRegisterVO vo = new DistraumaMsfrtnRegisterVO();
					vo.setRegisterSeq(param.getRegisterSeq());
					vo.setMntrngAt(param.getMntrngAt());
					vo.setCstiResult(param.getCstiResult());
					
					if(cstichk.get("CSTI_SEQ").toString().equals(param.getCstiSeq())) {
						if(param.getContinuAt().equals("N") )
							vo.setCstiProgress("종결");
						else
							vo.setCstiProgress("지속");
					}
					egovNctsRisk2MsfrtnRegisterMapper.updateEndRegister(vo);
				}
			
            if("01".equals( param.getCstiResult()) || "01".equals(param.getMntrngRsAt03())){
            	param.getMntrngAt();
            	DistraumaRisk2RegisterEdVO edVo = new DistraumaRisk2RegisterEdVO();
            	edVo.setRegisterSeq(param.getRegisterSeq());
            	edVo.setConnDe(param.getCstiDe());
            	edVo.setConnAgency(param.getSupportAgency());
            	
            	int cnt = egovNctsRisk2RegisterEdMapper.selectRisk2RegisterEdCnt(edVo);
	           	if(cnt<1) egovNctsRisk2RegisterEdMapper.insertRisk2RegisterEd(edVo);
            }
        }else if (ProcType.DELETE.equals(procType)) {
            egovNctsInitialConsultMapper.deleteInitialConsult(param);
            egovNctsInitialConsultMapper.deleteInitialConsultDetail(param);
            egovNctsInitialConsultMapper.deleteInitialConsultCure(param);
        }else{
            throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
        }
    }
    
    
    @Override
	public void smsGuideProcess(DistraumaInitialConsultVO param) throws Exception {
    	
    	egovNctsInitialConsultMapper.insertInitialConsultRegister(param);
	}
	
    void cstiEvalProcess(DistraumaRisk2EvalCommonVO param) throws Exception {
    	ProcType procType = ProcType.findByProcType(param.getProcType());
    	if (ProcType.INSERT.equals(procType)) {
			arrfill(param);

			egovNctsRisk2EvalCommonMapper.insertEvalCommonManage(param);
			egovNctsRisk2EvalCommonMapper.insertEvalCommonScore(param);
			
			evalResult(param);
			
			egovNctsRisk2EvalCommonMapper.updateEvalCommonResult(param);
			//완료여부 체크
			egovNctsRisk2EvalCommonMapper.updateEvalCommonResultCompt(param);
 		}else if (ProcType.UPDATE.equals(procType)) {
			arrfill(param);
			egovNctsRisk2EvalCommonMapper.updateEvalCommonScore(param);
		}
    }

	public void arrfill(DistraumaRisk2EvalCommonVO param){
		LinkedList<String> list = new LinkedList<>();
		for(int i=list.size();i<50;i++){
			list.add(null);
		}
		param.setScore(list);
	}

	public void evalResult(DistraumaRisk2EvalCommonVO param){
		switch(param.getEvalCd()){
			case "200": param.setIesR(param.getScoreSeq()); break;
			case "201": param.setPss(param.getScoreSeq()); break;
			case "202": param.setMbiGs(param.getScoreSeq()); break;
			case "203": param.setSf8(param.getScoreSeq()); break;
			case "204": param.setPhq15(param.getScoreSeq()); break;
			case "205": param.setPhq9(param.getScoreSeq()); break;
			case "206": param.setP4(param.getScoreSeq()); break;
			case "207": param.setGad7(param.getScoreSeq()); break;
			case "208": param.setPg13(param.getScoreSeq()); break;
			case "209": param.setIsi(param.getScoreSeq()); break;
			case "210": param.setFtnd(param.getScoreSeq()); break;
			case "211": param.setAuditC(param.getScoreSeq()); break;
			case "212": param.setFssq(param.getScoreSeq()); break;
			case "213": param.setBreifCope(param.getScoreSeq()); break;
			case "214": param.setPtgiSf(param.getScoreSeq()); break;
			case "215": param.setMlq(param.getScoreSeq()); break;
			case "216": param.setPcPtsd(param.getScoreSeq()); break;
		}
	}

	@Override
	public List<HashMap<String, Object>> selectRisk2CurtList(PageInfoVO searchVO) throws Exception {
			int cnt = egovNctsInitialConsultMapper.selectRisk2CurtListToCnt(searchVO);
			searchVO.setTotalRecordCount(cnt);
			return egovNctsInitialConsultMapper.selectRisk2CurtList(searchVO);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRisk2CurtListExcel(PageInfoVO searchVO) throws Exception {
			return egovNctsInitialConsultMapper.selectRisk2CurtListExcel(searchVO);
	}
	
}
