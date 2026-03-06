package egovframework.ncts.distrauma.recvry2.progrs2.common.web;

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
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import egovframework.com.SessionUtil;
import egovframework.com.auth.AuthCheck;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.file.FileUploadBuilder;
import egovframework.com.file.FileUploadMarkupBuilder;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.ProcType;
import egovframework.ncts.distrauma.recvry2.distprgrm.service.EgovNctsDistraumaRecvry2DistPrgrmService;
import egovframework.ncts.distrauma.recvry2.distprgrm.vo.DistraumaRecvry2DistPrgrmVO;
import egovframework.ncts.distrauma.recvry2.progrs2.common.service.EgovNctsDistraumaProgrs2CommonService;
import egovframework.ncts.distrauma.recvry2.progrs2.common.vo.DistraumaProgrmAtdrnDetail02VO;
import egovframework.ncts.distrauma.recvry2.progrs2.common.vo.DistraumaProgrs02VO;
import egovframework.ncts.distrauma.risk2.req.service.EgovNctsDistraumaReqAcptService;

@Controller
@RequestMapping(value = "/ncts/distrauma/recvry2/progrs2")
public class EgovNctsDistraumaProgrs2CommonController {

	@Autowired
	private EgovNctsDistraumaProgrs2CommonService egovNctsProgrs2CommonService;

	@Autowired
    private EgovNctsDistraumaRecvry2DistPrgrmService egovNctsRecvry2PrgrmService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	@Autowired
	private EgovNctsDistraumaReqAcptService egovNctsDistraumaReqAcptService;
	
	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaProgrs2CommonController.class);
	
	@RequestMapping(value = "/progrs02.do")
	public String progrs01(HttpServletRequest request, ModelMap model, @ModelAttribute("common") DistraumaProgrs02VO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		String atchFileId = "";
		HashMap<String, Object> user = egovNctsProgrs2CommonService.selectProgrs01User(param);
		model.addAttribute("user", user);
		HashMap<String, Object> progrm =egovNctsProgrs2CommonService.selectProgrm01Detail(param);
		model.addAttribute("progrm", progrm);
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
		codeMap.put("NCTS10", commonCodeService.getCodeByGroup("NCTS10"));	//상담자
		codeMap.put("NCTS14", commonCodeService.getCodeByGroup("NCTS14"));	//종결구분
		codeMap.put("NCTS84", commonCodeService.getCodeByGroup("NCTS84"));	//상담유형
		codeMap.put("NCTS64", commonCodeService.getCodeByGroup("NCTS64"));  //의료기기
		codeMap.put("NCTS78", commonCodeService.getCodeByGroup("NCTS78"));  //상담구분
		codeMap.put("NCTS118", commonCodeService.getCodeByGroup("NCTS118"));  //입력템플릿
		model.addAttribute("codeMap", codeMap);
			    
		return "ncts/distrauma/recvry2/progrs2/common/progrs02";
	}
	
	@RequestMapping(value = "/grpProgrs02.do")
	public String Progrs01(HttpServletRequest request, ModelMap model, @ModelAttribute("common") DistraumaProgrs02VO param) throws Exception {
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
	    
		return "ncts/distrauma/recvry2/progrs2/common/grpProgrs02";
	}
	
	 @AuthCheck(menuCd="120060103")
     @RequestMapping(value = "/progrsProcess.do")
     public @ResponseBody HashMap<String, Object> progrsProcess(final MultipartHttpServletRequest multiRequest,HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaProgrs02VO param) throws Exception{
         HashMap<String, Object> result = new HashMap<>();
         CustomUser user = SessionUtil.getProperty(request);
 		  param.setCenterCd(user.getCenterId());
         try {
        	 if (ProcType.isFindFileUpload(param.getProcType())) {
 				String atchFileId = FileUploadBuilder
 						.getInstance()
 						.multiRequest(multiRequest)
 						.storePath("distraumarecvry2_")     // 저장위치
 						.keyStr("distraumarecvry2_") // 파일명키
 						.procType(ProcType.findByProcType(param.getProcType()))
 						.atchFileId(param.getAtchFileId())
 						.fileKey(0)
 						.build();
 				
 				if(!"".equals(atchFileId)) param.setAtchFileId(atchFileId);
 			}
        	 
         	if(null == param.getRoleManageYn() || !"Y".equals(param.getRoleManageYn())) {
         		DistraumaRecvry2DistPrgrmVO vo = new DistraumaRecvry2DistPrgrmVO();
         		vo.setProgrmSeq(param.getProgrmSeq());
         		HashMap<String, Object> de = egovNctsRecvry2PrgrmService.selectRegistDetail(vo);
         		if(null != de && 0 < Integer.parseInt(de.get("REGISTER_STATE_CD_CNT").toString())) { 
        			result.put("success", "rcept02");
        			return result;
        		}
        	}
        	 egovNctsProgrs2CommonService.progrs01Process(param);
             
             result.put("success", "success");
             result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
         }catch (Exception e) {
                 LOGGER.debug(e.getMessage());
                 result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
         }
         return result;
     }
	 
	 @RequestMapping(value = "/selectAtdrnDetail.do")
     public @ResponseBody HashMap<String, Object> selectAtdrnDetail(HttpServletRequest request, ModelMap model,@ModelAttribute DistraumaProgrmAtdrnDetail02VO param) throws Exception {
         HashMap<String, Object> result = new HashMap<>();
         try {
             HashMap<String, Object> rs =egovNctsProgrs2CommonService.selectAtdrnDetail01Detail(param);
             result.put("rs", rs);
             result.put("success", "success");
         }catch (Exception e) {
             LOGGER.debug(e.getMessage());
             result.put("success", "error");
         }
         return result;
     }
	 
	 @AuthCheck(menuCd="120060103")
     @RequestMapping(value = "/atdrnDetailProcess.do")
     public @ResponseBody HashMap<String, Object> atdrnDetailProcess(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaProgrmAtdrnDetail02VO param) throws Exception{
         HashMap<String, Object> result = new HashMap<>();
         try {
        	 egovNctsProgrs2CommonService.atdrnDetail01Process(param);
             
                 result.put("success", "success");
                 result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
             }catch (Exception e) {
                 LOGGER.debug(e.getMessage());
                 result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
             }
         
         return result;
     }
	 
	 @RequestMapping(value = "/progrsMntrng.do")
		public String progrsMntrng(HttpServletRequest request, ModelMap model, @ModelAttribute("common") DistraumaProgrs02VO param) throws Exception {
			ProcType procType = ProcType.findByProcType(param.getProcType());
			String atchFileId = "";
			HashMap<String, Object> user = egovNctsProgrs2CommonService.selectProgrs01User(param);
			
			HashMap<String, Object> progrm =egovNctsProgrs2CommonService.selectProgrm01Detail(param);
			model.addAttribute("progrm", progrm);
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
			
		    model.addAttribute("user", user);
		   
			return "ncts/distrauma/recvry2/progrs2/common/progrsMntrng";
		}
		
		@RequestMapping(value = "/grpProgrsMntrng.do")
		public String grpProgrsMntrng(HttpServletRequest request, ModelMap model, @ModelAttribute("common") DistraumaProgrs02VO param) throws Exception {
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
			return "ncts/distrauma/recvry2/progrs2/common/grpProgrsMntrng";
		}
}