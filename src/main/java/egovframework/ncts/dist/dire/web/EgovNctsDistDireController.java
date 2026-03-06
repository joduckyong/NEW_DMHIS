package egovframework.ncts.dist.dire.web;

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
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import egovframework.com.SessionUtil;
import egovframework.com.auth.AuthCheck;
import egovframework.com.auth.PreAuth;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.confirm.ConfirmUtil;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.dist.dire.service.EgovNctsDistDireService;
import egovframework.ncts.dist.dire.vo.DireVO;

@Controller
@RequestMapping(value = "/ncts/dist/dire")
public class EgovNctsDistDireController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistDireController.class);
	
	@Autowired
	private EgovNctsDistDireService distDireService;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="10010101", pageType=PageType.LIST)
	@RequestMapping(value = "/direList.do")
	public String direList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") DireVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
			pageVO.setCenterCd(SessionUtil.getCenterCd(request));
			pageVO.setDeptCd(SessionUtil.getDeptCd(request));
			pageVO.setTeamCd(SessionUtil.getTeamCd(request));
		}
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) distDireService.selectDireList(pageVO);
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList();
		List<HashMap<String, Object>> deptList = (List<HashMap<String, Object>>) commonCodeService.getDeptList2(pageVO);
		List<HashMap<String, Object>> teamList = (List<HashMap<String, Object>>) commonCodeService.getTeamList(pageVO);
		
		model.addAttribute("teamList", teamList);
		model.addAttribute("deptList", deptList);
		model.addAttribute("centerList", centerList);
		model.addAttribute("rslist", rslist);
		return "dist/dire/direList.ncts_content";
	}
	
	@RequestMapping(value = "/selectDireDetail.do")
	public @ResponseBody HashMap<String, Object> selectDireDetail(ModelMap model, @ModelAttribute DireVO param) throws Exception{
		
		HashMap<String, Object> result = new HashMap<>();
		try {
			HashMap<String, Object> rs =distDireService.selectDireDetail(param);
			
			//List<HashMap<String, Object>> rsTmp = distDireService.selectCstiList(param);	
			//ArrayList<String> tp = new ArrayList<>();		
			/*for(HashMap<String, Object> tmp : rsTmp) 
				if(null!= tmp.get("CHK")) tp.add((String) tmp.get("EVAL_NM"));
			rs.put("cstiList", tp.toString().replace("[", "").replace("]", ""));*/
			
			List<HashMap<String, Object>> seList =distDireService.selectDireSeList(param);

			result.put("rs", rs);
			result.put("seList", seList);
			result.put("success", "success");
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("success", "error");
		}
		
		return result;
	}
	
	@PreAuth(menuCd="10010101", pageType=PageType.FORM)
	@RequestMapping(value = "/direForm.do")
	public String direForm(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute("common") DireVO param) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("NCTS05", commonCodeService.getCodeByGroup("NCTS05"));
		codeMap.put("NCTS25", commonCodeService.getCodeByGroup("NCTS25"));
		codeMap.put("NCTS07", commonCodeService.getCodeByGroup("NCTS07"));
		codeMap.put("NCTS06", commonCodeService.getCodeByGroup("NCTS06"));
		codeMap.put("SYS01", commonCodeService.getCodeByGroup("SYS01"));
		
		ProcType procType = ProcType.findByProcType(param.getProcType());
		if (ProcType.UPDATE.equals(procType)) {
			Boolean isUsed = ConfirmUtil.confirmCreteUser(request, "NCTS_RISK_DISASTER", "DIST_SEQ", param.getDistSeq(), -1);
			if(!isUsed){
				redirectAttributes.addFlashAttribute("common", param);
				redirectAttributes.addFlashAttribute("ErrorMsg", "수정기간이 지났거나 본인의 글이 아닙니다.");
				return "redirect:/ncts/dist/dire/direList.do";
			}
			
			result=distDireService.selectDireDetail(param);

			List<HashMap<String, Object>> seList =distDireService.selectDireSeList(param);
			model.addAttribute("result", result);
			model.addAttribute("seList", seList);
		}
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("centerList", commonCodeService.getCenterList());
		model.addAttribute("cstiList", distDireService.selectCstiList(param));
		return "dist/dire/direForm.ncts_content";
	}
	
	@AuthCheck(menuCd="10010101")
	@RequestMapping(value = "/direProcess.do")
	public @ResponseBody HashMap<String, Object> direProcess(HttpServletRequest request,ModelMap model, @ModelAttribute DireVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			distDireService.direProcess(param);
			
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}
		
		return result;
	}
	
	@AuthCheck(menuCd="10010101")
	@RequestMapping(value = "/deleteDire.do")
	public @ResponseBody HashMap<String, Object> deleteDire(HttpServletRequest request,ModelMap model, @ModelAttribute DireVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    try {
	    	Boolean isUsed = ConfirmUtil.confirmCreteUser(request, "NCTS_RISK_DISASTER", "DIST_SEQ", param.getDistSeq(), -1);
			if(!isUsed){
				result.put("msg", "삭제기간이 지났거나 본인의 글이 아닙니다.");
			}else{
				distDireService.direProcess(param);

		        result.put("success", "success");
		        result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
			}
	    	
	    }catch (Exception e) {
	        LOGGER.debug(e.getMessage());
	        result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }
	    return result;
	}
	
	@AuthCheck(menuCd="10010101")
	@RequestMapping(value = "/direSeUpdate.do")
	public @ResponseBody HashMap<String, Object> direSeUpdate(HttpServletRequest request,ModelMap model, @ModelAttribute DireVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    try {
			distDireService.direSeUpdate(param);

	        result.put("success", "success");
	        result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    	
	    }catch (Exception e) {
	        LOGGER.debug(e.getMessage());
	        result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }
	    return result;
	}
	

	@AuthCheck(menuCd="10010101")
	@RequestMapping(value = "/direSeDelete.do")
	public @ResponseBody HashMap<String, Object> direSeDelete(HttpServletRequest request,ModelMap model, @ModelAttribute DireVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    try {
			distDireService.direSeDelete(param);

	        result.put("success", "success");
	        result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
	    	
	    }catch (Exception e) {
	        LOGGER.debug(e.getMessage());
	        result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
	    }
	    return result;
	}
	
	@RequestMapping(value = "/disasterSeList.do")
    public @ResponseBody List<HashMap<String, Object>> disasterSeList(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute DireVO param) throws Exception{
    	List<HashMap<String, Object>> selist = (List<HashMap<String, Object>>) distDireService.selectCodeDistSeList(param);
        return selist;
    }
	
	@RequestMapping(value = "/deptList.do")
    public @ResponseBody List<HashMap<String, Object>> deptList(HttpServletRequest request, @ModelAttribute("paginationInfo") PageInfoVO pageVO,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute DireVO param) throws Exception{
    	List<HashMap<String, Object>> deptlist = (List<HashMap<String, Object>>) distDireService.selectDeptList(param);
        return deptlist;
    }
	
	@RequestMapping(value = "/teamList.do")
    public @ResponseBody List<HashMap<String, Object>> teamList(HttpServletRequest request, @ModelAttribute("paginationInfo") PageInfoVO pageVO,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute DireVO param) throws Exception{
    	List<HashMap<String, Object>> teamlist = (List<HashMap<String, Object>>) distDireService.selectTeamList(param);
        return teamlist;
    }
}
