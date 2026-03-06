package egovframework.ncts.recvry2.archive.web;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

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

import egovframework.com.SessionUtil;
import egovframework.com.auth.AuthCheck;
import egovframework.com.auth.PreAuth;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.file.FileUploadBuilder;
import egovframework.com.file.FileUploadMarkupBuilder;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.recvry2.archive.service.EgovNctsArchiveService;
import egovframework.ncts.recvry2.archive.vo.ArchiveVO;

@Controller
@RequestMapping(value = "/ncts/recvry2/archive")
public class EgovNctsArchiveController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsArchiveController.class);
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@Autowired
	private EgovNctsArchiveService egovNctsArchiveService;
	
	
	@PreAuth(menuCd="120030101", pageType=PageType.LIST)
	@RequestMapping(value = "/archiveList.do")
	public String archiveList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ArchiveVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsArchiveService.selectArchiveList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
        model.addAttribute("centerList", centerList);
        model.addAttribute("rslist", rslist);
		return "recvry2/archive/archiveList.ncts_content";
	}
	
	
	@RequestMapping(value="/selectArchiveDetail.do")
	public @ResponseBody HashMap<String, Object> archiveDetail(HttpServletRequest request, ModelMap model,@ModelAttribute ArchiveVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs = egovNctsArchiveService.selectArchiveDetail(param);
            result.put("rs", rs);
			result.put("success", "success");
			
		  }catch (Exception e) {
		   LOGGER.debug(e.getMessage());
		   result.put("success", "error");
		}
		return result;
	}
	
	
	
	@PreAuth(menuCd="120030101", pageType=PageType.FORM, token=true)
	@RequestMapping(value = "/archiveForm.do")
	public String archiveForm(ModelMap model, @ModelAttribute("common") ArchiveVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		String atchFileId = "";
		ProcType procType = ProcType.findByProcType(param.getProcType());
		
		if(ProcType.UPDATE.equals(procType)){
			result = egovNctsArchiveService.selectArchiveDetail(param);
			atchFileId = StringUtils.defaultIfEmpty((String) result.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", result);
		}
		
		HashMap<String, String> markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(false)
                .atchFileId(atchFileId)
                .fileTotal(3)
                .build_each();
		model.addAttribute("centerList", commonCodeService.getCenterList());
		model.addAttribute("markup", markup);
		model.addAttribute("result", result);
		return "recvry2/archive/archiveForm.ncts_content";
	}
	
	@AuthCheck(menuCd="120030101")
	@RequestMapping(value = "/archiveProcess.do")
	public @ResponseBody HashMap<String, Object> archiveProcess(final MultipartHttpServletRequest multiRequest,HttpServletRequest request,ModelMap model, @ModelAttribute ArchiveVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
		CustomUser user = SessionUtil.getProperty(request);
	    try {
	    
	    	if (ProcType.isFindFileUpload(param.getProcType())) {
				String atchFileId = FileUploadBuilder
						.getInstance()
						.multiRequest(multiRequest)
						.storePath("recvry2_archive")     // 저장위치
						.keyStr("recvry2_archive") // 파일명키
						.procType(ProcType.findByProcType(param.getProcType()))
						.atchFileId(param.getAtchFileId())
						.fileKey(0)
						.build_each();
				
				if(!"".equals(atchFileId)) param.setAtchFileId(atchFileId);
			}
	    	
	    	
	     egovNctsArchiveService.archiveProcess(param);

	     result.put("success", "success");
	     result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    }catch (Exception e) {
	     LOGGER.debug(e.getMessage());
	     result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }

	    return result;
	}

	@AuthCheck(menuCd="120030101")
	@RequestMapping(value = "/deleteArchive.do")
	public @ResponseBody HashMap<String, Object> deleteArchive(HttpServletRequest request,ModelMap model, @ModelAttribute ArchiveVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    try {

	        egovNctsArchiveService.archiveProcess(param);

	        result.put("success", "success");
	        result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    }catch (Exception e) {
	        LOGGER.debug(e.getMessage());
	        result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }
	    return result;
	}
	
	@PreAuth(menuCd="120030201", pageType=PageType.LIST)
	@RequestMapping(value = "/consultBodyList.do")
	public String consultBodyList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ArchiveVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsArchiveService.selectArchiveList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
        model.addAttribute("centerList", centerList);
        model.addAttribute("rslist", rslist);
		return "recvry2/archive/consultBodyList.ncts_content";
	}
	
	
	@RequestMapping(value="/selectConsultBodyDetail.do")
	public @ResponseBody HashMap<String, Object> consultBodyDetail(HttpServletRequest request, ModelMap model,@ModelAttribute ArchiveVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs = egovNctsArchiveService.selectArchiveDetail(param);
            result.put("rs", rs);
			result.put("success", "success");
			
		  }catch (Exception e) {
		   LOGGER.debug(e.getMessage());
		   result.put("success", "error");
		}
		return result;
	}
	
	
	
	@PreAuth(menuCd="120030201", pageType=PageType.FORM, token=true)
	@RequestMapping(value = "/consultBodyForm.do")
	public String consultBodyForm(ModelMap model, @ModelAttribute("common") ArchiveVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		String atchFileId = "";
		ProcType procType = ProcType.findByProcType(param.getProcType());
		
		if(ProcType.UPDATE.equals(procType)){
			result = egovNctsArchiveService.selectArchiveDetail(param);
			atchFileId = StringUtils.defaultIfEmpty((String) result.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", result);
		}
		
		HashMap<String, String> markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(false)
                .atchFileId(atchFileId)
                .fileTotal(3)
                .build_each();
		model.addAttribute("centerList", commonCodeService.getCenterList());
		model.addAttribute("markup", markup);
		model.addAttribute("result", result);
		return "recvry2/archive/consultBodyForm.ncts_content";
	}
	
	@AuthCheck(menuCd="120030201")
	@RequestMapping(value = "/consultBodyProcess.do")
	public @ResponseBody HashMap<String, Object> consultBodyProcess(final MultipartHttpServletRequest multiRequest,HttpServletRequest request,ModelMap model, @ModelAttribute ArchiveVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
		CustomUser user = SessionUtil.getProperty(request);
	    try {
	    
	    	if (ProcType.isFindFileUpload(param.getProcType())) {
				String atchFileId = FileUploadBuilder
						.getInstance()
						.multiRequest(multiRequest)
						.storePath("recvry2_archive")     // 저장위치
						.keyStr("recvry2_archive") // 파일명키
						.procType(ProcType.findByProcType(param.getProcType()))
						.atchFileId(param.getAtchFileId())
						.fileKey(0)
						.build_each();
				
				if(!"".equals(atchFileId)) param.setAtchFileId(atchFileId);
			}
	    	
	    	
	     egovNctsArchiveService.archiveProcess(param);

	     result.put("success", "success");
	     result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    }catch (Exception e) {
	     LOGGER.debug(e.getMessage());
	     result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }

	    return result;
	}

	@AuthCheck(menuCd="120030201")
	@RequestMapping(value = "/deleteConsultBody.do")
	public @ResponseBody HashMap<String, Object> deleteConsultBody(HttpServletRequest request,ModelMap model, @ModelAttribute ArchiveVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    try {

	        egovNctsArchiveService.archiveProcess(param);

	        result.put("success", "success");
	        result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    }catch (Exception e) {
	        LOGGER.debug(e.getMessage());
	        result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }
	    return result;
	}	
}
