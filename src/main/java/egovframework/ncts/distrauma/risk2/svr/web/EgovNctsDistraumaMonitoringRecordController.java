package egovframework.ncts.distrauma.risk2.svr.web;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import egovframework.com.SessionUtil;
import egovframework.com.auth.PreAuth;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.distrauma.dist.dire.service.EgovNctsDistraumaDistDireService;
import egovframework.ncts.distrauma.dist.dire.vo.DistraumaDireVO;
import egovframework.ncts.distrauma.research.service.EgovNctsDistraumaResearchTrlService;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlVO;
import egovframework.ncts.distrauma.risk2.common.service.EgovNctsDistraumaRisk2CommonService;
import egovframework.ncts.distrauma.risk2.spt.service.EgovNctsDistraumaRisk2MsfrtnRegisterService;
import egovframework.ncts.distrauma.risk2.spt.vo.DistraumaMsfrtnRegisterVO;
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaInitialConsultService;
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaMonitoringRecordService;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

@Controller
@RequestMapping(value = "/ncts/distrauma/risk2/svr")
public class EgovNctsDistraumaMonitoringRecordController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaMonitoringRecordController.class);
	

	@Autowired
	private EgovNctsDistraumaMonitoringRecordService egovNctsMonitoringRecordService;

	@Autowired
	private EgovNctsDistraumaInitialConsultService egovNctsInitialConsultService;
	
	@Autowired
	private EgovNctsDistraumaDistDireService distDireService;
	
	@Autowired
    private EgovNctsDistraumaRisk2MsfrtnRegisterService egovNctsRisk2MsfrtnRegisterService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@Autowired
	private EgovNctsDistraumaRisk2CommonService egovNctsRisk2CommonService;
	
	@Autowired
	private EgovNctsDistraumaResearchTrlService egovNctsDistraumaResearchTrlService;		
	
	@PreAuth(menuCd="30120103", pageType=PageType.LIST)
    @RequestMapping(value = "/monitoringRecordList.do")
    public String monitoringRecordList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
        List<HashMap<String, Object>> rslist = null;
        HashMap<String, Object> register = null;
        List<HashMap<String, Object>> selist = null;
        HashMap<String, Object> rscsti = null;
        
        if( (null == pageVO.getSearchCondition4() || "".equals(pageVO.getSearchCondition4())) && (null == pageVO.getSearchKeyword5() || "".equals(pageVO.getSearchKeyword5())) ) {
        	CustomUser user = SessionUtil.getProperty(request);
        	if(null != user) {
        		pageVO.setSearchKeyword5(user.getUserNm());
        		model.addAttribute("searchKeyword5", pageVO.getSearchKeyword5());
        	}
        }
        
        if(!(null==pageVO.getSearchKeyword2() || "".equals(pageVO.getSearchKeyword2()))){
        	rslist=(List<HashMap<String, Object>>) egovNctsMonitoringRecordService.selectMonitoringRecordList(pageVO);
        	
        	DistraumaMsfrtnRegisterVO registerVO = new DistraumaMsfrtnRegisterVO();
        	registerVO.setRegisterSeq(param.getRegisterSeq());
        	register = (HashMap<String, Object>) egovNctsRisk2MsfrtnRegisterService.selectMsfrtnRegisterDetail(registerVO);
        	
        	if(!rslist.isEmpty()) {
        		param.setSearchType("M");
        		System.out.println("111111111111111");
        		rscsti = (HashMap<String, Object>) egovNctsMonitoringRecordService.selectCstiChk(param);
        	} else {
        		param.setSearchType("NPM");
        		System.out.println("22222222222222222");
        		rscsti = (HashMap<String, Object>) egovNctsMonitoringRecordService.selectCstiChk(param);
        	}
        }
        
        if(!(null==pageVO.getDistSeq() || "".equals(pageVO.getDistSeq()))){
			selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getDistSeq());
        }
        
        model.addAttribute("register", register);
        model.addAttribute("rslist", rslist);
        model.addAttribute("selist", selist);
        model.addAttribute("rscsti", rscsti);
        return "distrauma/risk2/svr/monitoringRecordList.ncts_content";
    }

    @PreAuth(menuCd="30120103", pageType=PageType.FORM)
    @RequestMapping(value = "/monitoringRecordForm.do")
    public String monitoringRecordForm(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	HashMap<String, Object> result = new HashMap<>();
		HashMap<String, Object> register = null;
		List<HashMap<String, Object>> family = null; 
		HashMap<String, Object> dist = null;
		
        ProcType procType = ProcType.findByProcType(param.getProcType());
        if (ProcType.UPDATE.equals(procType)) {
            Boolean isUsed = true;
            if(!isUsed){
                redirectAttributes.addFlashAttribute("common", param);
                redirectAttributes.addFlashAttribute("ErrorMsg", "수정기간이 지났거나 본인의 글이 아닙니다.");
                return "redirect:/ncts/distrauma/risk/svr/monitoringRecordList.do";
            }
            
			result = (HashMap<String, Object>) egovNctsMonitoringRecordService.selectMonitoringRecordDetail(param);
        }
        
        if(!(null==pageVO.getRegisterSeq() || "".equals(pageVO.getRegisterSeq()))){
        	DistraumaDireVO direVO = new DistraumaDireVO();
        	direVO.setDistSeq(param.getDistSeq());
        	dist = (HashMap<String, Object>) distDireService.selectDireDetail(direVO);
        	family = egovNctsRisk2CommonService.selectFamilyList(pageVO);
        }
        
		DistraumaMsfrtnRegisterVO registerVO = new DistraumaMsfrtnRegisterVO();
		registerVO.setRegisterSeq(param.getRegisterSeq());
		register = (HashMap<String, Object>) egovNctsRisk2MsfrtnRegisterService.selectMsfrtnRegisterDetail(registerVO);
        
    	
    	HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("SYS02", commonCodeService.getCodeByGroup("SYS02"));//성별
		codeMap.put("NCTS10", commonCodeService.getCodeByGroup("NCTS10"));//상담자
		codeMap.put("NCTS02", commonCodeService.getCodeByGroup("NCTS02"));//시기단계
		codeMap.put("NCTS14", commonCodeService.getCodeByGroup("NCTS14"));//심리지원결과
		codeMap.put("NCTS40", commonCodeService.getCodeByGroup("NCTS40"));//지속상담동의
		codeMap.put("NCTS47", commonCodeService.getCodeByGroup("NCTS47"));//정보제공자
		codeMap.put("NCTS70", commonCodeService.getCodeByGroup("NCTS70"));//가족형태
		codeMap.put("NCTS71", commonCodeService.getCodeByGroup("NCTS71"));//거주지 이전여부
		codeMap.put("NCTS72", commonCodeService.getCodeByGroup("NCTS72"));//경험자구분
		codeMap.put("NCTS73", commonCodeService.getCodeByGroup("NCTS73"));//치료종결 여부
		codeMap.put("DIST08", commonCodeService.getCodeByGroup("DIST08"));//모니터링방법
		codeMap.put("NCTS85", commonCodeService.getCodeByGroup("NCTS85"));//상담자 상세
		codeMap.put("NCTS86", commonCodeService.getCodeByGroup("NCTS86"));//상담지 상세
		codeMap.put("NCTS87", commonCodeService.getCodeByGroup("NCTS87"));//의뢰경로
		
		DistraumaResearchEvlVO vo = new DistraumaResearchEvlVO();
		CustomUser user = SessionUtil.getProperty(request);
		vo.setFrstRegisterId(user.getUserId());
		egovNctsDistraumaResearchTrlService.insertResearchEvlTempSeq(vo);
		model.addAttribute("tempSeq", vo.getTempSeq());				
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("result", result);
		model.addAttribute("dist", dist);
		model.addAttribute("register", register);
		model.addAttribute("family", family);
        
        return "distrauma/risk2/svr/monitoringRecordForm.ncts_content";
    }
	
    @RequestMapping(value = "/selectMonitoringRecordDetail.do")
    public @ResponseBody HashMap<String, Object> monitoringRecordDetail(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaInitialConsultVO param) throws Exception {
        HashMap<String, Object> result = new HashMap<>();
        try {
            HashMap<String, Object> rs =egovNctsMonitoringRecordService.selectMonitoringRecordDetail(param);

            result.put("rs", rs);
            result.put("success", "success");
        }catch (Exception e) {
            LOGGER.debug(e.getMessage());
            result.put("success", "error");
        }
    
        return result;
    }
	
    @RequestMapping(value = "/mntrngTypeDupChk.do")
    public @ResponseBody HashMap<String, Object> mntrngTypeDupChk(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaInitialConsultVO param) throws Exception {
        HashMap<String, Object> result = new HashMap<>();
        try {
            HashMap<String, Object> rs =egovNctsMonitoringRecordService.mntrngTypeDupChk(param);
            if(null!=rs) result.put("success", "success");
            else result.put("success", "fail");
        }catch (Exception e) {
            LOGGER.debug(e.getMessage());
            result.put("success", "error");
        }
    
        return result;
    }
	
	
}
