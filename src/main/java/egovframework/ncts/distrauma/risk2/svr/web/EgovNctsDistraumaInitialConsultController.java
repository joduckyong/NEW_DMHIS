package egovframework.ncts.distrauma.risk2.svr.web;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.SessionUtil;
import egovframework.com.auth.AuthCheck;
import egovframework.com.auth.PreAuth;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.file.controller.ExcelDownloadView;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.distrauma.dist.dire.service.EgovNctsDistraumaDistDireService;
import egovframework.ncts.distrauma.dist.dire.vo.DistraumaDireVO;
import egovframework.ncts.distrauma.research.service.EgovNctsDistraumaResearchTrlService;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlVO;
import egovframework.ncts.distrauma.risk.common.vo.DistraumaRiskCommonVO;
import egovframework.ncts.distrauma.risk2.common.service.EgovNctsDistraumaRisk2CommonService;
import egovframework.ncts.distrauma.risk2.common.service.EgovNctsDistraumaRisk2EvalCommonService;
import egovframework.ncts.distrauma.risk2.common.service.EgovNctsDistraumaRisk2ResearchCommonService;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaRisk2EvalCommonVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaRisk2ResearchCommonVO;
import egovframework.ncts.distrauma.risk2.req.service.EgovNctsDistraumaReqAcptService;
import egovframework.ncts.distrauma.risk2.req.vo.DistraumaReqAcptVO;
import egovframework.ncts.distrauma.risk2.spt.service.EgovNctsDistraumaRisk2MsfrtnRegisterService;
import egovframework.ncts.distrauma.risk2.spt.vo.DistraumaMsfrtnRegisterVO;
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaInitialConsultService;
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaMonitoringRecordService;
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaProgressRecordService;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

