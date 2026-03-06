package egovframework.ncts.stat.rcept.web;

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
import egovframework.ncts.stat.rcept.service.EgovNctsStatRceptService;
import egovframework.ncts.stat.rcept.vo.RceptVO;

@Controller
@RequestMapping(value = "/ncts/stat/rcept")
public class EgovNctsStatRceptController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStatRceptController.class);
	
	@Autowired
	private EgovNctsStatRceptService grprRceptService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="70040101", pageType=PageType.LIST)
	@RequestMapping(value = "/stRcept001.do")
	public String StRcept001(HttpServletRequest request, ModelMap model,@ModelAttribute("common") RceptVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		List<HashMap<String, Object>> stat01 = new ArrayList<HashMap<String, Object>>();
		List<HashMap<String, Object>> stat02 = new ArrayList<HashMap<String, Object>>();
		List<HashMap<String, Object>> stat03 = new ArrayList<HashMap<String, Object>>();
		HashMap<String,ArrayList<String>> year = DateUtil.yearList(20,2);
		
		CustomUser user = SessionUtil.getProperty(request);
		if("null".equals(String.valueOf(pageVO.getSearchKeyword1()))){
			//role 체크 master, system
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
				pageVO.setCenterCd(user.getCenterId());	
		}else{
			pageVO.setCenterCd(pageVO.getSearchKeyword1());
		}
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		if(! (null == pageVO.getsGubun() || "".equals(pageVO.getsGubun()) ) ){
			stat01 = grprRceptService.selectRceptStat001(pageVO);
			stat02 = grprRceptService.selectRceptStat002(pageVO);
			stat03 = grprRceptService.selectRceptStat003(pageVO);
		}
		model.addAttribute("cal", year);
		model.addAttribute("stat01", stat01);
		model.addAttribute("stat02", stat02);
		model.addAttribute("stat03", stat03);
		model.addAttribute("centerList", centerList);
		
		return "stat/rcept/stRcept001.ncts_content";
	}
	
	@PreAuth(menuCd="70040102", pageType=PageType.LIST)
	@RequestMapping(value = "/stRcept002.do")
	public String StRcept002(HttpServletRequest request, ModelMap model,@ModelAttribute("common") RceptVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
			pageVO.setCenterCd(user.getCenterId());	
		
		return "stat/rcept/stRcept002.ncts_content";
	}
	
}
