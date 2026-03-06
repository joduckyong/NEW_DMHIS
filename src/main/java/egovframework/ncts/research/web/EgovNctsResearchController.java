package egovframework.ncts.research.web;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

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
import org.springframework.web.util.CookieGenerator;

import egovframework.com.DateUtil;
import egovframework.com.SessionUtil;
import egovframework.com.auth.PreAuth;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.file.CompressZip;
import egovframework.com.file.controller.LargeExcelDownloadView;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.recvry2.sojinprogrs.service.EgovNctsRecvry2SojinResearchService;
import egovframework.ncts.recvry2.sojinprogrs.vo.Recvry2SojinResearchRespondVO;
import egovframework.ncts.research.service.EgovNctsResearchBatchService;
import egovframework.ncts.research.service.EgovNctsResearchService;
import egovframework.ncts.research.vo.ResearchEvalVO;
import egovframework.ncts.research.vo.ResearchRespondVO;
import egovframework.ncts.research.vo.ResearchVO;
import egovframework.ncts.risk2.svr.service.EgovNctsRisk2ResearchService;
import egovframework.ncts.risk2.svr.vo.Risk2ResearchVO;

@Controller
@RequestMapping(value = "/ncts/research")
public class EgovNctsResearchController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsResearchController.class);
	private static final String fileStorePath = EgovProperties.getProperty("Globals.fileStorePath");
	
	@Autowired
	private EgovNctsResearchService egovNctsResearchService;
	@Autowired
	private EgovNctsResearchBatchService egovNctsResearchBatchService;
	@Autowired
	private EgovNctsRisk2ResearchService egovNctsRisk2ResearchService;
	@Autowired
	private EgovNctsRecvry2SojinResearchService egovNctsRecvry2SojinResearchService;
	@Autowired
	private LargeExcelDownloadView excelDownloadView;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="140010101", pageType=PageType.LIST)
	@RequestMapping(value = "/researchList.do")
	public String researchList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		pageVO.setResearchRegistGubun("1");
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsResearchService.selectResearchList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		HashMap<String, Object> codeMap = new HashMap<>();
        codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
        codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
        model.addAttribute("RESEARCH_REGIST_GUBUN", pageVO.getResearchRegistGubun());
		model.addAttribute("rslist", rslist);
		model.addAttribute("centerList", centerList);
		model.addAttribute("codeMap", codeMap);
		//egovNctsResearchBatchService.researchBatchProcess();
		return "research/researchList.ncts_content";
	}
	
	@PreAuth(menuCd="140010201", pageType=PageType.LIST)
	@RequestMapping(value = "/researchRisk2List.do")
	public String researchRisk2List(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		pageVO.setResearchRegistGubun("2");
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsResearchService.selectResearchList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
		codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		model.addAttribute("RESEARCH_REGIST_GUBUN", pageVO.getResearchRegistGubun());
		model.addAttribute("rslist", rslist);
		model.addAttribute("centerList", centerList);
		model.addAttribute("codeMap", codeMap);
		//egovNctsResearchBatchService.researchBatchProcess();
		return "research/researchList.ncts_content";
	}
	
	@PreAuth(menuCd="140010301", pageType=PageType.LIST)
	@RequestMapping(value = "/researchRecvry2List.do")
	public String researchRecvry2List(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		pageVO.setResearchRegistGubun("3");
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsResearchService.selectResearchList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
		codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		model.addAttribute("RESEARCH_REGIST_GUBUN", pageVO.getResearchRegistGubun());
		model.addAttribute("rslist", rslist);
		model.addAttribute("centerList", centerList);
		model.addAttribute("codeMap", codeMap);
		//egovNctsResearchBatchService.researchBatchProcess();
		return "research/researchList.ncts_content";
	}
	
	@PreAuth(menuCd="140010401", pageType=PageType.LIST)
	@RequestMapping(value = "/researchEdc2List.do")
	public String researchEdc2List(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		pageVO.setResearchRegistGubun("5");
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsResearchService.selectResearchList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
		codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		model.addAttribute("RESEARCH_REGIST_GUBUN", pageVO.getResearchRegistGubun());
		model.addAttribute("rslist", rslist);
		model.addAttribute("centerList", centerList);
		model.addAttribute("codeMap", codeMap);
		//egovNctsResearchBatchService.researchBatchProcess();
		return "research/researchList.ncts_content";
	}
	
	@RequestMapping(value = "/researchDetail.do")
	public @ResponseBody HashMap<String, Object> researchDetail(HttpServletRequest request, ModelMap model, @ModelAttribute ResearchVO param, @ModelAttribute("pagination") PageInfoVO pageVO) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) param.setUserId(user.getUserId());

		try {
			HashMap<String, Object> rs =egovNctsResearchService.selectResearchDetail(param);
			result.put("rs", rs);
			result.put("success", "success");
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("success", "error");
		}
		
		return result;
	}
	
	@PreAuth(menuCd="140010101", pageType=PageType.FORM)
	@RequestMapping(value = "/researchForm.do")
	public String researchForm(HttpServletRequest request, ModelMap model, @ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		HashMap<String, Object> result = new HashMap<>();
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> codeMap = new HashMap<>();
		
		pageVO.setResearchRegistGubun("1");
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
        codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		if (ProcType.UPDATE.equals(procType)) {
			result=egovNctsResearchService.selectResearchDetail(param);
			model.addAttribute("result", result);
		} 
		
		model.addAttribute("centerList", commonCodeService.getCenterList());
		model.addAttribute("codeMap", codeMap);
		return "research/researchForm.ncts_content";
	}
	
	@PreAuth(menuCd="140010201", pageType=PageType.FORM)
	@RequestMapping(value = "/researchRisk2Form.do")
	public String researchRisk2Form(HttpServletRequest request, ModelMap model, @ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		HashMap<String, Object> result = new HashMap<>();
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> codeMap = new HashMap<>();
		
		pageVO.setResearchRegistGubun("2");
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
		codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		if (ProcType.UPDATE.equals(procType)) {
			result=egovNctsResearchService.selectResearchDetail(param);
			model.addAttribute("result", result);
		} 
		
		model.addAttribute("centerList", commonCodeService.getCenterList());
		model.addAttribute("codeMap", codeMap);
		return "research/researchForm.ncts_content";
	}
	@PreAuth(menuCd="140010301", pageType=PageType.FORM)
	@RequestMapping(value = "/researchRecvry2Form.do")
	public String researchRecvry2Form(HttpServletRequest request, ModelMap model, @ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		HashMap<String, Object> result = new HashMap<>();
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> codeMap = new HashMap<>();
		
		pageVO.setResearchRegistGubun("3");
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
		codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		if (ProcType.UPDATE.equals(procType)) {
			result=egovNctsResearchService.selectResearchDetail(param);
			model.addAttribute("result", result);
		} 
		
		model.addAttribute("centerList", commonCodeService.getCenterList());
		model.addAttribute("codeMap", codeMap);
		return "research/researchForm.ncts_content";
	}
	
	@PreAuth(menuCd="140010401", pageType=PageType.FORM)
	@RequestMapping(value = "/researchEdc2Form.do")
	public String researchEdc2Form(HttpServletRequest request, ModelMap model, @ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		HashMap<String, Object> result = new HashMap<>();
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> codeMap = new HashMap<>();
		
		pageVO.setResearchRegistGubun("5");
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
        codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		if (ProcType.UPDATE.equals(procType)) {
			result=egovNctsResearchService.selectResearchDetail(param);
			model.addAttribute("result", result);
		} 
		
		model.addAttribute("centerList", commonCodeService.getCenterList());
		model.addAttribute("codeMap", codeMap);
		return "research/researchForm.ncts_content";
	}
	
    @RequestMapping(value = "/researchProcess.do")
    public @ResponseBody HashMap<String, Object> researchProcess(HttpServletRequest request,ModelMap model, @ModelAttribute ResearchVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        
        try {
        	   egovNctsResearchService.researchProcess(param);
               result.put("success", "success");
               result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
            }catch (Exception e) {
                LOGGER.debug(e.getMessage());
                result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
            }
            return result;
    }
	
	@RequestMapping(value = "/researchRespondList.do")
	public String researchRespondList(ModelMap model, @ModelAttribute ResearchRespondVO param, @ModelAttribute("pagination") PageInfoVO pageVO) throws Exception{
		HashMap<String, Object> rs = new HashMap<>();
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsResearchService.selectResearchRespondList(pageVO);

		model.addAttribute("rslist", rslist);
		
		return "research/researchRespondList.ncts_popup";
	}
	
	@RequestMapping(value = "/researchRespondRealTimePopup.do")
    public String researchRespondRealTimePopup(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
	   List<HashMap<String, Object>> rslist = egovNctsResearchService.selectResearchRealTimeRespondList(pageVO);
	   model.addAttribute("rslist",rslist);
	   return "research/researchRespondRealTimePopup.ncts_popup";
    }
	
	@RequestMapping(value = "/researchRespondRealTimePopupDetail.do")
	public String researchRespondRealTimePopupDetail(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> hm = egovNctsResearchService.selectResearchRealTimeRespondDetail(param);
		model.addAttribute("hm", hm);
		return "research/researchRespondRealTimePopupDetail.ncts_popup";
	}
	
    @RequestMapping(value = "/researchPdfSendmail.do")
    public @ResponseBody HashMap<String, Object> researchPdfSendmail(HttpServletRequest request, HttpServletResponse response, ModelMap model, @ModelAttribute ResearchRespondVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        HashMap<String, Object> rs = new HashMap<>();
        
        if(!(null == param.getPageType() || "".equals(param.getPageType()))) {
        	if("nctsresearch".equals(param.getPageType())) rs = egovNctsResearchService.selectResearchRespondDetail(param);	
        	else if("research".equals(param.getPageType())) rs = egovNctsResearchService.selectResearchRealTimeRespondDetail(param);	
        	else if("risk2".equals(param.getPageType())) {
        		Risk2ResearchVO vo = new Risk2ResearchVO();
        		vo.setRespondSeq(param.getRespondSeq());
        		vo.setResearchRegistSeq(param.getResearchRegistSeq());
        		vo.setResearchRegistSet(param.getResearchRegistSet());
        		vo.setRegisterSeq(param.getRegisterSeq());
        		vo.setCstiSeq(param.getCstiSeq());
        		vo.setImportSn(param.getImportSn());
        		vo.setRespondEmail(param.getRespondEmail());
        		rs = egovNctsRisk2ResearchService.selectRisk2ResearchRespondDetail(vo);
        	}
        	//else if("recvry2".equals(param.getPageType())) rs = egovNctsResearchService.selectResearchRespondDetail(param);	
        	
        	rs.put("PAGE_TYPE", param.getPageType());
        }
        
        try {
        	param.setsGubun("test");
        	egovNctsResearchBatchService.researchBatchPdfDownload(param);
        	   /*if(egovNctsResearchBatchService.researchPdfSendmail(rs)){
        		   result.put("success", "success");
        		   result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
        	   }*/
        }catch (Exception e) {
                LOGGER.debug(e.getMessage());
                result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
        }
        CookieGenerator cg = new CookieGenerator();
        cg.setCookieName("fileDownloadToken");
        cg.setCookiePath("/");
        cg.addCookie(response, "true");
        
        return result;
    }
	
    @RequestMapping(value = "/respondDataCopy.do")
    public @ResponseBody HashMap<String, Object> respondDataCopy(HttpServletRequest request,ModelMap model, @ModelAttribute("common") ResearchRespondVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        CustomUser user = SessionUtil.getProperty(request);
		if(null != user) param.setLastUpdusrId(user.getUserId());
        try {
        	   egovNctsResearchService.respondDataCopy(param);
               result.put("success", "success");
               result.put("rs", param);
               result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
            }catch (Exception e) {
                LOGGER.debug(e.getMessage());
                result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
            }
            return result;
    }
    
    @RequestMapping(value = "/researchRespondEvalProc.do")
    public @ResponseBody HashMap<String, Object> researchRespondEvalProc(HttpServletRequest request,ModelMap model, @ModelAttribute ResearchRespondVO param, @ModelAttribute ResearchEvalVO param2) throws Exception{
    	HashMap<String, Object> result = new HashMap<>();
    	
    	try {
    		egovNctsResearchService.researchRespondEvalProc(param, param2);
    		result.put("success", "success");
    		result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
    	}catch (Exception e) {
    		LOGGER.debug(e.getMessage());
    		result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
    	}
    	return result;
    }
    
    @RequestMapping(value = "/researchRespondResultPopup.do")
    public String researchRespondResultPopup(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	
    	HashMap<String, Object> result = new HashMap<>();
    	
    	if("15".equals(param.getResearchRegistSet())) {
    		HashMap<String, Object> info = egovNctsResearchService.selectResearchRespondSet(param);
    		if(!info.isEmpty()) {    			
    			model.addAttribute("result", info);
    		}
    	}
    	
    	return "research/researchRespondResultPopup.ncts_popup";
    }
    
    @RequestMapping(value = "/selectResearchEvalData.do")
    public @ResponseBody HashMap<String, Object> selectResearchEvalData(HttpServletRequest request,ModelMap model, @ModelAttribute ResearchRespondVO param, @ModelAttribute ResearchEvalVO param2) throws Exception{
    	HashMap<String, Object> result = new HashMap<>();
    	HashMap<String, Object> detail = new HashMap<>();
    	HashMap<String, Object> evalResult = new HashMap<>();
    	
    	try {
    		Risk2ResearchVO risk2VO = new Risk2ResearchVO();
    		Recvry2SojinResearchRespondVO recvry2VO = new Recvry2SojinResearchRespondVO();
    		if(!(null == param.getPageType() || "".equals(param.getPageType()))) {
    			if("risk2".equals(param.getPageType())) {
        			risk2VO.setResearchRegistSeq(param.getResearchRegistSeq());
        			risk2VO.setResearchRegistSet(param.getResearchRegistSet());
        			risk2VO.setRespondSeq(param.getRespondSeq());
        			risk2VO.setEvalGubun(param.getEvalGubun());
        			risk2VO.setCstiSeq(param.getCstiSeq());
        			risk2VO.setImportSn(param.getImportSn());
        			risk2VO.setRegisterSeq(param.getRegisterSeq());
        		}
    			else if("recvry2".equals(param.getPageType())) {
        			recvry2VO.setResearchRegistSeq(param.getResearchRegistSeq());
        			recvry2VO.setResearchRegistSet(param.getResearchRegistSet());
        			recvry2VO.setRespondSeq(param.getRespondSeq());
        			recvry2VO.setEvalGubun(param.getEvalGubun());
        			recvry2VO.setProgrmSeq(param.getProgrmSeq());
        			recvry2VO.setImportSn(param.getImportSn());
        			recvry2VO.setProgrmGubun(param.getProgrmGubun());
        			recvry2VO.setCenterCd(param.getCenterCd());
    			}
    		}
    		
    		/*if(null != param.getEvalGubun() && "EVAL_RESULT".equals(param.getEvalGubun())) {
    			if("nctsresearch".equals(param.getPageType())) detail = egovNctsResearchService.selectResearchRespondDetail(param);
        		else if("research".equals(param.getPageType())) detail = egovNctsResearchService.selectResearchRealTimeRespondDetail(param);
        		else if("risk2".equals(param.getPageType())) detail = egovNctsRisk2ResearchService.selectRisk2ResearchRespondDetail(risk2VO);
        		else if("recvry2".equals(param.getPageType())) detail = egovNctsRecvry2SojinResearchService.selectRecvry2ResearchRespondDetail(recvry2VO);
    			result.put("detail", detail);
    			
    			String evalGb[] = {"PC-PTSD", "PHQ-15", "PHQ-9", "GAD-7", "P4", "MBI-GS"};
    			
    	    	for(String evalGubun : evalGb) {
    	    		param.setEvalGubun(evalGubun);
    	    		risk2VO.setEvalGubun(evalGubun);
    				recvry2VO.setEvalGubun(evalGubun);
    	    		String evalStr = evalGubun.replace("-", "");
	    			if("nctsresearch".equals(param.getPageType())) evalResult = egovNctsResearchService.selectResearchRespondEvalDetail(param);
	        		else if("research".equals(param.getPageType())) evalResult = egovNctsResearchService.selectResearchRealTimeRespondEvalDetail(param);
	        		else if("risk2".equals(param.getPageType())) evalResult = egovNctsRisk2ResearchService.selectRisk2ResearchRespondEvalDetail(risk2VO);
	        		else if("recvry2".equals(param.getPageType())) evalResult = egovNctsRecvry2SojinResearchService.selectRecvry2ResearchRespondEvalDetail(recvry2VO);
	    			result.put(evalStr, evalResult);
    	    	}    			
    		} else {*/
    			if("nctsresearch".equals(param.getPageType())) evalResult = egovNctsResearchService.selectResearchRespondEvalDetail(param);
    			else if("research".equals(param.getPageType())) evalResult = egovNctsResearchService.selectResearchRealTimeRespondEvalDetail(param);
    			else if("risk2".equals(param.getPageType())) evalResult = egovNctsRisk2ResearchService.selectRisk2ResearchRespondEvalDetail(risk2VO);
    			else if("recvry2".equals(param.getPageType())) evalResult = egovNctsRecvry2SojinResearchService.selectRecvry2ResearchRespondEvalDetail(recvry2VO);
    			result.put("evalResult", evalResult);
    		//}
    		
    		result.put("success", "success");
    		result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
    	}catch (Exception e) {
    		LOGGER.debug(e.getMessage());
    		result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
    	}
    	return result;
    }    
    
    @RequestMapping(value = "/researchStress.do")
    public String researchStress(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchStress";
    }
    @RequestMapping(value = "/researchVas.do")
    public String researchVas(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchVas";
    }
    @RequestMapping(value = "/researchPcPtsd.do")
    public String researchPcPtsd(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchPcPtsd";
    }
    @RequestMapping(value = "/researchPhq15.do")
    public String researchPhq15(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchPhq15";
    }
    @RequestMapping(value = "/researchPhq9.do")
    public String researchPhq9(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchPhq9";
    }
    @RequestMapping(value = "/researchGad7.do")
    public String researchGad7(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchGad7";
    }
    @RequestMapping(value = "/researchP4.do")
    public String researchP4(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchP4";
    }
    @RequestMapping(value = "/researchMbiGs.do")
    public String researchMbiGs(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchMbiGs";
    }
    @RequestMapping(value = "/researchCries.do")
    public String researchCries(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchCries";
    }
    @RequestMapping(value = "/researchCesDc.do")
    public String researchCesDc(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchCesDc";
    }
    @RequestMapping(value = "/researchSrahp.do")
    public String researchSrahp(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchSrahp";
    }
    @RequestMapping(value = "/researchKMaia.do")
    public String researchKMaia(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	return "/ncts/research/eval/researchKMaia";
    }
    @RequestMapping(value = "/researchEvalResult.do")
    public String researchEvalResult(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchRespondVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	HashMap<String, Object> detail = new HashMap<>();
    	HashMap<String, Object> evalResult = new HashMap<>();
    	
		Risk2ResearchVO risk2VO = new Risk2ResearchVO();
		Recvry2SojinResearchRespondVO recvry2VO = new Recvry2SojinResearchRespondVO();
		if(!(null == param.getPageType() || "".equals(param.getPageType()))) {
			if("risk2".equals(param.getPageType())) {
    			risk2VO.setResearchRegistSeq(param.getResearchRegistSeq());
    			risk2VO.setResearchRegistSet(param.getResearchRegistSet());
    			risk2VO.setRespondSeq(param.getRespondSeq());
    			risk2VO.setEvalGubun(param.getEvalGubun());
    			risk2VO.setCstiSeq(param.getCstiSeq());
    			risk2VO.setImportSn(param.getImportSn());
    			risk2VO.setRegisterSeq(param.getRegisterSeq());
    		}
			else if("recvry2".equals(param.getPageType())) {
    			recvry2VO.setResearchRegistSeq(param.getResearchRegistSeq());
    			recvry2VO.setResearchRegistSet(param.getResearchRegistSet());
    			recvry2VO.setRespondSeq(param.getRespondSeq());
    			recvry2VO.setEvalGubun(param.getEvalGubun());
    			recvry2VO.setProgrmSeq(param.getProgrmSeq());
    			recvry2VO.setImportSn(param.getImportSn());
    			recvry2VO.setProgrmGubun(param.getProgrmGubun());
    			recvry2VO.setCenterCd(param.getCenterCd());
			}
		}    	
		
		if("nctsresearch".equals(param.getPageType())) detail = egovNctsResearchService.selectResearchRespondDetail(param);
		else if("research".equals(param.getPageType())) detail = egovNctsResearchService.selectResearchRealTimeRespondDetail(param);
		else if("risk2".equals(param.getPageType())) detail = egovNctsRisk2ResearchService.selectRisk2ResearchRespondDetail(risk2VO);
		else if("recvry2".equals(param.getPageType())) detail = egovNctsRecvry2SojinResearchService.selectRecvry2ResearchRespondDetail(recvry2VO);
		model.addAttribute("detail", detail);
		
		String evalGb[] = {"PC-PTSD", "PHQ-15", "PHQ-9", "GAD-7", "P4", "MBI-GS", "CRIES", "CES-DC", "SRAHP", "K-MAIA"};
		
    	for(String evalGubun : evalGb) {
    		param.setEvalGubun(evalGubun);
    		risk2VO.setEvalGubun(evalGubun);
    		recvry2VO.setEvalGubun(evalGubun);
    		String evalStr = evalGubun.replace("-", "");
			if("nctsresearch".equals(param.getPageType())) evalResult = egovNctsResearchService.selectResearchRespondEvalDetail(param);
    		else if("research".equals(param.getPageType())) evalResult = egovNctsResearchService.selectResearchRealTimeRespondEvalDetail(param);
    		else if("risk2".equals(param.getPageType())) evalResult = egovNctsRisk2ResearchService.selectRisk2ResearchRespondEvalDetail(risk2VO);
    		else if("recvry2".equals(param.getPageType())) evalResult = egovNctsRecvry2SojinResearchService.selectRecvry2ResearchRespondEvalDetail(recvry2VO);
			model.addAttribute(evalStr, evalResult);
    	}  		
    	
    	return "/ncts/research/eval/researchEvalResult";
    }
    
	@RequestMapping(value = "/researchCodingbookExcelDownload.do")
	public void researchCodingbookExcelDownload(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("common") ResearchVO param, PageInfoVO pageVo) throws Exception {
		HashMap<String, Object> paramMap = new HashMap<>();
		String headerName = "";
		HashMap<String, Object> columnList = new HashMap<>();
		
        CustomUser user = SessionUtil.getProperty(request);
		if(null != user) param.setUserId(user.getUserId());
		
		if(!(null == param.getResearchRegistSet() || "".equals(param.getResearchRegistSet()))) {
			String oriSet = param.getResearchRegistSet();
			String[] researchRegistSets = oriSet.split(",");
			
			for(int i=0; i<researchRegistSets.length; i++) {
				param.setResearchRegistSet(researchRegistSets[i]);
				columnList = egovNctsResearchService.selectResearchCodingBookInfo(param);
				paramMap.put("headerName"+i, headerName);
				paramMap.put("name"+i, (String) columnList.get("COLUMN_LIST"));				
				paramMap.put("rslist"+i, egovNctsResearchService.selectResearchCodingBook(param));
				
				if(1 < researchRegistSets.length && i == researchRegistSets.length-1) param.setResearchRegistSet("recvry");
			}			
			
			String templateFile = "researchCodingBookList_"+ param.getResearchRegistSet() +".xlsx";
			String fileName = pageVo.getExcelPageNm();
			
			CookieGenerator cg = new CookieGenerator();
			cg.setCookieName("fileDownloadToken");
			cg.setCookiePath("/");
			cg.addCookie(response, "true");
			
			excelDownloadView.download(request, response, paramMap, fileName, templateFile);
		}
	}
	@RequestMapping(value = "/researchCodingbookExcelZipDownload.do")
	public void researchCodingbookExcelZipDownload(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("common") ResearchVO param, PageInfoVO pageVo) throws Exception {
  		HashMap<String, Object> paramMap = new HashMap<>();
		
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) param.setUserId(user.getUserId());
		
		if(null != param.getResearchRegistSeqs()) {
			HashMap<String, Object> columnList = new HashMap<>();
			HashMap<String, Object> rs = new HashMap<>();
			String headerName = "";
			String savePath = fileStorePath + "research_codingbook/" + DateUtil.getDate() + "_" + param.getUserId() + "/";
			int i = 0;
			ResearchVO vo = new ResearchVO();
			
			for(String seq : param.getResearchRegistSeqs()) {
				if(null != seq && !"".equals(seq)) {
					vo.setResearchRegistSeq(seq);
					rs = egovNctsResearchService.selectResearchDetail(vo);
					vo.setResearchRegistSet(rs.get("RESEARCH_REGIST_SET").toString());
					columnList = egovNctsResearchService.selectResearchCodingBookInfo(vo);	
					paramMap.put("headerName"+i, headerName);
					paramMap.put("name"+i, (String) columnList.get("COLUMN_LIST"));				
					paramMap.put("rslist"+i, egovNctsResearchService.selectResearchCodingBook(vo));
					String templateFile = "researchCodingBookList_"+ vo.getResearchRegistSet() +".xlsx";
					String fileName = rs.get("RESEARCH_REGIST_TITLE").toString() + "_데이터_" + DateUtil.getDay() + ".xlsx";
					excelDownloadView.serverSave(request, response, paramMap, fileName, templateFile, savePath);
				}
			}
			// zip생성
			String zipFileName = DateUtil.getDay() + "_" + param.getUserId() + ".zip";
			try {
				CompressZip.compressSave(savePath, savePath, zipFileName, response);
				CookieGenerator cg = new CookieGenerator();
				cg.setCookieName("fileDownloadToken");
				cg.setCookiePath("/");
				cg.addCookie(response, "true");
				CompressZip.zipDownload(response, savePath, zipFileName);
			} catch (Throwable e) {
				LOGGER.debug(e.getMessage());
			} 
		}
	}
	
	@RequestMapping(value = "/researchGroupDownload.do")
	public void researchGroupDownload(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("common") ResearchVO param, PageInfoVO pageVo) throws Exception {
		HashMap<String, Object> paramMap = new HashMap<>();
		HashMap<String, Object> columnList = new HashMap<>();
		HashMap<String, Object> rs = new HashMap<>();
		
        CustomUser user = SessionUtil.getProperty(request);
		if(null != user) param.setUserId(user.getUserId());
		
		param.setList(Arrays.asList(param.getResearchRegistSeqs()));
		List<HashMap<String, Object>> mainList = egovNctsResearchService.selectGroupDownMainList(param);
		String headerName0 = "글 제목,평가지 종류,기간,참여인원";
		String name0 = "RESEARCH_REGIST_TITLE,RESEARCH_REGIST_SET_NM,RESEARCH_REGIST_DE,RESEARCH_REGIST_NMPR";
		paramMap.put("headerName0", headerName0);
		paramMap.put("name0", name0);
		paramMap.put("rslist0", mainList);
		
		pageVo.setRecordCountPerPage(99999);
		
		ResearchVO vo = new ResearchVO();
		
		int cnt = 1;
		for(HashMap<String, Object> map : mainList) {
			String researchRegistSeq = String.valueOf(map.get("RESEARCH_REGIST_SEQ"));
			
			String headerName = "";
			
			vo.setResearchRegistSeq(researchRegistSeq);
			rs = egovNctsResearchService.selectResearchDetail(vo);
			vo.setResearchRegistSet(rs.get("RESEARCH_REGIST_SET").toString());
			columnList = egovNctsResearchService.selectResearchCodingBookInfo(vo);	
			String detailTemplateFile = "researchCodingBookList_"+ vo.getResearchRegistSet() +".xlsx";
			Map<String, String> headerMap = excelDownloadView.getExcelHeaderName(request, response, detailTemplateFile);
			if(!headerMap.isEmpty()) {
				headerName = headerMap.get("header0");
			}
			paramMap.put("rslist"+cnt, egovNctsResearchService.selectResearchCodingBook(vo));
			paramMap.put("headerName"+cnt, headerName);
			paramMap.put("name"+cnt, (String) columnList.get("COLUMN_LIST"));
			
			cnt++;
			
		}
		
		//그리드 데이터 
/*		int cnt = 1;
		for(HashMap<String, Object> map : mainList) {
			String researchRegistSeq = String.valueOf(map.get("RESEARCH_REGIST_SEQ"));
			String researchRegistSet = String.valueOf(map.get("RESEARCH_REGIST_SET"));
			String researchRegistTitle = String.valueOf(map.get("RESEARCH_REGIST_TITLE"));
			String researchRegistSetNm = String.valueOf(map.get("RESEARCH_REGIST_SET_NM"));
			
			pageVo.setResearchRegistSeq(researchRegistSeq);
			pageVo.setResearchRegistSet(researchRegistSet);
			List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsResearchService.selectResearchRespondList(pageVo);
			paramMap.put("rslist"+cnt, rslist);
			
			for(HashMap<String, Object> respondMap : rslist) {
				respondMap.put("RESEARCH_REGIST_TITLE", researchRegistTitle);
				respondMap.put("RESEARCH_REGIST_SET_NM", researchRegistSetNm);
			}
			
			String headerName = "";
			String name = "";
			if("7".equals(researchRegistSet) || "9".equals(researchRegistSet) || "18".equals(researchRegistSet)) {
				if("7".equals(researchRegistSet) || "9".equals(researchRegistSet)) {
					headerName = "글 제목,평가지 종류,일시,성별,평가참여일";
				}else {
					headerName = "글 제목,평가지 종류,일시,성별,프로그램 참여일";
				}
				name="RESEARCH_REGIST_TITLE,RESEARCH_REGIST_SET_NM,RESPOND_PROGRM_DE,RESPOND_GENDER,FRST_REGIST_PNTTM_FORMAT";
			}else if("20".equals(researchRegistSet)) {
				headerName = "글 제목,평가지 종류,이름,연락처,일시";
				name="RESEARCH_REGIST_TITLE,RESEARCH_REGIST_SET_NM,RESPOND_NAME,RESPOND_HP,RESPOND_PROGRM_DE";
			}else if("21".equals(researchRegistSet)) {
				headerName = "글 제목,평가지 종류,성별,일시";
				name="RESEARCH_REGIST_TITLE,RESEARCH_REGIST_SET_NM,RESPOND_GENDER,RESPOND_PROGRM_DE";
			}else if("29".equals(researchRegistSet)) {
				headerName = "글 제목,평가지 종류,일시";
				name="RESEARCH_REGIST_TITLE,RESEARCH_REGIST_SET_NM,RESPOND_PROGRM_DE";
			}else if("30".equals(researchRegistSet)) {
				headerName = "글 제목,평가지 종류,일시";
				name="RESEARCH_REGIST_TITLE,RESEARCH_REGIST_SET_NM,RESPOND_PROGRM_DE";
			}else if("15".equals(researchRegistSet)) {
				for(HashMap<String, Object> respondMap : rslist) {
					String targetSeq = String.valueOf(respondMap.get("TARGET_SEQ"));
					String newTargetSeq = (!"".equals(targetSeq) && targetSeq != null) ? "Y" : "N";
					respondMap.put("NEW_TARGET_SEQ", newTargetSeq);
				}
				headerName = "글 제목,평가지 종류,보호자 이름,아동∙청소년 이름,관계,보호자 연락처,설문지 수령 연락처,평가 참여일,문자 대상자";
				name="RESEARCH_REGIST_TITLE,RESEARCH_REGIST_SET_NM,PRTCTOR_NAME,CY_NAME,CY_RELATE_NM,PRTCTOR_HP,RESPOND_HP,FRST_REGIST_PNTTM_FORMAT,NEW_TARGET_SEQ";
			}else {
				for(HashMap<String, Object> respondMap : rslist) {
					String targetSeq = String.valueOf(respondMap.get("TARGET_SEQ"));
					String newTargetSeq = (!"".equals(targetSeq) && targetSeq != null) ? "Y" : "N";
					respondMap.put("NEW_TARGET_SEQ", newTargetSeq);
					
					String sendStatus = String.valueOf(respondMap.get("SEND_STATUS"));
					String respondMailAt = String.valueOf(respondMap.get("RESPOND_MAIL_AT"));
					String newRespondMailAt = (!"".equals(sendStatus) && sendStatus != null) ? "Y("+sendStatus+")" : respondMailAt;
					respondMap.put("NEW_RESPOND_MAIL_AT", newRespondMailAt);
				}
				
				headerName = "글 제목,평가지 종류,이름,연락처,생년월일,이메일,평가 참여일,문자 대상자,메일 발송 여부";
				name="RESEARCH_REGIST_TITLE,RESEARCH_REGIST_SET_NM,RESPOND_NAME,RESPOND_HP,RESPOND_YMD_FORMAT,RESPOND_EMAIL,FRST_REGIST_PNTTM_FORMAT,NEW_TARGET_SEQ,RESPOND_MAIL_AT";
			}
			
			paramMap.put("headerName"+cnt, headerName);
			paramMap.put("name"+cnt, name);
			
			cnt++;
		}*/
		
		paramMap.put("size", cnt);	//메인 sheet + 상세 sheet 개수
		
		String templateFile = "researchGroupList.xlsx";
		String fileName = pageVo.getExcelPageNm();
		
		CookieGenerator cg = new CookieGenerator();
		cg.setCookieName("fileDownloadToken");
		cg.setCookiePath("/");
		cg.addCookie(response, "true");
		
		excelDownloadView.groupDownload(request, response, paramMap, fileName, templateFile);
	}
	
	@RequestMapping(value = "/researchBatchTest.do")
    public @ResponseBody HashMap<String, Object> researchBatchTest(HttpServletRequest request,ModelMap model, @ModelAttribute("common") ResearchRespondVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        CustomUser user = SessionUtil.getProperty(request);
        try {
        	if(null != user) {
        		if("master".equals(user.getUserId())) {
        			param.setsGubun("test");
        			egovNctsResearchBatchService.researchBatchPdfDownload(param);
        			result.put("success", "success");
        		}		
        	}
            result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
        }catch (Exception e) {
	        LOGGER.debug(e.getMessage());
	        result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
        }
            return result;
    }
    
}
