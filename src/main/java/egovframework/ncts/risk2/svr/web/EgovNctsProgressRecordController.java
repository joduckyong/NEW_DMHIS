package egovframework.ncts.risk2.svr.web;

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
import egovframework.ncts.dist.dire.service.EgovNctsDistDireService;
import egovframework.ncts.dist.dire.vo.DireVO;
import egovframework.ncts.risk2.common.service.EgovNctsRisk2CommonService;
import egovframework.ncts.risk2.spt.service.EgovNctsRisk2MsfrtnRegisterService;
import egovframework.ncts.risk2.spt.vo.MsfrtnRegisterVO;
import egovframework.ncts.risk2.svr.service.EgovNctsInitialConsultService;
import egovframework.ncts.risk2.svr.service.EgovNctsProgressRecordService;
import egovframework.ncts.risk2.svr.vo.InitialConsultVO;

@Controller
@RequestMapping(value = "/ncts/risk2/svr")
public class EgovNctsProgressRecordController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsProgressRecordController.class);
	
	@Autowired
	private EgovNctsDistDireService distDireService;
	
	@Autowired
	private EgovNctsProgressRecordService egovNctsProgressRecordService;

	@Autowired
	private EgovNctsInitialConsultService egovNctsInitialConsultService;
	
	@Autowired
    private EgovNctsRisk2MsfrtnRegisterService egovNctsRisk2MsfrtnRegisterService;
//	@Autowired
//    private EgovNctsMsfrtnRegisterService egovNctsMsfrtnRegisterService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@Autowired
	private EgovNctsRisk2CommonService egovNctsRisk2CommonService;
	
	@PreAuth(menuCd="30110202", pageType=PageType.LIST)
    @RequestMapping(value = "/progressRecordList.do")
    public String progressRecordList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") InitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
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
            MsfrtnRegisterVO registerVO = new MsfrtnRegisterVO();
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
        return "risk2/svr/progressRecordList.ncts_content";
    }

    @PreAuth(menuCd="30110202", pageType=PageType.FORM)
    @RequestMapping(value = "/progressRecordForm.do")
    public String progressRecordForm(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute("common") InitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	HashMap<String, Object> result = new HashMap<>();
		HashMap<String, Object> register = null;
		List<HashMap<String, Object>> family = null; 
		HashMap<String, Object> dist = null;
		
        ProcType procType = ProcType.findByProcType(param.getProcType());
        if (ProcType.UPDATE.equals(procType)) {
            Boolean isUsed = true;//ConfirmUtil.confirmCreteUser(request, "NCTS_RISK_ELAPSE", "ELAPSE_SEQ", param.getElapseSeq(), -1);
            if(!isUsed){
                redirectAttributes.addFlashAttribute("common", param);
                redirectAttributes.addFlashAttribute("ErrorMsg", "수정기간이 지났거나 본인의 글이 아닙니다.");
                return "redirect:/ncts/risk/svr/progressRecordList.do";
            }
            
			result = (HashMap<String, Object>) egovNctsProgressRecordService.selectProgressRecordDetail(param);
        }else{
        	// 회차 가져오기
        	result.put("CSTI_ROUND", egovNctsProgressRecordService.selectProgressRecordRound(param));
        }
        
        if(!(null==pageVO.getRegisterSeq() || "".equals(pageVO.getRegisterSeq()))){
        	//가족 리스트
        	family = egovNctsRisk2CommonService.selectFamilyList(pageVO);
        	DireVO direVO = new DireVO();
			direVO.setDistSeq(param.getDistSeq());
			dist = (HashMap<String, Object>) distDireService.selectDireDetail(direVO);
        }
        
		MsfrtnRegisterVO registerVO = new MsfrtnRegisterVO();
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
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("result", result);
		model.addAttribute("register", register);
		model.addAttribute("family", family);
		model.addAttribute("dist", dist);
        
        return "risk2/svr/progressRecordForm.ncts_content";
    }
	
    @RequestMapping(value = "/selectProgressRecordDetail.do")
    public @ResponseBody HashMap<String, Object> progressRecordDetail(HttpServletRequest request, ModelMap model,@ModelAttribute InitialConsultVO param) throws Exception {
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
}
