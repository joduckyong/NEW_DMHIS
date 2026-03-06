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
import egovframework.ncts.dist.dire.vo.DireVO;
import egovframework.ncts.home.common.service.EgovNctsHomeRefnceService;
import egovframework.ncts.home.common.vo.HomeRefnceVO;
import egovframework.ncts.recvry2.onlinesojin.service.EgovNctsRecvry2OnlineSojinProgrmService;
import egovframework.ncts.recvry2.onlinesojin.service.EgovNctsRecvry2OnlineSojinRecordService;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinProgrmVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordVO;


@Controller
@RequestMapping(value="/ncts/recvry2/onlinesojin")
public class EgovNctsRecvry2OnlineSojinRecordController {
	
	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsRecvry2OnlineSojinProgrmController.class);
	
	@Autowired
	private EgovNctsRecvry2OnlineSojinProgrmService egovNctsRecvry2OnlineSojinProgrmService;
	
	@Autowired
	private EgovNctsRecvry2OnlineSojinRecordService egovNctsRecvry2OnlineSojinRecordService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="120050401", pageType=PageType.LIST)
	@RequestMapping(value="/recordList.do")
	public String recordList(HttpServletRequest request,ModelMap model, @ModelAttribute("common") Recvry2OnlineSojinRecordVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		CustomUser user = SessionUtil.getProperty(request);
		if("null".equals(String.valueOf(pageVO.getCenterCd()))){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
				pageVO.setCenterCd(user.getCenterId());	
		}else{
			pageVO.setCenterCd(pageVO.getCenterCd());
		}
		
		if(null != user) pageVO.setUserId(user.getUserId());
		
		HashMap<String,ArrayList<String>> year = DateUtil.yearList(20,2);
		List<HashMap<String, Object>> rslist = egovNctsRecvry2OnlineSojinRecordService.selectRecvry2OnlineSojinRecordList(pageVO);
		
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		model.addAttribute("cal", year);
		model.addAttribute("rslist", rslist);
		model.addAttribute("centerList", centerList);
		
		return "recvry2/onlinesojin/recordList.ncts_content";
	}
	
	@PreAuth(menuCd="120050401", pageType=PageType.FORM, token=true)
	@RequestMapping(value="/recordForm.do")
	public String recordForm(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model,@ModelAttribute("common") Recvry2OnlineSojinRecordVO param,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> result = new HashMap<>();
		HashMap<String, Object> progrmResult = new HashMap<>();
		
		String atchFileId = "";
		
		if (ProcType.UPDATE.equals(procType)) {
			result = egovNctsRecvry2OnlineSojinRecordService.selectRecvry2OnlineSojinRecordDetail(param);
			
			Recvry2OnlineSojinProgrmVO progrmVO = new Recvry2OnlineSojinProgrmVO();
			progrmVO.setProgrmSeq(Long.toString((Long)result.get("PROGRM_SEQ")));
			progrmResult = egovNctsRecvry2OnlineSojinProgrmService.selectRecvry2OnlineSojinProgrmDetail(progrmVO);
			atchFileId = StringUtils.defaultIfEmpty((String) result.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", result);
			model.addAttribute("progrmResult", progrmResult);
		}
		
		StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("NCTS119", commonCodeService.getCodeByGroup("NCTS119"));
		param.setRecordLargeCd((String)result.get("RECORD_LARGE_CD"));
		codeMap.put("NCTS120", egovNctsRecvry2OnlineSojinRecordService.selectSojinMiddleCodeList(param));
		codeMap.put("NCTS121", commonCodeService.getCodeByGroup("NCTS121"));
		codeMap.put("NCTS122", commonCodeService.getCodeByGroup("NCTS122"));
		codeMap.put("NCTS123", commonCodeService.getCodeByGroup("NCTS123"));
		codeMap.put("NCTS124", commonCodeService.getCodeByGroup("NCTS124"));
		codeMap.put("NCTS125", commonCodeService.getCodeByGroup("NCTS125"));
		codeMap.put("NCTS126", commonCodeService.getCodeByGroup("NCTS126"));
		codeMap.put("NCTS127", commonCodeService.getCodeByGroup("NCTS127"));
		codeMap.put("NCTS128", commonCodeService.getCodeByGroup("NCTS128"));
		codeMap.put("NCTS129", commonCodeService.getCodeByGroup("NCTS129"));
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("markup", markup);
		
		return "recvry2/onlinesojin/recordForm.ncts_content";
	}
	
	@RequestMapping(value = "/selectRecvry2OnlineSojinRecordApplcntStat.do")
	public @ResponseBody HashMap<String, Object> selectRecordDetail(ModelMap model, @ModelAttribute Recvry2OnlineSojinRecordVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs = egovNctsRecvry2OnlineSojinRecordService.selectRecvry2OnlineSojinRecordApplcntStat(param);
			
			result.put("rs", rs);
			result.put("success", "success");
		}catch (IOException e) {
			LOGGER.debug(e.getMessage());
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
		}
		
		return result;
	}
	
	@RequestMapping(value = "/selectRecvry2OnlineSojinRecordApplcntList.do")
    public @ResponseBody HashMap<String, Object> selectRecvry2OnlineSojinRecordApplcntList(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("common") Recvry2OnlineSojinApplcntVO param, @ModelAttribute Recvry2OnlineSojinRecordApplcntVO recordApplcntVO) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		ProcType procType = ProcType.findByProcType(param.getProcType());
		List<HashMap<String, Object>> resultApplcnt = new ArrayList<HashMap<String, Object>>();
		if (ProcType.UPDATE.equals(procType)) {
			resultApplcnt = egovNctsRecvry2OnlineSojinRecordService.selectRecvry2OnlineSojinRecordApplcntDetail(recordApplcntVO);
		}
		
		List<HashMap<String, Object>> rslist = egovNctsRecvry2OnlineSojinRecordService.selectRecvry2OnlineSojinRecordApplcntList(param);
		
		result.put("rslist", rslist);
		result.put("resultApplcnt", resultApplcnt);
		
		
		return result;
    }
	
	@AuthCheck(menuCd="120050401")
	@RequestMapping(value = "/recordProcess.do")
	public @ResponseBody HashMap<String, Object> recordProcess(final MultipartHttpServletRequest multiRequest, HttpServletRequest request,ModelMap model, @ModelAttribute Recvry2OnlineSojinRecordVO param, @ModelAttribute Recvry2OnlineSojinRecordApplcntVO recordApplcntVO) throws Exception{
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
			
			egovNctsRecvry2OnlineSojinRecordService.recvry2OnlineSojinRecordProc(param, recordApplcntVO);
			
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
	
	@AuthCheck(menuCd="120050401")
	@RequestMapping(value = "/deleteRecord.do")
	public @ResponseBody HashMap<String, Object> deleteProgrm(HttpServletRequest request,ModelMap model, @ModelAttribute Recvry2OnlineSojinRecordVO param, @ModelAttribute Recvry2OnlineSojinRecordApplcntVO recordApplcntVO) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			egovNctsRecvry2OnlineSojinRecordService.recvry2OnlineSojinRecordProc(param, recordApplcntVO);
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}
		
		return result;
	}
	
	@RequestMapping(value = "/recordSelSojinMiddleCode.do")
    public @ResponseBody List<HashMap<String, Object>> recordSelSojinMiddleCode(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute("common") Recvry2OnlineSojinRecordVO param) throws Exception{
    	List<HashMap<String, Object>> selist = (List<HashMap<String, Object>>) egovNctsRecvry2OnlineSojinRecordService.selectSojinMiddleCodeList(param);
        return selist;
    }
	
}