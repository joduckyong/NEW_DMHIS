package egovframework.ncts.distrauma.stat.std.web;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.com.DateUtil;
import egovframework.com.auth.PreAuth;
import egovframework.com.file.controller.ExcelDownloadView;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.ncts.distrauma.stat.std.service.EgovNctsStdStat08Service;
import egovframework.ncts.stat.risk2.vo.Risk2VO;

@Controller
@RequestMapping(value = "/ncts/distrauma/stat/std")
public class EgovNctsDistraumaStdStat08Controller {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaStdStat08Controller.class);
	
	@Autowired
	private EgovNctsStdStat08Service egovNctsStdStat08Service;
	
	@Autowired
    private ExcelDownloadView excelDownloadView;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="70080108", pageType=PageType.LIST)
	@RequestMapping(value = "/stStdDistrauma08.do")
	public String stStdDistrauma08(HttpServletRequest request, ModelMap model,@ModelAttribute("common") Risk2VO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		HashMap<String,ArrayList<String>> year = DateUtil.yearList(20,2);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		List<HashMap<String, Object>> stat01 = new ArrayList<HashMap<String, Object>>();
		
		if(!(null == pageVO.getSearchCondition1() || "".equals(pageVO.getSearchCondition1())) && !(null == pageVO.getsGubun() || "".equals(pageVO.getsGubun())) ){
			stat01 = egovNctsStdStat08Service.selectStdDistrauma08(pageVO);
		}
		HttpSession session = request.getSession();
		session.setAttribute("stat01", stat01);
		model.addAttribute("centerList", centerList);
		model.addAttribute("cal", year);
		model.addAttribute("stat01", stat01);
	  return "distrauma/stat/std/stStdDistrauma08.ncts_content";
	}
	
	/* 엑셀다운로드 */
	@RequestMapping(value = "/stStdDistrauma08Download.do")
	public void stStdDistrauma08Download(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> paramMap = new HashMap<>();
		HttpSession session = request.getSession();
		if(null != session.getAttribute("stat01")) {
			paramMap.put("stat01", session.getAttribute("stat01"));
		} else {
			paramMap.put("stat01", egovNctsStdStat08Service.selectStdDistrauma08(pageVO));
		}
		String fileName = (String) pageVO.getExcelFileNm();
		String templateFile = (String)  pageVO.getExcelPageNm()+".xlsx";
		
		excelDownloadView.download(request, response, paramMap, fileName, templateFile);
	}	
	
}
