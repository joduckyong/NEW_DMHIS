package egovframework.ncts.research.service.impl;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Random;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.research.mapper.EgovNctsResearchCodingBookMapper;
import egovframework.ncts.research.mapper.EgovNctsResearchMapper;
import egovframework.ncts.research.service.EgovNctsResearchService;
import egovframework.ncts.research.vo.ResearchEvalVO;
import egovframework.ncts.research.vo.ResearchRespondVO;
import egovframework.ncts.research.vo.ResearchVO;

@Service
public class EgovNctsResearchServiceImpl implements EgovNctsResearchService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsResearchServiceImpl.class);
	
	@Autowired
	private EgovNctsResearchMapper egovNctsResearchMapper;
	@Autowired
	private EgovNctsResearchCodingBookMapper egovNctsResearchCodingBookMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Override
	public List<HashMap<String, Object>> selectResearchList(PageInfoVO pageVO) throws Exception {
		String searchKeyword1 = pageVO.getSearchKeyword1();
		if(searchKeyword1 != null && !"".equals(searchKeyword1)) {
			List<String> searchKeywordList1 = Arrays.asList(searchKeyword1.split(","));
			pageVO.setSearchKeywordList1(searchKeywordList1);
		}
		int cnt = egovNctsResearchMapper.selectResearchListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsResearchMapper.selectResearchList(pageVO);
	}

	@Override
	public HashMap<String, Object> selectResearchDetail(ResearchVO param) throws Exception {
		return egovNctsResearchMapper.selectResearchDetail(param);
	}
	
	public String generateUrl(){
		StringBuffer sbf = new StringBuffer();
    	Random random = new Random();
    	
    	for(int i=0; i < 8; i++){
		    int choiceChar = random.nextInt(3);
		    
		    if(choiceChar == 0){
		        sbf.append((char)((int)(random.nextInt(26)) + 97));
		    }else if(choiceChar == 1){
		        sbf.append((char)((int)(random.nextInt(26)) + 65));
		    }else if(choiceChar == 2){
		        sbf.append((int)(random.nextInt(10)));
		    }
		}
    	return sbf.toString();
	}

	@Override
	public void researchProcess(ResearchVO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
        
        if (ProcType.INSERT.equals(procType)) {
        	egovNctsResearchMapper.insertResearchProcess(param);
        	
        	String oriUrl = "/research/form/researchRegistSeq=" + param.getResearchRegistSeq() + "&researchRegistSet=" + param.getResearchRegistSet();
        	param.setResearchRegistOrgnlUrl(oriUrl);
        	
        	int newUrlCnt = 0;
        	do {
        		param.setResearchRegistNewUrl("/url/" + generateUrl());
            	newUrlCnt = egovNctsResearchMapper.selectResearchNewUrlOverlapCheck(param);
        	} while(newUrlCnt > 0);
        	
        	egovNctsResearchMapper.updateResearchProcess(param);
        	
        	
        	if( ("15".equals(param.getResearchRegistSet()) && param.getConnectYN() != null && "Y".equals(param.getConnectYN())) || ("37".equals(param.getResearchRegistSet()) && param.getConnectYN() != null && "Y".equals(param.getConnectYN())) ) {
        		
        		egovNctsResearchMapper.insertResearchSubProcess(param);
        		
        		String oriUrl2 = "/research/form/researchRegistSeq=" + param.getResearchRegistSeq2() + "&researchRegistSet=" + param.getResearchRegistSet2();
        		param.setResearchRegistOrgnlUrl2(oriUrl2);        		
        		
        		newUrlCnt = 0;
        		do {
        			param.setResearchRegistNewUrl2("/url/" + generateUrl());
        			newUrlCnt = egovNctsResearchMapper.selectResearchNewUrlOverlapCheck(param);
        		} while(newUrlCnt > 0);        	
        		
        		egovNctsResearchMapper.updateResearchSubProcess(param);
        	}
        	
        } else if (ProcType.UPDATE.equals(procType)) {
        	String oriUrl = "/research/form/researchRegistSeq=" + param.getResearchRegistSeq() + "&researchRegistSet=" + param.getResearchRegistSet();
        	param.setResearchRegistOrgnlUrl(oriUrl);
        	egovNctsResearchMapper.updateResearchProcess(param);
        	
        	if( ("15".equals(param.getResearchRegistSet()) && param.getConnectYN() != null && "Y".equals(param.getConnectYN())) || "37".equals(param.getResearchRegistSet()) && param.getConnectYN() != null && "Y".equals(param.getConnectYN()) ){
        		
            	String oriUrl2 = "/research/form/researchRegistSeq=" + param.getResearchRegistSeq2() + "&researchRegistSet=" + param.getResearchRegistSet2();
            	param.setResearchRegistOrgnlUrl2(oriUrl2);        		
        		egovNctsResearchMapper.updateResearchSubProcess(param);
        	}
        } else if (ProcType.DELETE.equals(procType)) {
        	egovNctsResearchMapper.deleteResearchProcess(param);
        	
        	if( "15".equals(param.getResearchRegistSet()) || "37".equals(param.getResearchRegistSet())){
        		egovNctsResearchMapper.deleteResearchSubProcess(param);
        	}
        } else {
        	throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
        }
	}

	@Override
	public List<HashMap<String, Object>> selectResearchRespondList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsResearchMapper.selectResearchRespondListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsResearchMapper.selectResearchRespondList(pageVO);
	}
	
	@Override
	public HashMap<String, Object> selectResearchRespondDetail(ResearchRespondVO param) throws Exception {
		return egovNctsResearchMapper.selectResearchRespondDetail(param);
	}
	
	@Override
	public List<HashMap<String, Object>> selectResearchRealTimeRespondList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsResearchMapper.selectResearchRealTimeRespondListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsResearchMapper.selectResearchRealTimeRespondList(pageVO);
	}
	
	@Override
	public HashMap<String, Object> selectResearchRealTimeRespondDetail(ResearchRespondVO param) throws Exception {
		return egovNctsResearchMapper.selectResearchRealTimeRespondDetail(param);
	}

	@Override
	public void respondDataCopy(ResearchRespondVO param) throws Exception {
		String[] respondCheckVal = param.getRespondCheckVal().split(",");
		
		for(int i=0; i<respondCheckVal.length; i++) {
			if(!(null == param.getResearchRegistSet() || "".equals(param.getResearchRegistSet()))) {
				param.setRespondSeq(respondCheckVal[i]);
				
				if(!(null == param.getsGubun() || "".equals(param.getsGubun()))) {
					if("1".equals(param.getsGubun())) {
						// risk2
						if("1".equals(param.getResearchRegistSet())) egovNctsResearchMapper.insertRisk2ResearchResultMove1(param);
						else if("2".equals(param.getResearchRegistSet())) egovNctsResearchMapper.insertRisk2ResearchResultMove2(param);
						else if("3".equals(param.getResearchRegistSet())) egovNctsResearchMapper.insertRisk2ResearchResultMove3(param);
						else if("4".equals(param.getResearchRegistSet())) egovNctsResearchMapper.insertRisk2ResearchResultMove4(param);
						else if("5".equals(param.getResearchRegistSet())) egovNctsResearchMapper.insertRisk2ResearchResultMove5(param);
						else if("6".equals(param.getResearchRegistSet())) egovNctsResearchMapper.insertRisk2ResearchResultMove6(param);
						else if("8".equals(param.getResearchRegistSet())) egovNctsResearchMapper.insertRisk2ResearchResultMove8(param);
						else if("12".equals(param.getResearchRegistSet())) egovNctsResearchMapper.insertRisk2ResearchResultMove12(param);
						int importSn = egovNctsResearchMapper.selectRisk2RespondImportSn(param);
						param.setImportSn(String.valueOf(importSn));
						egovNctsResearchMapper.insertRisk2ResearchResultEvalMove(param);
					} else {
						// recvry2
					}
				}
			} 
		}
	}

	@Override
	public HashMap<String, Object> selectResearchRespondSet(ResearchRespondVO param) throws Exception {
		return egovNctsResearchMapper.selectResearchRespondSet(param);
	}
	
	@Override
	public HashMap<String, Object> selectResearchRespondEvalDetail(ResearchRespondVO param) throws Exception {
		return egovNctsResearchMapper.selectResearchRespondEvalDetail(param);
	}

	@Override
	public HashMap<String, Object> selectResearchRealTimeRespondEvalDetail(ResearchRespondVO param) throws Exception {
		return egovNctsResearchMapper.selectResearchRealTimeRespondEvalDetail(param);
	}

	@Override
	public void researchRespondEvalProc(ResearchRespondVO param, ResearchEvalVO param2) throws Exception {
		List<ResearchEvalVO> pcptsd = param2.getPcPtsd();
		List<ResearchEvalVO> phq15 = param2.getPhq15();
		List<ResearchEvalVO> phq9 = param2.getPhq9();
		List<ResearchEvalVO> gad7 = param2.getGad7();
		List<ResearchEvalVO> p4 = param2.getP4();
		List<ResearchEvalVO> mbiGs = param2.getMbiGs();
		String eval[] = {"PC-PTSD", "PHQ-15", "PHQ-9", "GAD-7", "P4", "MBI-GS"};
		
		for(int i=0; i<eval.length; i++) {
			List<ResearchEvalVO> evalType = new ArrayList<ResearchEvalVO>();
			if(i == 0) evalType = pcptsd;
			if(i == 1) evalType = phq15;
			if(i == 2) evalType = phq9;
			if(i == 3) evalType = gad7;
			if(i == 4) evalType = p4;
			if(i == 5) evalType = mbiGs;
			
			if(null != evalType) {
				for(ResearchEvalVO list : evalType) {
					list.setResearchRegistSeq(param.getResearchRegistSeq());
					list.setResearchRegistSet(param.getResearchRegistSet());
					list.setRespondSeq(param.getRespondSeq());
					list.setEvalGubun(eval[i]);
					list.setPageType(param.getPageType());
					
					egovNctsResearchMapper.updateResearchRespondEval(list);
				}
			}
		}
	}

	@Override
	public List<HashMap<String, Object>> selectResearchSetList(PageInfoVO pageVO) throws Exception {
		return egovNctsResearchMapper.selectResearchSetList(pageVO);
	}

	@Override
	public HashMap<String, Object> selectNowDate() throws Exception {
		return egovNctsResearchCodingBookMapper.selectNowDate();
	}

	@Override
	public List<HashMap<String, Object>> selectResearchCodingBook(ResearchVO param) throws Exception {
		List<HashMap<String, Object>> rslist = new ArrayList<>();
		if("1".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook1(param);
		else if("2".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook2(param);
		else if("3".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook3(param);
		else if("4".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook4(param);
		else if("5".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook5(param);
		else if("6".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook6(param);
		else if("7".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook7(param);
		else if("8".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook8(param);
		else if("9".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook9(param);
		else if("10".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook10(param);
		else if("11".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook11(param);
		else if("12".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook12(param);
		else if("13".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook13(param);
		else if("14".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook14(param);
		else if("15".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook15(param);
		else if("15_14".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook15_14(param);
		else if("16".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook16(param);
		else if("17".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook17(param);
		else if("18".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook18(param);
		else if("19".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook19(param);
		else if("20".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook20(param);
		else if("21".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook21(param);
		else if("22".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook22(param);
		else if("23".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook23(param);
		else if("24".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook24(param);
		else if("25".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook25(param);
		else if("26".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook26(param);
		else if("27".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook27(param);
		else if("28".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook28(param);
		else if("29".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook29(param);
		else if("30".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook30(param);
		else if("31".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook31(param);
		else if("32".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook32(param);
		else if("33".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook33(param);
		else if("34".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook34(param);
		else if("35".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook35(param);
		else if("36".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook36(param);
		else if("37".equals(param.getResearchRegistSet())) rslist = egovNctsResearchCodingBookMapper.selectResearchCodingBook37(param);
		
		return rslist;
	}
	

	@Override
	public HashMap<String, Object> selectResearchCodingBookInfo(ResearchVO param) throws Exception {
		return egovNctsResearchCodingBookMapper.selectResearchCodingBookInfo(param);
	}

	@Override
	public List<HashMap<String, Object>> selectGroupDownMainList(ResearchVO param) throws Exception {
		return egovNctsResearchMapper.selectGroupDownMainList(param);
	}

}
