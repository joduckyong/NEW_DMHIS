package egovframework.ncts.recvry2.onlinesojin.web;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.lang.StringUtils;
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

import egovframework.com.DateUtil;
import egovframework.com.SessionUtil;
import egovframework.com.auth.AuthCheck;
import egovframework.com.auth.PreAuth;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.file.FileUploadBuilder;
import egovframework.com.file.FileUploadMarkupBuilder;
import egovframework.com.file.controller.LargeExcelDownloadView;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.home.common.service.EgovNctsHomeRefnceService;
import egovframework.ncts.home.common.vo.HomeRefnceVO;
import egovframework.ncts.recvry2.onlinesojin.service.EgovNctsRecvry2OnlineSojinProgrmService;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinProgrmVO;


@Controller
@RequestMapping(value="/ncts/recvry2/onlinesojin")
public class EgovNctsRecvry2OnlineSojinProgrmController {
	
	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsRecvry2OnlineSojinProgrmController.class);
	
	@Autowired
	private EgovNctsRecvry2OnlineSojinProgrmService egovNctsRecvry2OnlineSojinProgrmService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@Autowired
	private LargeExcelDownloadView excelDownloadView;
	
	@Autowired
	private EgovNctsHomeRefnceService egovNctsHomeRefnceService;
	
	@PreAuth(menuCd="120050101", pageType=PageType.LIST)
	@RequestMapping(value="/progrmList.do")
	public String progrmList(HttpServletRequest request,ModelMap model, @ModelAttribute("common") Recvry2OnlineSojinProgrmVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		CustomUser user = SessionUtil.getProperty(request);
		if("null".equals(String.valueOf(pageVO.getCenterCd()))){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
				pageVO.setCenterCd(user.getCenterId());	
		}else{
			pageVO.setCenterCd(pageVO.getCenterCd());
		}
		
		if(null != user) pageVO.setUserId(user.getUserId());
		
		HashMap<String,ArrayList<String>> year = DateUtil.yearList(20,2);
		List<HashMap<String, Object>> rslist = egovNctsRecvry2OnlineSojinProgrmService.selectRecvry2OnlineSojinProgrmList(pageVO);
		
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("DMH23", commonCodeService.getCodeByGroup("DMH23"));
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("cal", year);
		model.addAttribute("rslist", rslist);
		model.addAttribute("centerList", centerList);
		
		return "recvry2/onlinesojin/progrmList.ncts_content";
	}
	
	@PreAuth(menuCd="120050101", pageType=PageType.FORM, token=true)
	@RequestMapping(value="/progrmForm.do")
	public String progrmForm(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model,@ModelAttribute("common") Recvry2OnlineSojinProgrmVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) model.addAttribute("userCenterCd", user.getCenterId());
		
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> result = new HashMap<>();
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		String atchFileId = "";
		
		if (ProcType.UPDATE.equals(procType)) {
			result = egovNctsRecvry2OnlineSojinProgrmService.selectRecvry2OnlineSojinProgrmDetail(param);
			atchFileId = StringUtils.defaultIfEmpty((String) result.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", result);
		}
		
		StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("DMH23", commonCodeService.getCodeByGroup("DMH23"));
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("centerList", centerList);
		model.addAttribute("markup", markup);
		
		return "recvry2/onlinesojin/progrmForm.ncts_content";
	}
	
	@RequestMapping(value = "/selectProgrmDetail.do")
	public @ResponseBody HashMap<String, Object> selectProgrmDetail(ModelMap model, @ModelAttribute Recvry2OnlineSojinProgrmVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		Recvry2OnlineSojinApplcntVO vo = new Recvry2OnlineSojinApplcntVO();
		try {
			HashMap<String, Object> rs = egovNctsRecvry2OnlineSojinProgrmService.selectRecvry2OnlineSojinProgrmDetail(param);
			vo.setProgrmSeq(param.getProgrmSeq());
			List<HashMap<String, Object>> applcntList = egovNctsRecvry2OnlineSojinProgrmService.selectRecvry2OnlineSojinApplcntList(vo);
			
			result.put("rs", rs);
			result.put("applcntList", applcntList);
			result.put("success", "success");
		}catch (IOException e) {
			LOGGER.debug(e.getMessage());
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
		}
		
		return result;
	}	
	
	@AuthCheck(menuCd="120050101")
	@RequestMapping(value = "/progrmProcess.do")
	public @ResponseBody HashMap<String, Object> progrmProcess(final MultipartHttpServletRequest multiRequest, HttpServletRequest request,ModelMap model, @ModelAttribute Recvry2OnlineSojinProgrmVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		
		try {
			if (ProcType.isFindFileUpload(param.getProcType())) {
				String atchFileId = FileUploadBuilder
						.getInstance()
						.multiRequest(multiRequest)
						.storePath("onlinesojin")     // 저장위치
						.keyStr("onlinesojin_") // 파일명키
						.procType(ProcType.findByProcType(param.getProcType()))
						.atchFileId(param.getAtchFileId())
						.fileKey(0)
						.build();
				
				if(!"".equals(atchFileId)) param.setAtchFileId(atchFileId);
			}
			
			egovNctsRecvry2OnlineSojinProgrmService.recvry2OnlineSojinProgrmProc(param);
			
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
	
	@AuthCheck(menuCd="120050101")
	@RequestMapping(value = "/deleteProgrm.do")
	public @ResponseBody HashMap<String, Object> deleteProgrm(HttpServletRequest request,ModelMap model, @ModelAttribute Recvry2OnlineSojinProgrmVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			egovNctsRecvry2OnlineSojinProgrmService.recvry2OnlineSojinProgrmProc(param);
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}
		
		return result;
	}
	
	
	
	
	
	// applcnt
	@PreAuth(menuCd="120050101", pageType=PageType.LIST)
	@RequestMapping(value = "/applcntAddPopup.do")
	public String applcntAddPopup(HttpServletRequest request, ModelMap model,@ModelAttribute("common") Recvry2OnlineSojinApplcntVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> codeMap = new HashMap<>();
		
		String atchFileId = "";
		
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> result = new HashMap<>();
		
		if (ProcType.UPDATE.equals(procType)) {
			result = egovNctsRecvry2OnlineSojinProgrmService.selectRecvry2OnlineSojinProgrmApplcntInfoDetail(param);
			atchFileId = StringUtils.defaultIfEmpty((String) result.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", result);
		}
		
		StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();
		
		codeMap.put("DMH25", commonCodeService.getCodeByGroup("DMH25")); // 지역
		codeMap.put("DMH24", commonCodeService.getCodeByGroup("DMH24")); // 직종 구분
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("markup", markup);
		
		return "recvry2/onlinesojin/applcntAddPopup.ncts_popup";
	}
	
	@AuthCheck(menuCd="120050101")
	@RequestMapping(value = "/applcntProcess.do")
	public @ResponseBody HashMap<String, Object> applcntProcess(final MultipartHttpServletRequest multiRequest, HttpServletRequest request, ModelMap model, @ModelAttribute Recvry2OnlineSojinApplcntVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) param.setCenterCd(user.getCenterId());
		
		try {
			if (ProcType.isFindFileUpload(param.getProcType())) {
				String atchFileId = FileUploadBuilder
						.getInstance()
						.multiRequest(multiRequest)
						.storePath("onlinesojin")     // 저장위치
						.keyStr("onlinesojin_") // 파일명키
						.procType(ProcType.findByProcType(param.getProcType()))
						.atchFileId(param.getAtchFileId())
						.fileKey(0)
						.build();
				
				if(!"".equals(atchFileId)) param.setAtchFileId(atchFileId);
			}
			
			egovNctsRecvry2OnlineSojinProgrmService.applcntProcess(param);
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (Exception e) {
			if("overlap".equals(e.getMessage())) result.put("msg", "중복 신청자입니다.");
			else {
				LOGGER.debug(e.getMessage());
				result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
			}
		}
		
		return result;
	}	
	
	@AuthCheck(menuCd="120050101")
	@RequestMapping(value = "/applcntStatProcess.do")
	public @ResponseBody HashMap<String, Object> applcntStatProcess(HttpServletRequest request, ModelMap model, @ModelAttribute Recvry2OnlineSojinProgrmVO progrmParam, @ModelAttribute Recvry2OnlineSojinApplcntVO applcntParam) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) applcntParam.setCenterCd(user.getCenterId());
		
		try {
			egovNctsRecvry2OnlineSojinProgrmService.applcntStatProcess(applcntParam);
			result.put("success", "success");
			//result.put("msg", ProcessMessageSource.newInstance().getMsg(applcntParam.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(applcntParam.getProcType()));
		}
		
		return result;
	}	
	
	@RequestMapping(value = "/getOnlineSojinMailList.do")
    public @ResponseBody HashMap<String, Object> getOnlineSojinMailList(HttpServletRequest request,ModelMap model, @ModelAttribute("common") Recvry2OnlineSojinProgrmVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        try {
        	egovNctsRecvry2OnlineSojinProgrmService.getOnlineSojinMailList();
            
            result.put("success", "success");
            result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
        } catch (IOException e) {
            LOGGER.debug(e.getMessage());
            result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
        } catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}

        return result;
    }	
	
	@RequestMapping(value = "/applcntList.do")
	public @ResponseBody HashMap<String, Object> applcntList(ModelMap model, @ModelAttribute Recvry2OnlineSojinApplcntVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			List<HashMap<String, Object>> rsList = egovNctsRecvry2OnlineSojinProgrmService.selectRecvry2OnlineSojinApplcntList(param);

			result.put("rsList", rsList);
			result.put("success", "success");
		}catch (IOException e) {
			LOGGER.debug(e.getMessage());
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
		}
		
		return result;
	}	

	@RequestMapping(value = "/selectRecvry2OnlineSojinApplcntExcelDownload.do")
    public void selectRecvry2OnlineSojinApplcntExcelDownload(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("common") Recvry2OnlineSojinApplcntVO param) throws Exception {
    	HashMap<String, Object> rslist = egovNctsRecvry2OnlineSojinProgrmService.selectRecvry2OnlineSojinApplcntExcelDownload(param);
        HashMap<String, Object> paramMap = (HashMap<String, Object>) rslist.get("paramMap");
        String fileName = (String) rslist.get("fileName");
        String templateFile = (String)  rslist.get("templateFile");
        
        CookieGenerator cg = new CookieGenerator();
        cg.setCookieName("fileDownloadToken");
        cg.setCookiePath("/");
        cg.addCookie(response, "true");
        
        excelDownloadView.download(request, response, paramMap, fileName, templateFile);
    }
	
	@PreAuth(menuCd="120050201", pageType=PageType.LIST)
	@RequestMapping(value = "/exhsList.do")
	public String exhsList(ModelMap model,@ModelAttribute("common") HomeRefnceVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		pageVO.setRefnceCd("0018");
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsHomeRefnceService.selectHomeRefnceList(pageVO);
		
		model.addAttribute("rslist", rslist);
		return "recvry2/onlinesojin/exhsList.ncts_content";
	}
	
	@PreAuth(menuCd="120050201", pageType=PageType.FORM)
	@RequestMapping(value = "/exhsForm.do")
	public String exhsForm(ModelMap model, @ModelAttribute("common") HomeRefnceVO param) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		
		String atchFileId = "";
		ProcType procType = ProcType.findByProcType(param.getProcType());
		if (ProcType.UPDATE.equals(procType)) {
			result=egovNctsHomeRefnceService.selectHomeRefnce(param);
			atchFileId = StringUtils.defaultIfEmpty((String) result.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", result);
		}
		
		StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();

		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("SYS01", commonCodeService.getCodeByGroup("SYS01"));
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("markup", markup);
		return "recvry2/onlinesojin/exhsForm.ncts_content";
	}
	
	@RequestMapping(value = "/exhsDetailSelect.do")
	public @ResponseBody HashMap<String, Object> exhsDetailSelect(ModelMap model, @ModelAttribute HomeRefnceVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs =egovNctsHomeRefnceService.selectHomeRefnce(param);

			result.put("rs", rs);
			result.put("success", "success");
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("success", "error");
		}
		
		return result;
	}
	
	@AuthCheck(menuCd="120050201")
	@RequestMapping(value = "/exhsProcess.do")
	public @ResponseBody HashMap<String, Object> exhsProcess(final MultipartHttpServletRequest multiRequest,ModelMap model, @ModelAttribute HomeRefnceVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			if (ProcType.isFindFileUpload(param.getProcType())) {
				String atchFileId = FileUploadBuilder
						.getInstance()
						.multiRequest(multiRequest)
						.storePath("refnce")     // 저장위치
						.keyStr("refnce_") // 파일명키
						.procType(ProcType.findByProcType(param.getProcType()))
						.atchFileId(param.getAtchFileId())
						.fileKey(0)
						.build();
				
				if(!"".equals(atchFileId)) param.setAtchFileId(atchFileId);
			}
			
			egovNctsHomeRefnceService.homeRefnce(param);
			
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}
		
		return result;
	}
	
	@AuthCheck(menuCd="120050201")
	@RequestMapping(value = "/deleteExhs.do")
	public @ResponseBody HashMap<String, Object> deleteExhs(ModelMap model, @ModelAttribute HomeRefnceVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			egovNctsHomeRefnceService.homeRefnce(param);
			
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}
		
		return result;
	}	
	
}