package egovframework.com.aspect;

import java.util.HashMap;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.InitializingBean;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import egovframework.com.SessionUtil;
import egovframework.com.auth.AuthCheck;
import egovframework.com.security.vo.CustomUser;
import egovframework.com.service.CommonLogService;
import egovframework.com.service.CommonMenuService;
import egovframework.com.vo.MenuVO;
import egovframework.com.vo.ProcType;

@Component
@Aspect
public class IsProcessAuthChkAspect implements InitializingBean {
	
	private static final Logger log = LoggerFactory.getLogger(IsProcessAuthChkAspect.class);
	
	@Resource(name = "menuService")
    private CommonMenuService menuService;
	
	@Resource(name = "logService")
    private CommonLogService logService;
	
	
	
	@Around("@annotation(egovframework.com.auth.AuthCheck) && @ annotation(target)")
	public Object doServiceProfilling(ProceedingJoinPoint joinPoint, AuthCheck target) throws Throwable {
		HttpServletRequest req = ((ServletRequestAttributes)RequestContextHolder.currentRequestAttributes()).getRequest();
		HttpServletResponse res =((ServletRequestAttributes)RequestContextHolder.currentRequestAttributes()).getResponse();
		HashMap<String, Object> logParam = new HashMap<>();
		
		String ip = getIp(req);
		
		String ajax = req.getHeader("AJAX");
		
		CustomUser user =  SessionUtil.getProperty(req);
		String userId = user.getUserId();
		String menuCd = target.menuCd();
		
		MenuVO pVO = new MenuVO();
		pVO.setMenuCd(menuCd);
		pVO.setUserId(userId);
		
		HashMap<String, Object>       pstmenuInfo = menuService.selectPresentMenuInfo(pVO);
		boolean isAuth = true;
	
		String procType = req.getParameter("procType");
		ProcType type = ProcType.findByProcType(procType);
		
		if(ProcType.INSERT.equals(type)){
			String INSERT_AT = (String) pstmenuInfo.get("INSERT_AT");
			if(!"Y".equals(INSERT_AT)) isAuth = false;
		}else if(ProcType.UPDATE.equals(type)){
			String UPDATE_AT = (String) pstmenuInfo.get("UPDATE_AT");
			if(!"Y".equals(UPDATE_AT)) isAuth = false;
		}else if(ProcType.DELETE.equals(type)){		
			String DELETE_AT = (String) pstmenuInfo.get("DELETE_AT");
			if(!"Y".equals(DELETE_AT)) isAuth = false;
		}else{
			isAuth = false;
		}
		
		if(ajax != null){
			if(!isAuth) {
				res.sendError(901);
				return null;
			}
		}else{
			if(!isAuth) return "redirect:/ncts/egovNctsMain.do"; 
		}
		
		Object returnValue = joinPoint.proceed(); 
		String code = "success";
		
		if(null != returnValue && returnValue instanceof Map){
			Map paramMap = (Map) returnValue;
			if(null != paramMap){
				String success = (String) paramMap.get("success");
				code = "success".equals(success) ? "success" : "error";
			}
		}
		
		if(null != type){
			logParam.put("FRST_IP", ip);
			logParam.put("FRST_REGISTER_ID", userId);
			logParam.put("FRST_REGISTER_CENTER_NM", user.getCenterNm());
			logParam.put("FRST_REGISTER_DEPT_NM", user.getDeptNm());
			logParam.put("FRST_REGISTER_TEAM_NM", user.getTeamNm());
			logParam.put("FRST_REGISTER_QUALF_NM", user.getUserQualfNm());
			logParam.put("REQ_URL", req.getRequestURI());
			logParam.put("REQ_TYPE", type.toString());
			logParam.put("REQ_SUCCESS_AT", code);
			String menuNm =  (String) pstmenuInfo.get("MENU_NM");
			logParam.put("REQ_MENU_NM", menuNm);
			
			
			if(menuCd.matches("30110201") || menuCd.matches("30110202") || menuCd.matches("30110204")){
				logParam.put("REQ_REGISTER_SEQ", req.getParameter("registerSeq"));	
			}
			
			if(menuCd.matches("120010101") || menuCd.matches("120010201") || menuCd.matches("120010401")
				|| menuCd.matches("120010501") || menuCd.matches("120010601") || menuCd.matches("120020101")
			){
				logParam.put("REQ_REGISTER_SEQ", req.getParameter("registerSeq"));
				logParam.put("REQ_REGISTER_TYPE", "R");
				
				if(menuCd.matches("120010201") && (null == logParam.get("REQ_REGISTER_SEQ") || "".equals(logParam.get("REQ_REGISTER_SEQ")))){
					logParam.put("REQ_REGISTER_SEQ", req.getParameter("progrmSeq"));
					logParam.put("REQ_REGISTER_TYPE", "P");
				}
			}
			
			if(menuCd.matches("120010301") || menuCd.matches("120010302") || menuCd.matches("120010304")){
				logParam.put("REQ_REGISTER_SEQ", req.getParameter("progrmSeq"));
				logParam.put("REQ_REGISTER_TYPE", "P");
			}
			
			if(menuCd.matches("110060301")) {
				logParam.put("REQ_REGISTER_SEQ", req.getParameter("userNo"));
				logParam.put("REQ_REGISTER_TYPE", "E");
			}
			
			logService.insertSystemLogs(logParam);
		}
		
		if(ProcType.UPDATE.equals(type)){
			
			logParam = new HashMap<>();
			logParam.put("UDPUSER_ID", userId);
			
			if(req.getRequestURI().indexOf("/ncts/cmm/sys/auth/authStaffMappingProcess.do") > -1 ) {
				
				logParam.put("NEW_STAT", req.getParameter("groupId"));
				String[] userIds = req.getParameterValues("tUserId");
				String[] centerCds = req.getParameterValues("centerCd");
				String[] authGroupIds = req.getParameterValues("authGroupId");

			    if (userIds != null) {
			        for (int i = 0; i < userIds.length; i++) {
			            logParam.put("LOG_TYPE", "1");
			            logParam.put("USER_ID", userIds[i]);
			            logParam.put("CENTER_CD", centerCds[i]);
			            logParam.put("CUR_STAT", authGroupIds[i]);
//			            System.out.println("✅ userId: " + userIds[i]
//			                    + ", centerCd: " + centerCds[i]
//			                    + ", authGroupId: " + authGroupIds[i]);

			            logService.insertSysAuthlog(logParam);
			        }
			    }
			}else if(req.getRequestURI().indexOf("/ncts/cmm/sys/center/manageProcess.do") > -1 || req.getRequestURI().indexOf("/ncts/cmm/sys/user/userProcess.do") > -1) {
				logParam.put("USER_ID", req.getParameter("tUserId"));
				logParam.put("CENTER_CD", req.getParameter("centerCd"));
				logParam.put("CUR_STAT", req.getParameter("curStat"));
				logParam.put("NEW_STAT", req.getParameter("roleId"));
				logParam.put("LOG_TYPE", req.getParameter("logType"));
				logService.insertSysAuthlog(logParam);
			}
			
		}
		
		
		return returnValue;
	}
	
	@Override
	public void afterPropertiesSet() throws Exception {
		
	}
	
	private String getIp(HttpServletRequest request) {
        String ip = request.getHeader("X-Forwarded-For");
 
        log.info(">>>> X-FORWARDED-FOR : " + ip);
 
        if (ip == null) {
            ip = request.getHeader("Proxy-Client-IP");
        }
        if (ip == null) {
            ip = request.getHeader("WL-Proxy-Client-IP"); 
        }
        if (ip == null) {
            ip = request.getHeader("HTTP_CLIENT_IP");
        }
        if (ip == null) {
            ip = request.getHeader("HTTP_X_FORWARDED_FOR");
        }
        if (ip == null) {
            ip = request.getRemoteAddr();
        }
        
        return ip;
    }


}
