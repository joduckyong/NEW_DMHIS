package egovframework.ncts.main.web;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.lang3.StringUtils;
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
import egovframework.com.Sha256Crypto;
import egovframework.com.auth.PreAuth;
import egovframework.com.file.controller.ExcelDownloadView;
import egovframework.com.security.CustomizeUserDetailService;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.ncts.main.service.EgovNctsEduMainService;
import egovframework.ncts.main.service.EgovNctsMainService;
import egovframework.ncts.main.vo.MainVO;
import egovframework.ncts.mngr.homeMngr.service.EgovNctsMngrBbsNoticeService;

@Controller
@RequestMapping(value="/ncts")
public class EgovNctsMainController {

	private static final Logger log = LoggerFactory.getLogger(EgovNctsMainController.class);
	
	@Autowired
	private CustomizeUserDetailService customizeUserDetailService;
	
	@Autowired
    private ExcelDownloadView excelDownloadView;
	
	@Autowired
	private EgovNctsMainService egovNctsMainService;
	
	@Autowired
	private EgovNctsEduMainService egovNctsEduMainService;
	
	@PreAuth(menuCd="00000000", pageType=PageType.MAIN)
	@RequestMapping(value = "/egovNctsMain.do")
	public String egovNctsMain(ModelMap model,  HttpServletRequest request, @ModelAttribute MainVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		CustomUser user = SessionUtil.getProperty(request);
		
		/*if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
			pageVO.setCenterCd(user.getCenterId());			
			pageVO.setUserId(user.getUserId());
			if(null != user.getTeamCd() && !"".equals(user.getTeamCd())) {
				pageVO.setTeamCd(user.getTeamCd());
			}
		}*/
		
		pageVO.setCenterCd(user.getCenterId());			
		pageVO.setUserId(user.getUserId());
		param.setFrstRegisterId(user.getUserNm());
		pageVO.setWideArea(user.getWideArea());
		if(null != user.getTeamCd() && !"".equals(user.getTeamCd())) {
			pageVO.setTeamCd(user.getTeamCd());
		}
		
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) egovNctsMainService.selectRisk2List(pageVO);
		List<HashMap<String, Object>> rslist2 = (List<HashMap<String, Object>>) egovNctsMainService.selectRisk2List2(pageVO);
		List<HashMap<String, Object>> rslist3 = (List<HashMap<String, Object>>) egovNctsMainService.selectRisk2List3(pageVO);
	
		String url = "";
    	List<HashMap<String, Object>> mainNoticeList = new ArrayList<HashMap<String, Object>>();
    	List<HashMap<String, Object>> mainRefList = new ArrayList<HashMap<String, Object>>();
    	HashMap<String, Object> mainStat = (HashMap<String, Object>) egovNctsMainService.selectMainStat(pageVO);
    	HashMap<String, Object> mainSche = (HashMap<String, Object>) egovNctsMainService.selectMainSche(param);
    	
    	mainNoticeList = (List<HashMap<String, Object>>) egovNctsMainService.selectMainNoticeList(pageVO);
		mainRefList = (List<HashMap<String, Object>>) egovNctsMainService.selectMainRefList(pageVO);
		url = "main/egovNctsMain.ncts_single";
    	/*if("10001050".equals(user.getTeamCd())) { // 교육
			mainNoticeList = egovNctsEduMainService.selectNoticeList();
			HashMap<String, Object> homeUser = (HashMap<String, Object>) egovNctsEduMainService.selectHomeStatusUser();
	    	HashMap<String, Object> visitUser = (HashMap<String, Object>) egovNctsEduMainService.selectVisitUser();
	    	HashMap<String, Object> oneOnOne = (HashMap<String, Object>) egovNctsEduMainService.selectOneOnOne();
	    	HashMap<String, Object> selectEduProgress = (HashMap<String, Object>) egovNctsEduMainService.selectEdu("Y");
	    	HashMap<String, Object> selectEduTotal = (HashMap<String, Object>) egovNctsEduMainService.selectEdu("N");
	    	HashMap<String, Object> selectApplicant = (HashMap<String, Object>) egovNctsEduMainService.selectApplicant();
	    	HashMap<String, Object> selectApplicantTotal = (HashMap<String, Object>) egovNctsEduMainService.selectApplicantGroupBy();
	    	model.addAttribute("homeUser", homeUser);
			model.addAttribute("visitUser", visitUser);
			model.addAttribute("oneOnOne", oneOnOne);
			model.addAttribute("selectEduProgress", selectEduProgress);
			model.addAttribute("selectEduTotal", selectEduTotal);
			model.addAttribute("selectApplicant", selectApplicant);
			model.addAttribute("selectApplicantTotal", selectApplicantTotal);
			url = "main/egovNctsMain_edu.ncts_single";
		} else {
			mainNoticeList = (List<HashMap<String, Object>>) egovNctsMainService.selectMainNoticeList(pageVO);
			mainRefList = (List<HashMap<String, Object>>) egovNctsMainService.selectMainRefList(pageVO);
			url = "main/egovNctsMain.ncts_single";
		}*/
		
