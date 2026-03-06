package egovframework.ncts.distrauma.research.web;

import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.util.CookieGenerator;

import egovframework.com.SessionUtil;
import egovframework.com.auth.PreAuth;
import egovframework.com.file.controller.LargeExcelDownloadView;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.distrauma.research.service.EgovNctsDistraumaResearchService;
import egovframework.ncts.distrauma.research.service.EgovNctsDistraumaResearchTrlService;
import egovframework.ncts.research.service.EgovNctsResearchService;
import egovframework.ncts.research.vo.ResearchVO;


/*
 * [마음건강평가 -> 재난 경험자 -> URL 생성/관리]
 */
@Controller
@RequestMapping(value = "/ncts/distrauma/research")
public class EgovNctsDistraumaResearchController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaResearchController.class);
	
	@Autowired
	private EgovNctsResearchService egovNctsResearchService;
	@Autowired
	private EgovNctsDistraumaResearchService egovNctsDistraumaResearchService;
	@Autowired
	private EgovNctsDistraumaResearchTrlService egovNctsDistraumaResearchTrlService;
	@Autowired
	private LargeExcelDownloadView excelDownloadView;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="140020201", pageType=PageType.LIST)
	@RequestMapping(value = "/researchList.do")
	public String researchList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		pageVO.setResearchRegistGubun("4");
		pageVO.setSearchCondition4("ALL");
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsResearchService.selectResearchList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList3(); // 전체 센터
		
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
		codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		model.addAttribute("RESEARCH_REGIST_GUBUN", pageVO.getResearchRegistGubun());
		model.addAttribute("rslist", rslist);
		model.addAttribute("centerList", centerList);
		model.addAttribute("codeMap", codeMap);
		return "distrauma/research/researchList.ncts_content";
	}
	
	@PreAuth(menuCd="140020201", pageType=PageType.FORM)
	@RequestMapping(value = "/researchForm.do")
	public String researchForm(HttpServletRequest request, ModelMap model, @ModelAttribute("common") ResearchVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		if(null != user) {
			if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))) pageVO.setCenterCd(user.getCenterId());	
			pageVO.setUserId(user.getUserId());
		}
		
		HashMap<String, Object> result = new HashMap<>();
		ProcType procType = ProcType.findByProcType(param.getProcType());
		HashMap<String, Object> codeMap = new HashMap<>();
		
		pageVO.setResearchRegistGubun("4");
		pageVO.setSearchCondition4("ALL");
		codeMap.put("RESEARCHSET", egovNctsResearchService.selectResearchSetList(pageVO));
		codeMap.put("DMH22", commonCodeService.getCodeByGroup("DMH22"));
		
		if (ProcType.UPDATE.equals(procType)) {
			result=egovNctsResearchService.selectResearchDetail(param);
			model.addAttribute("result", result);
		} 
		
		model.addAttribute("centerList", commonCodeService.getCenterList3());
		model.addAttribute("codeMap", codeMap);
		return "distrauma/research/researchForm.ncts_content";
	}
	
	@RequestMapping(value = "/researchExcelDownload.do")
	public void researchExcelDownload(HttpServletRequest request, HttpServletResponse response,  ModelMap model,@ModelAttribute("common") ResearchVO param, PageInfoVO pageVo) throws Exception {
		HashMap<String, Object> paramMap = new HashMap<>();
		String excelGubun = "";
		HashMap<String, Object> columnList = new HashMap<>();
		
		if(null != param.getExcelFileNm() && !"".equals(param.getExcelFileNm())) {
			String excelFileNm = param.getExcelFileNm().toLowerCase();
			if(excelFileNm.contains("codingbook")) excelGubun = "01";
			else if(excelFileNm.contains("sumry")) excelGubun = "02";
			else if(excelFileNm.contains("evllist")) excelGubun = "03";
			else if(excelFileNm.contains("risk2evl")) excelGubun = "04";
			
		}
		
		if("03".equals(excelGubun)) {
			columnList = egovNctsDistraumaResearchService.selectDistraumaResearchCodingbookInfo(param);
			paramMap.put("name0", (String) columnList.get("COLUMN_LIST"));
			paramMap.put("rslist0", egovNctsDistraumaResearchTrlService.selectResearchEvlListCodingbook(pageVo));
		}if("04".equals(excelGubun)) {
			columnList = egovNctsDistraumaResearchService.selectDistraumaResearchCodingbookInfo(param);
			paramMap.put("name0", (String) columnList.get("COLUMN_LIST"));
			paramMap.put("rslist0", egovNctsDistraumaResearchTrlService.selectResearchEvlListCodingbook2(pageVo));
		}else {
			if(!(null == param.getResearchRegistSet() || "".equals(param.getResearchRegistSet()))) {
				String oriSet = param.getResearchRegistSet();
				String[] researchRegistSets = oriSet.split(",");
				
				int i = 0;
				for(String set : researchRegistSets) {
					param.setResearchRegistSet(set);
					columnList = egovNctsDistraumaResearchService.selectDistraumaResearchCodingbookInfo(param);
					paramMap.put("name"+i, (String) columnList.get("COLUMN_LIST"));
					
					if("01".equals(excelGubun)) paramMap.put("rslist"+i, egovNctsResearchService.selectResearchCodingBook(param));
					else if("02".equals(excelGubun)) paramMap.put("rslist"+i, egovNctsDistraumaResearchService.selectResearchSumry(param));
					
					if(i == researchRegistSets.length-1) param.setResearchRegistSet(oriSet);
					i++;
				}
			}
		}
		
		String templateFile = param.getExcelFileNm() +".xlsx";
		String fileName = pageVo.getExcelPageNm();
		
		CookieGenerator cg = new CookieGenerator();
		cg.setCookieName("fileDownloadToken");
		cg.setCookiePath("/");
		cg.addCookie(response, "true");
		
		excelDownloadView.download(request, response, paramMap, fileName, templateFile);
		
	}	
	
}
