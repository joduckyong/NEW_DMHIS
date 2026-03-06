package egovframework.ncts.home.forestFires.web;

import java.util.HashMap;
import java.util.List;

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

import egovframework.com.auth.AuthCheck;
import egovframework.com.auth.PreAuth;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.file.FileUploadBuilder;
import egovframework.com.file.FileUploadMarkupBuilder;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.home.common.service.EgovNctsHomeRefnceService;
import egovframework.ncts.home.common.vo.HomeRefnceVO;

@Controller
@RequestMapping(value = "/ncts/home/forestFires")
public class EgovNctsForestFiresGuideLineController {

	/* log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsForestFiresGuideLineController.class);
	
	@Autowired
	private EgovNctsHomeRefnceService egovNctsHomeRefnceService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="80130101", pageType=PageType.LIST)
	@RequestMapping(value = "/guideLineList.do")
	public String guideLineList(ModelMap model,@ModelAttribute("common") HomeRefnceVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		pageVO.setRefnceCd("0026");
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsHomeRefnceService.selectHomeRefnceList(pageVO);
		
		model.addAttribute("rslist", rslist);
		return "home/forestFires/guideLineList.ncts_content";
	}
	
	@PreAuth(menuCd="80130101", pageType=PageType.FORM)
	@RequestMapping(value = "/guideLineForm.do")
	public String guideLineForm(ModelMap model, @ModelAttribute("common") HomeRefnceVO param) throws Exception {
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
		return "home/forestFires/guideLineForm.ncts_content";
	}
	
	@RequestMapping(value = "/guideLineDetailSelect.do")
	public @ResponseBody HashMap<String, Object> guideLineDetailSelect(ModelMap model, @ModelAttribute HomeRefnceVO param) throws Exception{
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
	
	@AuthCheck(menuCd="80130101")
	@RequestMapping(value = "/guideLineProcess.do")
	public @ResponseBody HashMap<String, Object> guideLineProcess(final MultipartHttpServletRequest multiRequest,ModelMap model, @ModelAttribute HomeRefnceVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			if (ProcType.isFindFileUpload(param.getProcType())) {
				String atchFileId = FileUploadBuilder
						.getInstance()
						.multiRequest(multiRequest)
						.storePath("forestFiresGuideLine")     // 저장위치
						.keyStr("forestFiresGuideLine_") // 파일명키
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
	
	@AuthCheck(menuCd="80130101")
	@RequestMapping(value = "/deleteGuideLine.do")
	public @ResponseBody HashMap<String, Object> deleteGuideLine(ModelMap model, @ModelAttribute HomeRefnceVO param) throws Exception{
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
