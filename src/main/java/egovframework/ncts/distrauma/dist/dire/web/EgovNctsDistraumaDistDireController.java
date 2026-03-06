package egovframework.ncts.distrauma.dist.dire.web;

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
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import egovframework.com.SessionUtil;
import egovframework.com.auth.AuthCheck;
import egovframework.com.auth.PreAuth;
import egovframework.com.cmm.ProcessMessageSource;
import egovframework.com.confirm.ConfirmUtil;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.PageType;
import egovframework.com.vo.ProcType;
import egovframework.ncts.cmm.sys.center2.vo.DeptVO;
import egovframework.ncts.cmm.sys.center2.service.EgovNctsSysCenter2Service;
import egovframework.ncts.distrauma.dist.common.service.EgovNctsDistraumaDistCommonService;
import egovframework.ncts.distrauma.dist.dire.service.EgovNctsDistraumaDistDireService;
import egovframework.ncts.distrauma.dist.dire.vo.DistraumaDireVO;
import egovframework.ncts.distrauma.dist.request.service.EgovNctsDistraumaDistRequestDireService;
import egovframework.ncts.distrauma.dist.request.vo.DistraumaRequestDireVO;

@Controller
@RequestMapping(value = "/ncts/distrauma/dist/dire")
public class EgovNctsDistraumaDistDireController {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaDistDireController.class);
	
	@Autowired
	private EgovNctsDistraumaDistDireService distDireService;
	
	@Autowired
	private EgovNctsDistraumaDistRequestDireService requestDistDireService;
	
	@Autowired
	EgovNctsDistraumaDistCommonService egovNctsDistraumaDistCommonService;
	@Autowired
	EgovNctsSysCenter2Service egovNctsSysCenter2Service;
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@PreAuth(menuCd="10020201", pageType=PageType.LIST)
	@RequestMapping(value = "/direList.do")
	public String direList(HttpServletRequest request, ModelMap model,@ModelAttribute("common") DistraumaDireVO param, @ModelAttribute("paginationInfo") PageInfoVO pageVO) throws Exception {
		if(!(SessionUtil.hasMasterRole(request) || SessionUtil.hasSystemRole(request))){
			pageVO.setCenterCd(SessionUtil.getCenterCd(request));
			pageVO.setDeptCd(SessionUtil.getDeptCd(request));
			pageVO.setTeamCd(SessionUtil.getTeamCd(request));
			
		}
		pageVO.setWideArea(SessionUtil.getWideArea(request));
		
	
			if(!"".equals(request.getParameter("teamCd")) && null != request.getParameter("teamCd")){
				pageVO.setTeamCd(request.getParameter("teamCd"));
			}
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) distDireService.selectDireList(pageVO);
		
		List<HashMap<String, Object>> centerList = (List<HashMap<String, Object>>) commonCodeService.getCenterList3();
		List<HashMap<String, Object>> deptList = (List<HashMap<String, Object>>) commonCodeService.getDeptList2(pageVO);
		List<HashMap<String, Object>> teamList = (List<HashMap<String, Object>>) commonCodeService.getTeamList(pageVO);
		
		model.addAttribute("teamList", teamList);
		model.addAttribute("deptList", deptList);
		model.addAttribute("centerList", centerList);
		model.addAttribute("rslist", rslist);
		return "distrauma/dist/dire/direList.ncts_content";
	}
	
	@RequestMapping(value = "/selectDireDetail.do")
	public @ResponseBody HashMap<String, Object> selectDireDetail(ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
		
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
	
	@PreAuth(menuCd="10020201", pageType=PageType.FORM)
	@RequestMapping(value = "/direForm.do")
	public String direForm(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute("common") DistraumaDireVO param) throws Exception {
		HashMap<String, Object> result = new HashMap<>();
		HashMap<String, Object> codeMap = new HashMap<>();
		codeMap.put("NCTS05", commonCodeService.getCodeByGroup("NCTS05"));
		codeMap.put("DIST06", commonCodeService.getCodeByGroup("DIST06"));
		codeMap.put("NCTS07", commonCodeService.getCodeByGroup("NCTS07"));
		codeMap.put("NCTS06", commonCodeService.getCodeByGroup("NCTS06"));
		codeMap.put("SYS01", commonCodeService.getCodeByGroup("SYS01"));
		codeMap.put("DIST03", commonCodeService.getCodeByGroup("DIST03"));
		codeMap.put("DIST04", commonCodeService.getCodeByGroup("DIST04"));
		codeMap.put("DIST05", commonCodeService.getCodeByGroup("DIST05"));
		
		ProcType procType = ProcType.findByProcType(param.getProcType());
		if (ProcType.UPDATE.equals(procType)) { // 수정시
			Boolean isUsed = ConfirmUtil.confirmCreteUser(request, "DISTRAUMA.NCTS_RISK_DISASTER", "DIST_SEQ", param.getDistSeq(), -1);
			if(!isUsed){
				redirectAttributes.addFlashAttribute("common", param);
				redirectAttributes.addFlashAttribute("ErrorMsg", "수정기간이 지났거나 본인의 글이 아닙니다.");
				return "redirect:/ncts/distrauma/dist/dire/direList.do";
			}
			
			result=distDireService.selectDireDetail(param);

			List<HashMap<String, Object>> seList =distDireService.selectDireSeList(param);
			model.addAttribute("result", result);
			model.addAttribute("seList", seList);
		} else { // 등록시
			// 재난요청번호가 있을 경우 재난요청정보를 조회
			if( null != request.getParameter("distSeq") && "Y".equals(request.getParameter("distRequestYn"))) {
				DistraumaRequestDireVO sParam = new DistraumaRequestDireVO();
				sParam.setDistSeq(param.getDistSeq());
				result = requestDistDireService.selectDireDetail(sParam);
				PageInfoVO pVo = new PageInfoVO();
				pVo.setCenterCd(result.get("CENTER_CD").toString());
				List<HashMap<String, Object>> userList = egovNctsDistraumaDistCommonService.selectUserList(pVo);
				HashMap<String, Object> deptInfo = new HashMap<>();
				
				DeptVO deptVo = new DeptVO();
				deptVo.setDeptCd(result.get("TEAM_CD").toString());
				deptInfo = egovNctsSysCenter2Service.selectCenterDetail(deptVo);
				deptInfo.put("CENTER_CD", result.get("CENTER_CD"));
				deptInfo.put("TEAM_CD", result.get("TEAM_CD"));
				model.addAttribute("result", result);
				model.addAttribute("userList", userList);
				model.addAttribute("deptInfo", deptInfo);
				model.addAttribute("distRequestYn", "Y");
			}
			
		}
		
		model.addAttribute("codeMap", codeMap);
		model.addAttribute("centerList", commonCodeService.getCenterList());
		model.addAttribute("cstiList", distDireService.selectCstiList(param));
		return "distrauma/dist/dire/direForm.ncts_content";
	}
	
	@AuthCheck(menuCd="10020201")
	@RequestMapping(value = "/direProcess.do")
	public @ResponseBody HashMap<String, Object> direProcess(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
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
	
	@AuthCheck(menuCd="10020201")
	@RequestMapping(value = "/centerAddProcess.do")
	public @ResponseBody HashMap<String, Object> centerAddProcess(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
		HashMap<String, Object> result = new HashMap<>();
		try {
			distDireService.centerAddProcess(param);
			
			result.put("success", "success");
			result.put("msg", ProcessMessageSource.newInstance().getMsg(param.getProcType()));
		}catch (Exception e) {
			LOGGER.debug(e.getMessage());
			result.put("msg", ProcessMessageSource.newInstance().getErrMsg(param.getProcType()));
		}
		
		return result;
	}
	
	@AuthCheck(menuCd="10020201")
	@RequestMapping(value = "/deleteDire.do")
	public @ResponseBody HashMap<String, Object> deleteDire(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
	    HashMap<String, Object> result = new HashMap<>();
	    try {
	    	Boolean isUsed = ConfirmUtil.confirmCreteUser(request, "DISTRAUMA.NCTS_RISK_DISASTER", "DIST_SEQ", param.getDistSeq(), -1);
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
	
	@AuthCheck(menuCd="10020201")
	@RequestMapping(value = "/direSeUpdate.do")
	public @ResponseBody HashMap<String, Object> direSeUpdate(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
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
	

	@AuthCheck(menuCd="10020201")
	@RequestMapping(value = "/direSeDelete.do")
	public @ResponseBody HashMap<String, Object> direSeDelete(HttpServletRequest request,ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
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
    public @ResponseBody List<HashMap<String, Object>> disasterSeList(HttpServletRequest request,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
    	List<HashMap<String, Object>> selist = (List<HashMap<String, Object>>) distDireService.selectCodeDistSeList(param);
        return selist;
    }
	
	@RequestMapping(value = "/deptList.do")
    public @ResponseBody List<HashMap<String, Object>> deptList(HttpServletRequest request, @ModelAttribute("paginationInfo") PageInfoVO pageVO,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
    	List<HashMap<String, Object>> deptlist = (List<HashMap<String, Object>>) distDireService.selectDeptList(param);
        return deptlist;
    }
	
	@RequestMapping(value = "/teamList.do")
    public @ResponseBody List<HashMap<String, Object>> teamList(HttpServletRequest request, @ModelAttribute("paginationInfo") PageInfoVO pageVO,RedirectAttributes redirectAttributes, ModelMap model, @ModelAttribute DistraumaDireVO param) throws Exception{
    	List<HashMap<String, Object>> teamlist = (List<HashMap<String, Object>>) distDireService.selectTeamList(param);
        return teamlist;
    }
}
