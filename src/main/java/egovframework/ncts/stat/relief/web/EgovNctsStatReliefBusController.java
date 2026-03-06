package egovframework.ncts.stat.relief.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.com.SessionUtil;
import egovframework.com.auth.PreAuth;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.ncts.distrauma.relief.service.EgovNctsDistraumaReliefBusService;
import egovframework.ncts.distrauma.relief.vo.ReliefBusVO;
import egovframework.ncts.stat.relief.service.EgovNctsStatReliefBusService;

@Controller
@RequestMapping(value = "/ncts/stat/relief")
public class EgovNctsStatReliefBusController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStatReliefBusController.class);
	
	@Autowired
	private EgovNctsStatReliefBusService egovNctsStatReliefBusService;
	
	@Autowired
	private EgovNctsDistraumaReliefBusService egovNctsDistraumaReliefService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="70130101", pageType=PageType.LIST)
	@RequestMapping(value = "/stReliefBus001.do")
	public String stRecvry2n001(HttpServletRequest request, ModelMap model, @ModelAttribute("common") ReliefBusVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if("null".equals(String.valueOf(pageVO.getCenterCd()))){
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
				pageVO.setCenterCd(user.getCenterId());	
		}else{
			pageVO.setCenterCd(pageVO.getCenterCd());
		}
		
		if(null != user) pageVO.setUserId(user.getUserId());
		
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("NCTS133", commonCodeService.getCodeByGroup("NCTS133"));
		param.setMajorClassCd(pageVO.getSearchCondition1());
		codeMap.put("NCTS134", egovNctsDistraumaReliefService.selectReliefMinorClassCodeList(param));
		
		if(! (null == pageVO.getSearchGubun() || "".equals(pageVO.getSearchGubun()))){
			List<HashMap<String, Object>> result = egovNctsStatReliefBusService.selectReliefBusStat001(pageVO);
			model.addAttribute("result", result);
		}
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("centerList", centerList);
		
		return "stat/relief/stReliefBus001.ncts_content";
	}
	
}
