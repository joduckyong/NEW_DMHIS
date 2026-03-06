package egovframework.ncts.recvry2.itrvw.web;

import java.util.ArrayList;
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

import egovframework.com.DateUtil;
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
import egovframework.ncts.csti.common.service.EgovNctsCstiCommonService;
import egovframework.ncts.csti.common.vo.Csti01VO;
import egovframework.ncts.recvry2.common.service.EgovNctsRecvry2CommonService;
import egovframework.ncts.recvry2.regist.service.EgovNctsRecvry2RegistService;
import egovframework.ncts.recvry2.regist.vo.Recvry2RegistVO;

@Controller
@RequestMapping(value = "/ncts/recvry2/itrvw")
public class EgovNctsItrvw2Controller {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsItrvw2Controller.class);
	
	@Autowired
	private EgovNctsCstiCommonService egovNctsCstiCommonService;
	
	@Autowired
	private EgovNctsRecvry2CommonService egovNctsRecvry2CommonService;
	

	@Autowired
	private EgovNctsRecvry2RegistService egovNctsRecvry2RegistService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	
	@PreAuth(menuCd="120010101", pageType=PageType.LIST)
	@RequestMapping(value = "/itrvwList.do")
	public String itrvwList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") Csti01VO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		
		List<HashMap<String, Object>> rslist = null;
		HashMap<String, Object> rs = null; 
		HashMap<String,ArrayList<String>> year = DateUtil.yearList(20,2);
		CustomUser user = SessionUtil.getProperty(request);
		if("null".equals(String.valueOf(pageVO.getSearchKeyword2()))){
			//role 체크 master, system
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
				pageVO.setCenterCd(user.getCenterId());	
		}else{
			pageVO.setCenterCd(pageVO.getSearchKeyword2());
		}
		
			rslist = (List<HashMap<String, Object>>) egovNctsCstiCommonService.selectConsultList(pageVO);			 
			rs  = egovNctsCstiCommonService.selectCompleteAt(pageVO);	
		
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		model.addAttribute("centerList", centerList);
        model.addAttribute("rslist", rslist);
        model.addAttribute("cal", year);
        model.addAttribute("rs", rs);
		return "recvry2/itrvw/itrvwList.ncts_content";
	}
	
	
	@RequestMapping(value="/selectItrvwListDetail.do")
	public @ResponseBody HashMap<String, Object> itrvwListDetail(HttpServletRequest request, ModelMap model,@ModelAttribute Csti01VO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs = egovNctsCstiCommonService.selectItrvwListDetail(param);
            result.put("rs", rs);
			result.put("success", "success");
			
		  }catch (Exception e) {
		   LOGGER.debug(e.getMessage());
		   result.put("success", "error");
		}
		return result;
	}
	
	
	
	@PreAuth(menuCd="120010101", pageType=PageType.FORM, token=true)
	@RequestMapping(value = "/itrvwForm.do")
	public String itrvwForm(HttpServletRequest request,ModelMap model, @ModelAttribute("common") Csti01VO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO,@ModelAttribute Recvry2RegistVO param2) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		String atchFileId = "";
		ProcType procType = ProcType.findByProcType(param.getProcType());
		 CustomUser user = SessionUtil.getProperty(request);
		 param.setCenterCd(user.getCenterId());
		if(ProcType.UPDATE.equals(procType)){
			result = egovNctsCstiCommonService.selectItrvwListDetail(param);
			param.setSn(param.getSn());
			atchFileId = StringUtils.defaultIfEmpty((String) result.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", result);
		}/*else{
			result = "Y".equals(param2.getNewRegist()) ? result : egovNctsRecvry2RegistService.selectRecvry2RegistDetail2(pageVO);
			egovNctsCstiCommonService.insertCstiRegist(param);
			param.setCstiSeq(param.getCstiSeq());
			String csti_sn = egovNctsCstiCommonService.selectCstiSn(param);
			param.setSn(csti_sn);
		}*/
		StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();

		model.addAttribute("markup", markup);
		model.addAttribute("result", result);
		return "recvry2/itrvw/itrvwForm.ncts_content";
	}
	
	@AuthCheck(menuCd="120010101")
	@RequestMapping(value = "/itrvwProcess.do")
	public @ResponseBody HashMap<String, Object> itrvwProcess(final MultipartHttpServletRequest multiRequest,HttpServletRequest request,ModelMap model, @ModelAttribute Csti01VO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    CustomUser user = SessionUtil.getProperty(request);
		param.setCenterCd(user.getCenterId());
	    try {
	    
	    	if (ProcType.isFindFileUpload(param.getProcType())) {
				String atchFileId = FileUploadBuilder
						.getInstance()
						.multiRequest(multiRequest)
						.storePath("recvry2_")     // 저장위치
						.keyStr("recvry2_") // 파일명키
						.procType(ProcType.findByProcType(param.getProcType()))
						.atchFileId(param.getAtchFileId())
						.fileKey(0)
						.build();
				
				if(!"".equals(atchFileId)) param.setAtchFileId(atchFileId);
			}
	    	
	    	
	     egovNctsCstiCommonService.csti01Process(param);
	     param.setCstiSeq(param.getCstiSeq());
			String csti_sn = egovNctsCstiCommonService.selectCstiSn(param);
			param.setSn(csti_sn);
	     result.put("success", "success");
	     result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    }catch (Exception e) {
	     LOGGER.debug(e.getMessage());
	     result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }

	    return result;
	}

	@AuthCheck(menuCd="120010101")
	@RequestMapping(value = "/deleteItrvw.do")
	public @ResponseBody HashMap<String, Object> deleteItrvw(HttpServletRequest request,ModelMap model, @ModelAttribute Csti01VO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    try {

	        egovNctsCstiCommonService.csti01Process(param);

	        result.put("success", "success");
	        result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    }catch (Exception e) {
	        LOGGER.debug(e.getMessage());
	        result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }
	    return result;
	}
	
}
