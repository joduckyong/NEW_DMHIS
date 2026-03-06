package egovframework.ncts.stat.record.web;

import java.util.ArrayList;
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

import egovframework.com.DateUtil;
import egovframework.com.SessionUtil;
import egovframework.com.auth.PreAuth;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.ncts.distrauma.risk2.common.service.EgovNctsDistraumaRisk2CommonService;
import egovframework.ncts.distrauma.risk2.spt.service.EgovNctsDistraumaRisk2MsfrtnRegisterService;
import egovframework.ncts.distrauma.risk2.spt.vo.DistraumaMsfrtnRegisterVO;
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaProgressRecordService;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;
import egovframework.ncts.stat.rcept.service.EgovNctsStatRceptService;
import egovframework.ncts.stat.rcept.vo.RceptVO;
import egovframework.ncts.stat.record.service.EgovNctsStatRecordService;

@Controller
@RequestMapping(value = "/ncts/stat/record")
public class EgovNctsStatRecordController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStatRecordController.class);
	
	@Autowired
	private EgovNctsStatRceptService grprRceptService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
//	@Autowired
//	private EgovNctsDistraumaProgressRecordService egovNctsProgressRecordService;
	
	@Autowired
	private EgovNctsStatRecordService egovNctsStatRecordService;
	
	@Autowired
    private EgovNctsDistraumaRisk2MsfrtnRegisterService egovNctsRisk2MsfrtnRegisterService;
	
	@Autowired
	private EgovNctsDistraumaRisk2CommonService egovNctsRisk2CommonService;
	
	@PreAuth(menuCd="70110101", pageType=PageType.LIST)
	@RequestMapping(value = "/stRecord001.do")
	public String stRecord001(HttpServletRequest request, ModelMap model,@ModelAttribute("common") DistraumaInitialConsultVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		List<HashMap<String, Object>> rslist = null;
        HashMap<String, Object> register = null;
        List<HashMap<String, Object>> selist = null;
        
        if(!(null==pageVO.getSearchKeyword2() || "".equals(pageVO.getSearchKeyword2()))){
        	rslist=(List<HashMap<String, Object>>) egovNctsStatRecordService.selectStatRecordList(pageVO);
        	DistraumaMsfrtnRegisterVO registerVO = new DistraumaMsfrtnRegisterVO();
    		registerVO.setRegisterSeq(param.getRegisterSeq());
    		register = (HashMap<String, Object>) egovNctsRisk2MsfrtnRegisterService.selectMsfrtnRegisterDetail(registerVO);
    		
        }
        
        if(!(null==pageVO.getDistSeq() || "".equals(pageVO.getDistSeq()))){
			selist = (List<HashMap<String, Object>>) egovNctsRisk2CommonService.selectRiskDistSeList(pageVO.getDistSeq());
        }
        
        model.addAttribute("register", register);        
        model.addAttribute("rslist", rslist);
        model.addAttribute("selist", selist);
		
		return "stat/record/stRecord001.ncts_content";
	}
	
}
