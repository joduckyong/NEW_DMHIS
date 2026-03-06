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
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaProgressRecordService;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

@Controller
@RequestMapping(value = "/ncts/distrauma/risk2/svr")
public class EgovNctsDistraumaProgressRecordController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaProgressRecordController.class);
	
	@Autowired
	private EgovNctsDistraumaDistDireService distDireService;
	
	@Autowired
	private EgovNctsDistraumaProgressRecordService egovNctsProgressRecordService;

	@Autowired
	private EgovNctsDistraumaInitialConsultService egovNctsInitialConsultService;
	
	@Autowired
    private EgovNctsDistraumaRisk2MsfrtnRegisterService egovNctsRisk2MsfrtnRegisterService;
//	@Autowired
//    private EgovNctsMsfrtnRegisterService egovNctsMsfrtnRegisterService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@Autowired
	private EgovNctsDistraumaRisk2CommonService egovNctsRisk2CommonService;
	
	@Autowired
	private EgovNctsDistraumaResearchTrlService egovNctsDistraumaResearchTrlService;		
	
	@PreAuth(menuCd="30120102", pageType=PageType.LIST)
    @RequestMapping(value = "/progressRecordList.do")
    public String progressRecordList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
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
        	rslist=(List<HashMap<String, Object>>) egovNctsProgressRecordService.selectProgressRecordList(pageVO);
        	DistraumaMsfrtnRegisterVO registerVO = new DistraumaMsfrtnRegisterVO();
    		registerVO.setRegisterSeq(param.getRegisterSeq());
    		register = (HashMap<String, Object>) egovNctsRisk2MsfrtnRegisterService.selectMsfrtnRegisterDetail(registerVO);
    		
    		param.setSearchType("NPM");
    		rscsti = (HashMap<String, Object>) egovNctsProgressRecordService.selectCstiChk(param);
        }
        
        if(!(null==pageVO.getDistSeq() || "".equals(pageVO.getDistSeq()))){
			selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getDistSeq());
        }
        
        model.addAttribute("register", register);        
        model.addAttribute("rslist", rslist);
        model.addAttribute("selist", selist);
        model.addAttribute("rscsti", rscsti);
        return "distrauma/risk2/svr/progressRecordList.ncts_content";
    }

    @PreAuth(menuCd="30120102", pageType=PageType.FORM)
    @RequestMapping(value = "/progressRecordForm.do")
    public String progressRecordForm(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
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
                return "redirect:/ncts/distrauma/risk/svr/progressRecordList.do";
            }
            
			result = (HashMap<String, Object>) egovNctsProgressRecordService.selectProgressRecordDetail(param);
        }else{
        	// 회차 가져오기
        	result.put("CSTI_ROUND", egovNctsProgressRecordService.selectProgressRecordRound(param));
        }
        
        if(!(null==pageVO.getRegisterSeq() || "".equals(pageVO.getRegisterSeq()))){
        	//가족 리스트
        	family = egovNctsRisk2CommonService.selectFamilyList(pageVO);
        	DistraumaDireVO direVO = new DistraumaDireVO();
			direVO.setDistSeq(param.getDistSeq());
			dist = (HashMap<String, Object>) distDireService.selectDireDetail(direVO);
        }
        
        DistraumaMsfrtnRegisterVO registerVO = new DistraumaMsfrtnRegisterVO();
		registerVO.setRegisterSeq(param.getRegisterSeq());
		register = (HashMap<String, Object>) egovNctsRisk2MsfrtnRegisterService.selectMsfrtnRegisterDetail(registerVO);
        
    	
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
		CustomUser user = SessionUtil.getProperty(request);
		vo.setFrstRegisterId(user.getUserId());
		egovNctsDistraumaResearchTrlService.insertResearchEvlTempSeq(vo);
		model.addAttribute("tempSeq", vo.getTempSeq());				
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("result", result);
		model.addAttribute("register", register);
		model.addAttribute("family", family);
		model.addAttribute("dist", dist);
        
        return "distrauma/risk2/svr/progressRecordForm.ncts_content";
    }
	
    @RequestMapping(value = "/selectProgressRecordDetail.do")
    public @ResponseBody HashMap<String, Object> progressRecordDetail(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaInitialConsultVO param) throws Exception {
        HashMap<String, Object> result = new HashMap<>();
        try {
            HashMap<String, Object> rs =egovNctsProgressRecordService.selectProgressRecordDetail(param);

            result.put("rs", rs);
            result.put("success", "success");
        }catch (Exception e) {
            LOGGER.debug(e.getMessage());
            result.put("success", "error");
        }
    
        return result;
    }
    
    @RequestMapping(value = "/selectAllCstiDetail.do")
	public @ResponseBody HashMap<String, Object> selectAllCstiDetail(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaInitialConsultVO param) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs = (HashMap<String, Object>) egovNctsProgressRecordService.selectAllCstiDetail(param);
			result.put("rs", rs);
			result.put("success", "success");
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("success", "error");
		}
		return result;
	}
}