@Controller
@RequestMapping(value = "/ncts/distrauma/risk2/svr")
public class EgovNctsDistraumaInitialConsultController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaInitialConsultController.class);
	
	@Autowired
	private EgovNctsDistraumaInitialConsultService egovNctsInitialConsultService;

	@Autowired
	private EgovNctsDistraumaRisk2CommonService egovNctsRisk2CommonService;   
	
	@Autowired
    private ExcelDownloadView excelDownloadView;
	
	@Autowired
    private EgovNctsDistraumaRisk2MsfrtnRegisterService egovNctsRisk2MsfrtnRegisterService;
	
	@Autowired
	private EgovNctsDistraumaDistDireService distDireService;
	
	@Autowired
	private EgovNctsDistraumaRisk2EvalCommonService egovNctsRisk2EvalCommonService;
	
	@Autowired
	private EgovNctsDistraumaProgressRecordService egovNctsProgressRecordService;
	@Autowired
	private EgovNctsDistraumaMonitoringRecordService egovNctsMonitoringRecordService;
	@Autowired
	private EgovNctsDistraumaRisk2ResearchCommonService egovNctsRisk2ResearchCommonService;
	@Autowired
	private EgovNctsDistraumaResearchTrlService egovNctsDistraumaResearchTrlService;	
	@Autowired
	private EgovNctsDistraumaReqAcptService egovNctsDistraumaReqAcptService;	
	
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	
	@PreAuth(menuCd="30120101", pageType=PageType.LIST)
    @RequestMapping(value = "/risk2CurtList.do")
    public String risk2CurtList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		List<HashMap<String, Object>> rslist = null;
		
		 if( (null == pageVO.getSearchCondition4() || "".equals(pageVO.getSearchCondition4())) && (null == pageVO.getSearchKeyword5() || "".equals(pageVO.getSearchKeyword5())) ) {
	        	CustomUser user = SessionUtil.getProperty(request);
	        	if(null != user) {
	        		pageVO.setSearchKeyword5(user.getUserNm());
	        		model.addAttribute("searchKeyword5", pageVO.getSearchKeyword5());
	        	}
	        }
		
		if(!(null==pageVO.getSearchKeyword1() || "".equals(pageVO.getSearchKeyword1()))){
		rslist=(List<HashMap<String, Object>>) egovNctsInitialConsultService.selectRisk2CurtList(pageVO);
		}
		
		model.addAttribute("rslist", rslist);
        return "distrauma/risk2/svr/risk2CurtList.ncts_content";
    }
	
	/* 엑셀다운로드 */
	@RequestMapping(value = "/selectRisk2CurtListExcel.do")
	public void selectRisk2CurtListExcel(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> paramMap = new HashMap<>();
		paramMap.put("stat01", egovNctsInitialConsultService.selectRisk2CurtListExcel(pageVO));
		String fileName = (String) pageVO.getExcelFileNm();
		String templateFile = (String)  pageVO.getExcelPageNm()+".xlsx";
		
		excelDownloadView.download(request, response, paramMap, fileName, templateFile);
	}
	
	@PreAuth(menuCd="50040101", pageType=PageType.LIST)
    @RequestMapping(value = "/initialConsultList.do")
    public String initialConsultList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
        List<HashMap<String, Object>> rslist = null;
        HashMap<String, Object> register = null;
        List<HashMap<String, Object>> selist = null;
        HashMap<String, Object> dist = null;
        HashMap<String, Object> cstiN = null;
        
        if( (null == pageVO.getSearchCondition4() || "".equals(pageVO.getSearchCondition4())) && (null == pageVO.getSearchKeyword5() || "".equals(pageVO.getSearchKeyword5())) ) {
        	CustomUser user = SessionUtil.getProperty(request);
        	if(null != user) {
        		pageVO.setSearchKeyword5(user.getUserNm());
        		model.addAttribute("searchKeyword5", pageVO.getSearchKeyword5());
        	}
        }
        
        if(!(null==pageVO.getSearchKeyword2() || "".equals(pageVO.getSearchKeyword2()))){
        	cstiN = (HashMap<String, Object>) egovNctsInitialConsultService.selectCstiNChk(param);
        	rslist=(List<HashMap<String, Object>>) egovNctsInitialConsultService.selectInitialConsultList(pageVO);
            DistraumaMsfrtnRegisterVO registerVO = new DistraumaMsfrtnRegisterVO();
    		registerVO.setRegisterSeq(param.getRegisterSeq());
    		register = (HashMap<String, Object>) egovNctsRisk2MsfrtnRegisterService.selectMsfrtnRegisterDetail(registerVO);
        }
        
        if(!(null==pageVO.getDistSeq() || "".equals(pageVO.getDistSeq()))){
        	DistraumaDireVO direVO = new DistraumaDireVO();
			direVO.setDistSeq(param.getDistSeq());
			selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getDistSeq());
			dist = (HashMap<String, Object>) distDireService.selectDireDetail(direVO);
        }
        
        model.addAttribute("register", register);        
        model.addAttribute("rslist", rslist);
        model.addAttribute("selist", selist);
        model.addAttribute("dist", dist);
        model.addAttribute("cstiN", cstiN);
        return "distrauma/risk2/svr/initialConsultList.ncts_content";
    }
	
	@PreAuth(menuCd="50040101", pageType=PageType.FORM, token=true)
    @RequestMapping(value = "/initialConsultForm.do")
    public String initialConsultForm(HttpServletRequest request, ModelMap model,@ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
			}
		}
		HashMap<String, Object> result = null;		
		HashMap<String, Object> register = null;
		HashMap<String, Object> dist = null;
		List<HashMap<String, Object>> family = null; 
		ProcType procType = ProcType.findByProcType(param.getProcType());
		if(null == param.getCstiType()) param.setCstiType("N");
		if(!(null==pageVO.getRegisterSeq() || "".equals(pageVO.getRegisterSeq()))){
			 if (ProcType.UPDATE.equals(procType)) {
				 result = (HashMap<String, Object>) egovNctsInitialConsultService.selectInitialConsultDetail(param);
			 }
			param.setRegisterSeq(pageVO.getRegisterSeq());
			DistraumaMsfrtnRegisterVO registerVO = new DistraumaMsfrtnRegisterVO();
			DistraumaDireVO direVO = new DistraumaDireVO();
			direVO.setDistSeq(param.getDistSeq());
			registerVO.setRegisterSeq(param.getRegisterSeq());
			register = (HashMap<String, Object>) egovNctsRisk2MsfrtnRegisterService.selectMsfrtnRegisterDetail(registerVO);
			dist = (HashMap<String, Object>) distDireService.selectDireDetail(direVO);
			
			//가족 리스트
			family = egovNctsRisk2CommonService.selectFamilyList(pageVO);
        }
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("SYS02", commonCodeService.getCodeByGroup("SYS02"));//성별
		codeMap.put("NCTS10", commonCodeService.getCodeByGroup("NCTS10"));//상담자
		codeMap.put("NCTS40", commonCodeService.getCodeByGroup("NCTS40"));//상담방법
		codeMap.put("NCTS02", commonCodeService.getCodeByGroup("NCTS02"));//시기단계
		codeMap.put("NCTS14", commonCodeService.getCodeByGroup("NCTS14"));//심리지원결과
		codeMap.put("NCTS47", commonCodeService.getCodeByGroup("NCTS47"));//정보제공자
		codeMap.put("NCTS70", commonCodeService.getCodeByGroup("NCTS70"));//가족형태
		codeMap.put("NCTS71", commonCodeService.getCodeByGroup("NCTS71"));//거주지 이전여부
		codeMap.put("NCTS72", commonCodeService.getCodeByGroup("NCTS72"));//경험자구분
		codeMap.put("NCTS73", commonCodeService.getCodeByGroup("NCTS73"));//치료종결 여부
		codeMap.put("NCTS85", commonCodeService.getCodeByGroup("NCTS85"));//상담자 상세
		codeMap.put("NCTS86", commonCodeService.getCodeByGroup("NCTS86"));//상담지 상세
		codeMap.put("NCTS87", commonCodeService.getCodeByGroup("NCTS87"));//의뢰경로
		
		DistraumaResearchEvlVO vo = new DistraumaResearchEvlVO();
		vo.setFrstRegisterId(user.getUserId());
		egovNctsDistraumaResearchTrlService.insertResearchEvlTempSeq(vo);
		model.addAttribute("tempSeq", vo.getTempSeq());		
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("result", result);
		model.addAttribute("register", register);
		model.addAttribute("dist", dist);
		model.addAttribute("family", family);
		
		return "distrauma/risk2/svr/initialConsultForm.ncts_content";
    }
 
	@RequestMapping(value = "/selectEvalResult.do")
    public @ResponseBody HashMap<String, Object> initialConsultDetail(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaInitialConsultVO param) throws Exception {
        HashMap<String, Object> result = new HashMap<>();
        try {
        	if(null == param.getCstiType()) param.setCstiType("N");
            HashMap<String, Object> rs = (HashMap<String, Object>) egovNctsInitialConsultService.selectInitialConsultDetail(param);

            result.put("rs", rs);
            result.put("success", "success");
        }catch (Exception e) {
            LOGGER.debug(e.getMessage());
            result.put("success", "error");
        }
    
        return result;
    }
	
	@RequestMapping(value = "/selectCnncEvlDetail.do")
	public @ResponseBody HashMap<String, Object> selectCnncEvlDetail(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaResearchEvlVO param) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs = (HashMap<String, Object>) egovNctsDistraumaResearchTrlService.selectCnncEvlDetail(param);
			
			result.put("rs", rs);
			result.put("success", "success");
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("success", "error");
		}
		
		return result;
	}

    
    
     
    @AuthCheck(menuCd="50040101")
    @RequestMapping(value = "/initialConsultProcess.do")
    public @ResponseBody HashMap<String, Object> initialConsultProcess(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaInitialConsultVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        CustomUser user = SessionUtil.getProperty(request);
        
        try {
        	if(null == param.getRoleManageYn() || !"Y".equals(param.getRoleManageYn())) {
        		DistraumaReqAcptVO vo = new DistraumaReqAcptVO();
        		vo.setRegisterNo(param.getRegisterNo());
        		vo.setDistSeq(param.getDistSeq());
        		HashMap<String, Object> rs = egovNctsDistraumaReqAcptService.selectReqAcceptSumry(vo);
        		if(null != rs && "N".equals(rs.get("REGISTER_STATE_AT"))) {
        			result.put("success", "rcept02");
        			return result;
        		}
        	}
        	
            egovNctsInitialConsultService.initialConsultProcess(param);
            
            result.put("success", "success");
            result.put("paramVO", param);
            result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
        }catch (Exception e) {
        	LOGGER.debug(e.getMessage());
            result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
        }
        
            return result;
    }
    
    @AuthCheck(menuCd="50040101")
    @RequestMapping(value = "/smsGuideProcess.do")
    public @ResponseBody HashMap<String, Object> smsGuideProcess(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaInitialConsultVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        CustomUser user = SessionUtil.getProperty(request);
        
        try {
            egovNctsInitialConsultService.smsGuideProcess(param);
            
            result.put("success", "success");
            result.put("paramVO", param);
            result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
        }catch (Exception e) {
        	LOGGER.debug(e.getMessage());
            result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
        }
        
            return result;
    }

    
    @RequestMapping(value = "/selectInitialConsultDetail.do")
    public @ResponseBody HashMap<String, Object> selectInitialConsultDetail(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaInitialConsultVO param) throws Exception{
    	 HashMap<String, Object> result = new HashMap<>();
    	 
    	 try {
 			if(null == param.getCstiType()) param.setCstiType("N");
 			
			HashMap<String, Object> rs = egovNctsInitialConsultService.selectInitialConsultDetail(param);
			result.put("rs", rs);
			result.put("success","success");
			
		} catch (Exception e) {
			LOGGER.debug(e.getMessage());
            result.put("success", "error");
		}
    	 
    	 return result;
    }
    
    @RequestMapping(value = "/selectInitialConsultYn.do")
    public @ResponseBody HashMap<String, Object> selectInitialConsultYn(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaInitialConsultVO param) throws Exception{
    	 HashMap<String, Object> result = new HashMap<>();
    	 try {
 			if(null == param.getCstiType()) param.setCstiType("N");
			HashMap<String, Object> rs = egovNctsInitialConsultService.selectInitialConsultYn(param);
			result.put("rs", rs);
			result.put("success","success");
		} catch (Exception e) {
			LOGGER.debug(e.getMessage());
            result.put("success", "error");
		}
    	 return result;
    }
    
    @AuthCheck(menuCd="50040101")
    @RequestMapping(value = "/deleteInitialConsult.do")
    public @ResponseBody HashMap<String, Object> deleteInitialConsult(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaInitialConsultVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        try {
            Boolean isUsed = true;//ConfirmUtil.confirmCreteUser(request, "NCTS_DISATER_REGISTER", "DIST_INDVD_SEQ", param.getDistIndvdSeq(), -1);
            if(!isUsed){
                result.put("msg", "삭제기간이 지났거나 본인의 글이 아닙니다.");
            }
            else{
            	if(null == param.getRoleManageYn() || !"Y".equals(param.getRoleManageYn())) {
            		DistraumaReqAcptVO vo = new DistraumaReqAcptVO();
            		vo.setRegisterNo(param.getRegisterNo());
            		vo.setDistSeq(param.getDistSeq());
            		HashMap<String, Object> rs = egovNctsDistraumaReqAcptService.selectReqAcceptSumry(vo);
            		if(null != rs && "N".equals(rs.get("REGISTER_STATE_AT"))) {
            			result.put("success", "rcept02");
            			return result;
            		}
            	}            	
            	
            egovNctsInitialConsultService.initialConsultProcess(param);

            result.put("success", "success");
            result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
            }
        }catch (Exception e) {
            LOGGER.debug(e.getMessage());
            result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
        }

        return result;
    }
    
    @RequestMapping(value = "/risk2RegisterPopup.do")
	public String risk2RegisterPopup(HttpServletRequest request, ModelMap model, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
				//model.addAttribute("hnfDistDetail",egovNctsRiskCommonService.selectRiskHnfDetail(vo));
			}
		}
		List<HashMap<String, Object>> rslist = null;		
		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
        	//rslist = (List<HashMap<String, Object>>) egovNctsMsfrtnRegisterService.selectMsfrtnRegisterList(pageVO);
        }	
		
		model.addAttribute("rslist", rslist);
		return "distrauma/risk2/common/risk2RegisterPopup.ncts_popup";
	}
    
    @RequestMapping(value = "/registerListPopup.do")
	public String registerListPopup(HttpServletRequest request, ModelMap model, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
				//model.addAttribute("hnfDistDetail",egovNctsRiskCommonService.selectRiskHnfDetail(vo));
			}
		}
		List<HashMap<String, Object>> rslist = null;		
		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
        	//rslist = (List<HashMap<String, Object>>) egovNctsMsfrtnRegisterService.selectInitialConsultList(pageVO);
        }	
		
		model.addAttribute("rslist", rslist);
		return "distrauma/risk2/common/registerListPopup.ncts_popup";
	}
	

	@RequestMapping(value = "/shrtenProcess.do")
	public @ResponseBody HashMap<String, Object> shrtenProcess(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaRisk2EvalCommonVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    try {
	    	egovNctsRisk2EvalCommonService.evalCommonProcess(param);
	    	result.put("sum", "");
		     result.put("success", "success");
		     result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    }catch (Exception e) {
	     LOGGER.debug(e.getMessage());
	     String msg = ProcessMessageSource.newInstance().getErrMsg(param.getProcType());
	     if("00".equals(e.getMessage())) msg = "총 문항수 옵션이 세팅이 되지 않았습니다.";
	     else if("01".equals(e.getMessage())) msg = "문항이 입력되지 않았습니다.";
	     else if("02".equals(e.getMessage())) msg = "총 문항수와 선택된 문항수가 다릅니다.";
	     result.put("msg", msg);
	    }

	    return result; 
	}
	
	@RequestMapping(value = "/selectRisk2ResearchEvalResult.do")
	public @ResponseBody HashMap<String, Object> selectRisk2ResearchEvalResult(ModelMap model, @ModelAttribute DistraumaRisk2ResearchCommonVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs = egovNctsRisk2ResearchCommonService.selectRisk2ResearchEvalResult(param);
			
			result.put("rs", rs);
			result.put("success", "success");
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("success", "error");
		}
		return result;
	}
}
