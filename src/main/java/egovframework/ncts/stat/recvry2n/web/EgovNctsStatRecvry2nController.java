package egovframework.ncts.stat.recvry2n.web;

import java.util.ArrayList;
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

import egovframework.com.DateUtil;
import egovframework.com.SessionUtil;
import egovframework.com.auth.PreAuth;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.ncts.recvry2.onlinesojin.service.EgovNctsRecvry2OnlineSojinRecordService;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordVO;
import egovframework.ncts.recvry2.regist.vo.Recvry2RegistVO;
import egovframework.ncts.stat.recvry2.service.EgovNctsStatRecvry2Service;
import egovframework.ncts.stat.recvry2.vo.Recvry2VO;
import egovframework.ncts.stat.recvry2n.service.EgovNctsStatRecvry2nService;
import egovframework.ncts.stat.recvry2n.vo.Recvry2nVO;

@Controller
@RequestMapping(value = "/ncts/stat/recvry2n")
public class EgovNctsStatRecvry2nController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStatRecvry2nController.class);
	
	@Autowired
	private EgovNctsStatRecvry2nService grprRecvry2nService;
	
	@Autowired
	private EgovNctsRecvry2OnlineSojinRecordService egovNctsRecvry2OnlineSojinRecordService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="70120101", pageType=PageType.LIST)
	@RequestMapping(value = "/stRecvry2n001.do")
	public String stRecvry2n001(HttpServletRequest request, ModelMap model, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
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
		List<HashMap<String, Object>> ncts124 = commonCodeService.getCodeByGroup("NCTS124");
		List<HashMap<String, Object>> dmh24 = commonCodeService.getCodeByGroup("DMH24");
		codeMap.put("NCTS119", commonCodeService.getCodeByGroup("NCTS119"));
		Recvry2OnlineSojinRecordVO recordVO = new Recvry2OnlineSojinRecordVO();
		recordVO.setRecordLargeCd(pageVO.getRecordLargeCd());
		codeMap.put("NCTS120", egovNctsRecvry2OnlineSojinRecordService.selectSojinMiddleCodeList(recordVO));
		codeMap.put("NCTS121", commonCodeService.getCodeByGroup("NCTS121"));
		codeMap.put("NCTS123", commonCodeService.getCodeByGroup("NCTS123"));
		codeMap.put("NCTS124", ncts124);
		codeMap.put("NCTS130", commonCodeService.getCodeByGroup("NCTS130"));
		codeMap.put("NCTS131", commonCodeService.getCodeByGroup("NCTS131"));
		codeMap.put("NCTS132", commonCodeService.getCodeByGroup("NCTS132"));
		codeMap.put("DMH24", dmh24);
		
		model.addAttribute("codeMap", codeMap);
		
		Map<String, Object> result = new HashMap<>();
		
		if(! (null == pageVO.getSearchGubun() || "".equals(pageVO.getSearchGubun()))){
			String distCd = pageVO.getDistCd();
			if(distCd != null && !"".equals(distCd)) {
				result.put(distCd, grprRecvry2nService.selectRecvry2nStat001(pageVO));
			}else {
				for(Map<String, Object> map : ncts124) {
					String code = (String) map.get("CODE");
					pageVO.setCode(code);
					//재난별 통계 데이터
					result.put(code, grprRecvry2nService.selectRecvry2nStat001(pageVO));
				}
			}
			
			//재난별 합계
			Map<String, Object> resultTotal = grprRecvry2nService.totalRecvry2nStat001(result);
			
			//전체재난 통계
			List<HashMap<String, Object>> resultAll = grprRecvry2nService.selectAllRecvry2nStat001(pageVO);
			
			//전체재난 합계
			Map<String, Object> resultAllTotal = grprRecvry2nService.totalAllRecvry2nStat001(result);
			
			model.addAttribute("result",result);
			model.addAttribute("resultTotal",resultTotal);
			model.addAttribute("resultAll",resultAll);
			model.addAttribute("resultAllTotal",resultAllTotal);
		}
		
		model.addAttribute("centerList", centerList);
		
		return "stat/recvry2n/stRecvry2n001.ncts_content";
	}
	
	@RequestMapping(value="risk2RegistListPopup2.do")
	public String risk2RegistListPopup2(HttpServletRequest request, ModelMap model,@ModelAttribute("common") Recvry2nVO param, @ModelAttribute("paginationInfo")PageInfoVO pageVO) throws Exception {
		List<HashMap<String, Object>> rslist = null;		
		CustomUser user = SessionUtil.getProperty(request);
		if("null".equals(String.valueOf(pageVO.getSearchKeyword3()))){
			//role 체크 master, system
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request)))
				pageVO.setCenterCd(user.getCenterId());	
		}else{
			pageVO.setCenterCd(pageVO.getSearchKeyword3());
		}
		rslist = (List<HashMap<String, Object>>) grprRecvry2nService.selectRecvry2RegisterList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		
		model.addAttribute("centerList", centerList);
		model.addAttribute("rslist", rslist);
		
		return "stat/recvry2n/risk2RegistListPopup2.ncts_popup";
	}
	
}
