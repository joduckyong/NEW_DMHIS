package egovframework.com.addr.web;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.com.addr.vo.AddrVO;
import egovframework.com.service.CommonCodeService;

@Controller
@RequestMapping(value = "/ncts/cmm/addr")
public class EgovNctsAddrController {

	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsAddrController.class);
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@RequestMapping(value = "/jusoPopup.do")
	public String userList(HttpServletRequest request, ModelMap model, @ModelAttribute("common") AddrVO addrVO) throws Exception {
		return "ncts/addr/jusoPopup";
	}
}
