package egovframework.ncts.distrauma.risk2.common.web;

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
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.SessionUtil;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.file.controller.ExcelDownloadView;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.risk.common.vo.DistraumaRiskCommonVO;
import egovframework.ncts.distrauma.risk2.common.service.EgovNctsDistraumaRisk2CommonService;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaRiskNoticeReplyVO;
import egovframework.ncts.distrauma.risk2.spt.vo.DistraumaRegisterRelVO;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

@Controller
@RequestMapping(value = "/ncts/distrauma/risk2/common")
public class EgovNctsDistraumaRisk2CommonController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaRisk2CommonController.class);
	
	@Autowired
	private EgovNctsDistraumaRisk2CommonService egovNctsRisk2CommonService;

	@Autowired
	private CommonCodeService commonCodeService;
	
	@Autowired
	private ExcelDownloadView excelDownloadView;
	
	@RequestMapping(value = "/risk2registerListPopup.do")
    public String risk2registerListPopup(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
    	//국가 트라우마센터가 아니면 재난 조회해오기 
		CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
				model.addAttribute("hnfDistDetail",egovNctsRisk2CommonService.selectRiskHnfDetail(vo));
			}
		}
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRisk2RegisterList(pageVO);
		List<HashMap<String, Object>> selist = null;
		
		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
				selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getSearchCondition1());
        }
		
		model.addAttribute("rslist", rslist);
		model.addAttribute("selist", selist);
        return "distrauma/risk2/common/risk2registerListPopup.ncts_popup";
        
    }
	
	@RequestMapping(value = "/recvry2registerListPopup.do")
    public String recvry2registerListPopup(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
    	//국가 트라우마센터가 아니면 재난 조회해오기 
		CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
				model.addAttribute("hnfDistDetail",egovNctsRisk2CommonService.selectRiskHnfDetail(vo));
			}
		}
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRecvry2RegisterList(pageVO);
		List<HashMap<String, Object>> selist = null;
		
		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
				selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getSearchCondition1());
        }
		
		model.addAttribute("rslist", rslist);
		model.addAttribute("selist", selist);
        return "distrauma/risk2/common/recvry2registerListPopup.ncts_popup";
        
    }
	
	
	
    @RequestMapping(value = "/utilNoticeReplyProcess.do")
    public @ResponseBody HashMap<String, Object> utilNoticeProcess(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaRiskNoticeReplyVO param) throws Exception{
        HashMap<String, Object> result = new HashMap<>();
        CustomUser user = SessionUtil.getProperty(request);
        
        try {
    		param.setUserId(user.getUserId());
        	egovNctsRisk2CommonService.noticeReplyProcess(param);
        	
        	List<HashMap<String, Object>> replyList = egovNctsRisk2CommonService.selectNoticeReplyList(param);
        	result.put("replyList", replyList);
            result.put("success", "success");
            result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
        }catch (Exception e) {
            LOGGER.debug(e.getMessage());
            result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
        }
    
        return result;
    }
    
    @RequestMapping(value = "/registerListPopup.do")
    public String registerListPopup(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
    	//국가 트라우마센터가 아니면 재난 조회해오기 
		CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
				model.addAttribute("hnfDistDetail",egovNctsRisk2CommonService.selectRiskHnfDetail(vo));
			}
		}
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRegisterList(pageVO);
		List<HashMap<String, Object>> selist = null;
		
		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
				selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getSearchCondition1());
        }
		
		model.addAttribute("rslist", rslist);
		model.addAttribute("selist", selist);
        return "distrauma/risk2/common/registerListPopup.ncts_popup";
        
    }
    
    @RequestMapping(value = "/registerListPopup2.do")
    public String registerListPopup2(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
    	//국가 트라우마센터가 아니면 재난 조회해오기 
		CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
				model.addAttribute("hnfDistDetail",egovNctsRisk2CommonService.selectRiskHnfDetail(vo));
			}
		}
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRegisterList2(pageVO);
		List<HashMap<String, Object>> selist = null;
		
		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
				selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getSearchCondition1());
        }
		
		model.addAttribute("rslist", rslist);
		model.addAttribute("selist", selist);
        return "distrauma/risk2/common/registerListPopup2.ncts_popup";
        
    }

    @RequestMapping(value = "/registerListPopup3.do")
    public String registerListPopup3(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
    	//국가 트라우마센터가 아니면 재난 조회해오기 
		CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
				model.addAttribute("hnfDistDetail",egovNctsRisk2CommonService.selectRiskHnfDetail(vo));
			}
		}
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRegisterList3(pageVO);
		List<HashMap<String, Object>> selist = null;
		
		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
				selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getSearchCondition1());
        }
		
		model.addAttribute("rslist", rslist);
		model.addAttribute("selist", selist);
        return "distrauma/risk2/common/registerListPopup3.ncts_popup";
        
    }
	
	@RequestMapping(value = "/selectFamilyList.do")
	public @ResponseBody HashMap<String, Object> selectEduDetail(ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			List<HashMap<String, Object>> rsList =egovNctsRisk2CommonService.selectFamilyList(pageVO);
			
			result.put("rsList", rsList);
			result.put("success", "success");
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("success", "error");
		}
		return result;
	}
    
    @RequestMapping(value = "/agencyListPopup.do")
    public String agencyListPopup(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		CustomUser user = SessionUtil.getProperty(request);
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectAgencyList(pageVO);
		
		model.addAttribute("rslist", rslist);
		
        return "distrauma/risk2/common/agencyListPopup.ncts_popup";
        
    }
    
    @RequestMapping(value = "/emcIdListPopup.do")
    public String emcIdListPopup(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
    	if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
			pageVO.setCenterCd(SessionUtil.getCenterCd(request));	
			pageVO.setTeamCd(SessionUtil.getTeamCd(request));	
		}
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectEmcList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList3();
		
		model.addAttribute("centerList", centerList);
		model.addAttribute("rslist", rslist);	
        return "distrauma/risk2/common/emcIdListPopup.ncts_popup";
    }
    
    @RequestMapping(value = "/subEmcIdListPopup.do")
    public String subEmcIdListPopup(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
    	if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
			pageVO.setCenterCd(SessionUtil.getCenterCd(request));	
			pageVO.setTeamCd(SessionUtil.getTeamCd(request));	
		}
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectEmcList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList3();
		
		model.addAttribute("centerList", centerList);
		model.addAttribute("rslist", rslist);	
        return "distrauma/risk2/common/subEmcIdListPopup.ncts_popup";
    }
    
    @RequestMapping(value = "/noticePopup03.do")
    public String noticePopup03(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
				
        return "distrauma/risk2/common/noticePopup03.ncts_popup";
        
    }
    
    
    @RequestMapping(value = "/disasterSeList.do")
    public @ResponseBody List<HashMap<String, Object>> disasterSeList(@RequestParam String distSeq) throws Exception{
    	List<HashMap<String, Object>> selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectCodeDistSeList(distSeq);
        return selist;
    }
    
	@RequestMapping(value = "/bigSmsSendPopup.do")
	public String bigSmsSendPopup(HttpServletRequest request, ModelMap model, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
    	CustomUser user = SessionUtil.getProperty(request);
    	HashMap<String, Object> result = new HashMap<>();
    	if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
			pageVO.setCenterCd(user.getCenterId());			
			pageVO.setUserId(user.getUserId());
			if(null != user.getTeamCd() && !"".equals(user.getTeamCd())) {
				pageVO.setTeamCd(user.getTeamCd());
			}
		}
		
		List<HashMap<String, Object>> rslist = null;		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
			pageVO.setDistSeq(pageVO.getSearchCondition1());
			pageVO.setRegisterNm(pageVO.getSearchKeyword2());
			rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRisk2List(pageVO);
        }	
		
		model.addAttribute("rslist", rslist);
		result.put("success", "success");
		return "distrauma/risk2/common/bigSmsSendPopup.ncts_popup";
	}
	
	@RequestMapping(value = "/saveSmsSendListProc.do")
	public @ResponseBody HashMap<String, Object> saveSmsSendListProc(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaInitialConsultVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
        CustomUser user = SessionUtil.getProperty(request);
        try {
        	egovNctsRisk2CommonService.saveSmsSendListProc(param);
            result.put("success", "success");
            result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
        }catch (Exception e) {
        	LOGGER.debug(e.getMessage());
            result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
        }
        return result;
	}
	
	@RequestMapping(value = "/importListPopup.do")
    public String importListPopup(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectCstiList(param);
		model.addAttribute("rslist", rslist);	
        return "distrauma/risk2/common/importListPopup.ncts_popup";   
    }
	
	@RequestMapping(value = "/recordRegisterListPopup.do")
    public String recordRegisterListPopup(HttpServletRequest request,ModelMap model,@ModelAttribute("common") DistraumaRegisterRelVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception{
    	//국가 트라우마센터가 아니면 재난 조회해오기 
		CustomUser user = SessionUtil.getProperty(request);
		if(!"10000000".equals(user.getCenterId()) ){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
				DistraumaRiskCommonVO vo = new DistraumaRiskCommonVO();
				vo.setUserId(user.getUserId());
				model.addAttribute("hnfDistDetail",egovNctsRisk2CommonService.selectRiskHnfDetail(vo));
			}
		}
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRisk2RegisterList(pageVO);
		List<HashMap<String, Object>> selist = null;
		
		
		if(!(null==pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1()))){
				selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getSearchCondition1());
        }
		
		model.addAttribute("rslist", rslist);
		model.addAttribute("selist", selist);
        return "distrauma/risk2/common/recordRegisterListPopup.ncts_popup";
        
    }
}