		model.addAttribute("mainStat", mainStat);
		model.addAttribute("rslist", rslist);
		model.addAttribute("rslist2", rslist2);
		model.addAttribute("rslist3", rslist3);
		model.addAttribute("mainSche", mainSche);
		model.addAttribute("mainNoticeList", mainNoticeList);
		model.addAttribute("mainRefList", mainRefList);
		return url;
	}
	
	/* 엑셀다운로드 */
	@RequestMapping(value = "/statRisk2MainExcel.do")
	public void statRisk2MainExcel(HttpServletRequest request, HttpServletResponse response,@ModelAttribute MainVO param,   ModelMap model,@ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> paramMap = new HashMap<>();
		CustomUser user = SessionUtil.getProperty(request);
		if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
			pageVO.setCenterCd(user.getCenterId());			
			pageVO.setUserId(user.getUserId());
			if(null != user.getTeamCd() && !"".equals(user.getTeamCd())) {
				pageVO.setTeamCd(user.getTeamCd());
			}
		}
		
		pageVO.setCenterCd(user.getCenterId());			
		param.setFrstRegisterId(user.getUserNm());
		pageVO.setUserId(user.getUserId());
		
		paramMap.put("stat01", egovNctsMainService.selectRisk2ListExcel(pageVO));
		
		
		String fileName = "심리지원_리스트";
		String templateFile = "statRisk2Main.xlsx";
		
		excelDownloadView.download(request, response, paramMap, fileName, templateFile);
	}	
	
	@PreAuth(menuCd="00000000", pageType=PageType.MAIN)
	@RequestMapping(value = "/egovNctsMypage.do")
	public String egovNctsMypage(ModelMap model,  HttpServletRequest request) {
		HashMap<String, Object>       pstmenuInfo = new HashMap<String, Object>();
		pstmenuInfo.put("PARENT_NM_1", "mypage");
		pstmenuInfo.put("PARENT_NM_2", "mypage");
		pstmenuInfo.put("MENU_NM", "패스워드변경");
		pstmenuInfo.put("MENU_CD", "00000000_my");
		
		model.addAttribute("pageInfo", pstmenuInfo);
		return "main/egovNctsMypage.ncts_content";
	}
	
	@RequestMapping(value = "/procPasswordChange.do")
    public @ResponseBody HashMap<String, Object> grupRegisterDetail(HttpServletRequest request, ModelMap model, @RequestParam HashMap<String, String> param) throws Exception {
        HashMap<String, Object> result = new HashMap<>();
        try {
        	CustomUser sessionUser = SessionUtil.getProperty(request); //세션 가져오기
        	String password = param.get("password");
        	String newPassword1 = param.get("newPassword1");
        	String newPassword2 = param.get("newPassword2");
        	if(StringUtils.isEmpty(password) || StringUtils.isEmpty(newPassword1) || StringUtils.isEmpty(newPassword2)) throw new Exception("00");
        
        	CustomUser user = (CustomUser) customizeUserDetailService.loadUserByUsername(sessionUser.getUserId());
        	if(!Sha256Crypto.authenticate(password,user.getUserPw())) throw new Exception("01"); 
        	if(!newPassword1.equals(newPassword2)) throw new Exception("02");
        	
        	//변경 로직 태우기
        	user.setUserPw(Sha256Crypto.encryption(newPassword1));
        	egovNctsMainService.updateUserPwd(user);
        	
            result.put("success", "success");
            result.put("msg", "다음 로그인부터 적용됩니다.");
        }catch (Exception e) {
            result.put("success", "error");
            System.out.println(e.getStackTrace());
            e.printStackTrace();
            if("00".equals(e.getMessage())) result.put("msg", "항목을 모두 입력하시기 바랍니다.");
            else if("01".equals(e.getMessage())) result.put("msg", "현재 비밀번호가 일치하지 않습니다.");
            else if("02".equals(e.getMessage())) result.put("msg", "새 암호화 암호확인이 일치하지 않습니다.");
        }
    
        return result;
    }
	/*로그인하기전 초기비밀번호 변경처리*/
	@RequestMapping(value = "/procPasswordChange2.do")
    public @ResponseBody HashMap<String, Object> procPasswordChange2(HttpServletRequest request, ModelMap model, @RequestParam HashMap<String, String> param) throws Exception {
        HashMap<String, Object> result = new HashMap<>();
        try {
        	String password = param.get("password");
        	String newPassword1 = param.get("newPassword1");
        	String newPassword2 = param.get("newPassword2");
        	if(StringUtils.isEmpty(password) || StringUtils.isEmpty(newPassword1) || StringUtils.isEmpty(newPassword2)) throw new Exception("00");
        
        	CustomUser user = (CustomUser) customizeUserDetailService.loadUserByUsername(param.get("userId"));
        	if(!Sha256Crypto.authenticate(password,user.getUserPw())) throw new Exception("01"); 
        	if(!newPassword1.equals(newPassword2)) throw new Exception("02");
        	
        	//변경 로직 태우기
        	user.setUserPw(Sha256Crypto.encryption(newPassword1));
        	egovNctsMainService.updateUserPwd(user);
        	
            result.put("success", "success");
            result.put("msg", "다음 로그인부터 적용됩니다.");
        }catch (Exception e) {
            result.put("success", "error");
            System.out.println(e.getStackTrace());
            e.printStackTrace();
            if("00".equals(e.getMessage())) result.put("msg", "항목을 모두 입력하시기 바랍니다.");
            else if("01".equals(e.getMessage())) result.put("msg", "현재 비밀번호가 일치하지 않습니다.");
            else if("02".equals(e.getMessage())) result.put("msg", "새 암호화 암호확인이 일치하지 않습니다.");
        }
    
        return result;
    }
}