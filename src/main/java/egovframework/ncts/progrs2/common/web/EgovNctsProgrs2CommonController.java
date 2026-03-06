package egovframework.ncts.progrs2.common.web;

import java.util.HashMap;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.lang.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.com.file.FileUploadMarkupBuilder;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.ProcType;
import egovframework.ncts.progrs2.common.service.EgovNctsProgrs2CommonService;
import egovframework.ncts.progrs2.common.vo.Progrs02VO;
import egovframework.ncts.recvry2.prgrm.service.EgovNctsRecvry2PrgrmService;

@Controller
@RequestMapping(value = "/ncts/progrs2")
public class EgovNctsProgrs2CommonController {


	@Autowired
	private EgovNctsProgrs2CommonService egovNctsProgrs2CommonService;

	@Autowired
    private EgovNctsRecvry2PrgrmService egovNctsRecvry2PrgrmService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsProgrs2CommonController.class);
	
	@RequestMapping(value = "/progrs02.do")
	public String progrs01(HttpServletRequest request, ModelMap model, @ModelAttribute("common") Progrs02VO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		String atchFileId = "";
		HashMap<String, Object> user = egovNctsProgrs2CommonService.selectProgrs01User(param);
		if(ProcType.INSERT.equals(procType)){
		HashMap<String, Object> progrm =egovNctsProgrs2CommonService.selectProgrm01Detail(param);
		model.addAttribute("progrm", progrm);
		}else if (ProcType.UPDATE.equals(procType)) {
			HashMap<String, Object> rs = egovNctsProgrs2CommonService.selectProgrs01Detail(param);
			atchFileId = StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", rs);
		}
	    
	    StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();
		
		model.addAttribute("markup", markup);
	    
	    HashMap<String, Object> codeMap = new HashMap<>();

		codeMap.put("NCTS09", commonCodeService.getCodeByGroup("NCTS09"));	//프로그램 구분
		codeMap.put("NCTS10", commonCodeService.getCodeByGroup("NCTS10"));	//상담자
		codeMap.put("NCTS14", commonCodeService.getCodeByGroup("NCTS14"));	//종결구분
		codeMap.put("NCTS84", commonCodeService.getCodeByGroup("NCTS84"));	//상담유형
		codeMap.put("NCTS64", commonCodeService.getCodeByGroup("NCTS64"));  //의료기기
		codeMap.put("NCTS78", commonCodeService.getCodeByGroup("NCTS78"));  //상담구분
		model.addAttribute("codeMap", codeMap);
		
	    model.addAttribute("user", user);
	    
		return "ncts/progrs2/common/progrs02";
	}
	
	@RequestMapping(value = "/grpProgrs02.do")
	public String Progrs01(HttpServletRequest request, ModelMap model, @ModelAttribute("common") Progrs02VO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		String atchFileId = "";
		HashMap<String, Object> progrm = egovNctsProgrs2CommonService.selectProgrm01Detail(param);
	    if (ProcType.UPDATE.equals(procType)) {
			HashMap<String, Object> rs = egovNctsProgrs2CommonService.selectProgrs01Detail(param);
			atchFileId = StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", rs);
		}
	    
	    StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();
		
		model.addAttribute("markup", markup);
	    
	    HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("NCTS09", commonCodeService.getCodeByGroup("NCTS09"));	//프로그램 구분
		codeMap.put("NCTS10", commonCodeService.getCodeByGroup("NCTS10"));	//상담자
		codeMap.put("NCTS14", commonCodeService.getCodeByGroup("NCTS14"));	//종결구분
		codeMap.put("NCTS84", commonCodeService.getCodeByGroup("NCTS84"));	//상담유형
		codeMap.put("NCTS64", commonCodeService.getCodeByGroup("NCTS64"));  //의료기기
		codeMap.put("NCTS78", commonCodeService.getCodeByGroup("NCTS78"));  //상담구분
		model.addAttribute("codeMap", codeMap);
		
	    model.addAttribute("progrm", progrm);
	    
		return "ncts/progrs2/common/grpProgrs02";
	}
	
	@RequestMapping(value = "/progrsMntrng.do")
	public String progrsMntrng(HttpServletRequest request, ModelMap model, @ModelAttribute("common") Progrs02VO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		String atchFileId = "";
		HashMap<String, Object> user = egovNctsProgrs2CommonService.selectProgrs01User(param);
		if(ProcType.INSERT.equals(procType)){
		HashMap<String, Object> progrm =egovNctsProgrs2CommonService.selectProgrm01Detail(param);
		model.addAttribute("progrm", progrm);
		}else if (ProcType.UPDATE.equals(procType)) {
			HashMap<String, Object> rs = egovNctsProgrs2CommonService.selectProgrs01Detail(param);
			atchFileId = StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", rs);
		}
	    
	    StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();
		
		model.addAttribute("markup", markup);
	    
	    HashMap<String, Object> codeMap = new HashMap<>();

		codeMap.put("NCTS09", commonCodeService.getCodeByGroup("NCTS09"));	//프로그램 구분
		codeMap.put("NCTS10", commonCodeService.getCodeByGroup("NCTS10"));	//상담자
		codeMap.put("NCTS14", commonCodeService.getCodeByGroup("NCTS14"));	//종결구분
		codeMap.put("NCTS84", commonCodeService.getCodeByGroup("NCTS84"));	//상담유형
		codeMap.put("NCTS64", commonCodeService.getCodeByGroup("NCTS64"));  //의료기기
		codeMap.put("NCTS78", commonCodeService.getCodeByGroup("NCTS78"));  //상담구분
		model.addAttribute("codeMap", codeMap);
		
	    model.addAttribute("user", user);
	    
		return "ncts/progrs2/common/progrsMntrng";
	}
	
	@RequestMapping(value = "/grpProgrsMntrng.do")
	public String grpProgrsMntrng(HttpServletRequest request, ModelMap model, @ModelAttribute("common") Progrs02VO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		String atchFileId = "";
		HashMap<String, Object> progrm = egovNctsProgrs2CommonService.selectProgrm01Detail(param);
	    if (ProcType.UPDATE.equals(procType)) {
			HashMap<String, Object> rs = egovNctsProgrs2CommonService.selectProgrs01Detail(param);
			atchFileId = StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), "");
			model.addAttribute("result", rs);
		}
	    
	    StringBuffer markup = FileUploadMarkupBuilder.newInstance()
                .fileDownYn(true)
                .btnYn(true)
                .atchFileId(atchFileId)
                .fileTotal(5)
                .build();
		
		model.addAttribute("markup", markup);
	    
	    HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("NCTS09", commonCodeService.getCodeByGroup("NCTS09"));	//프로그램 구분
		codeMap.put("NCTS10", commonCodeService.getCodeByGroup("NCTS10"));	//상담자
		codeMap.put("NCTS14", commonCodeService.getCodeByGroup("NCTS14"));	//종결구분
		codeMap.put("NCTS84", commonCodeService.getCodeByGroup("NCTS84"));	//상담유형
		codeMap.put("NCTS64", commonCodeService.getCodeByGroup("NCTS64"));  //의료기기
		codeMap.put("NCTS78", commonCodeService.getCodeByGroup("NCTS78"));  //상담구분
		model.addAttribute("codeMap", codeMap);
		
	    model.addAttribute("progrm", progrm);
	    
		return "ncts/progrs2/common/grpProgrsMntrng";
	}
}