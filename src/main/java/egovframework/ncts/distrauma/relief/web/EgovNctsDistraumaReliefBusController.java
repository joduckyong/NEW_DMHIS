package egovframework.ncts.distrauma.relief.web;

import java.io.IOException;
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
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.util.CookieGenerator;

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
import egovframework.ncts.distrauma.relief.service.EgovNctsDistraumaReliefBusService;
import egovframework.ncts.distrauma.relief.vo.ReliefBusVO;


/*
 * [마음안심버스 -> 마음안심버스 -> 마음안심버스]
 */
@Controller
@RequestMapping(value = "/ncts/distrauma/relief")
public class EgovNctsDistraumaReliefBusController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaReliefBusController.class);
	
	@Autowired
	private EgovNctsDistraumaReliefBusService egovNctsDistraumaReliefService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@Autowired
	private ExcelDownloadView excelDownloadView;
	
	@PreAuth(menuCd="170010101", pageType=PageType.LIST)
	@RequestMapping(value = "/reliefBusList.do")
	public String reliefBusList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ReliefBusVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if("null".equals(String.valueOf(pageVO.getCenterCd()))){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
				pageVO.setCenterCd(user.getCenterId());	
		}else{
			pageVO.setCenterCd(pageVO.getCenterCd());
		}
		
		if(null != user) pageVO.setUserId(user.getUserId());
		
		if(! (null == pageVO.getSearchGubun() || "".equals(pageVO.getSearchGubun()))){
			List<HashMap<String, Object>> rslist = egovNctsDistraumaReliefService.selectDistraumaReliefBusList(pageVO);
			model.addAttribute("rslist", rslist);
		}
		
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("NCTS133", commonCodeService.getCodeByGroup("NCTS133"));
		param.setMajorClassCd(pageVO.getSearchCondition1());
		codeMap.put("NCTS134", egovNctsDistraumaReliefService.selectReliefMinorClassCodeList(param));
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("centerList", centerList);
		
		return "distrauma/relief/reliefBusList.ncts_content";
	}
	
	@PreAuth(menuCd="170010101", pageType=PageType.FORM, token=true)
	@RequestMapping(value="/reliefBusForm.do")
	public String reliefBusForm(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model,@ModelAttribute("common") ReliefBusVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
			pageVO.setUserNm(user.getUserNm());
			pageVO.setCenterNm(user.getCenterNm());
		}
		
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> result = new HashMap<>();
		
		if (ProcType.UPDATE.equals(procType)) {
			result = egovNctsDistraumaReliefService.selectDistraumaReliefBusDetail(param);
			model.addAttribute("result", result);
		}
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("NCTS133", commonCodeService.getCodeByGroup("NCTS133"));
		param.setMajorClassCd((String)result.get("MAJOR_CLASS_CD"));
		codeMap.put("NCTS134", egovNctsDistraumaReliefService.selectReliefMinorClassCodeList(param));
		codeMap.put("DMH25", commonCodeService.getCodeByGroup("DMH25"));
		
		model.addAttribute("codeMap", codeMap);
		
		return "distrauma/relief/reliefBusForm.ncts_content";
	}
	
	@AuthCheck(menuCd="170010101")
	@RequestMapping(value = "/reliefBusProcess.do")
	public @ResponseBody HashMap<String, Object> reliefBusProcess(final MultipartHttpServletRequest multiRequest, HttpServletRequest request,ModelMap model, @ModelAttribute ReliefBusVO param) throws Exception{
		
		CustomUser user = SessionUtil.getProperty(request);
		param.setCenterCd(user.getCenterId());
//		if("null".equals(String.valueOf(param.getCenterCd()))){
//			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
//				param.setCenterCd(user.getCenterId());	
//		}else{
//			param.setCenterCd(param.getCenterCd());
//		}
		
		HashMap<String, Object> result = new HashMap<>();
		
		try {
			egovNctsDistraumaReliefService.distraumaReliefBusProc(param);
			
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (IOException e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}
		
		return result;
	}
	
	@AuthCheck(menuCd="170010101")
	@RequestMapping(value = "/deleteReliefBus.do")
	public @ResponseBody HashMap<String, Object> deleteReliefBus(HttpServletRequest request,ModelMap model, @ModelAttribute ReliefBusVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			egovNctsDistraumaReliefService.distraumaReliefBusProc(param);
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}
		
		return result;
	}
	
	@RequestMapping(value = "/reliefSelMinorClassCode.do")
    public @ResponseBody List<HashMap<String, Object>> reliefSelMinorClassCode(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute("common") ReliefBusVO param) throws Exception{
    	List<HashMap<String, Object>> selist = (List<HashMap<String, Object>>) egovNctsDistraumaReliefService.selectReliefMinorClassCodeList(param);
        return selist;
    }
	
	@RequestMapping(value = "/reliefBusExcelDownload.do")
	public void reliefBusExcelDownload(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("common") PageInfoVO vo) throws Exception {
		
    	HashMap<String, Object> rsMap = egovNctsDistraumaReliefService.selectReliefBusExcel(vo);
    	HashMap<String, Object> paramMap = (HashMap<String, Object>) rsMap.get("paramMap");
        String fileName = (String) rsMap.get("fileName");
         
        String templateFile = (String)  rsMap.get("templateFile");
        CookieGenerator cg = new CookieGenerator();
        cg.setCookieName("fileDownloadToken");
        cg.setCookiePath("/");
        cg.addCookie(response, "true");
         
        excelDownloadView.download(request, response, paramMap, fileName, templateFile);
	}
	
}
