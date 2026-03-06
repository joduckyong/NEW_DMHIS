package egovframework.ncts.distrauma.relief.service.impl;

import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.distrauma.relief.mapper.EgovNctsDistraumaReliefBusMapper;
import egovframework.ncts.distrauma.relief.service.EgovNctsDistraumaReliefBusService;
import egovframework.ncts.distrauma.relief.vo.ReliefBusVO;

@Service
public class EgovNctsDistraumaReliefBusServiceImpl implements EgovNctsDistraumaReliefBusService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaReliefBusServiceImpl.class);
	
	@Autowired
	private EgovNctsDistraumaReliefBusMapper egovNctsDistraumaReliefBusMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Override
	public List<HashMap<String, Object>> selectDistraumaReliefBusList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsDistraumaReliefBusMapper.selectDistraumaReliefBusListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsDistraumaReliefBusMapper.selectDistraumaReliefBusList(pageVO);
	}
	
	@Override
	public HashMap<String, Object> selectDistraumaReliefBusDetail(ReliefBusVO param) throws Exception {
		return egovNctsDistraumaReliefBusMapper.selectDistraumaReliefBusDetail(param);
	}
	
	@Override
	public HashMap<String, Object> selectReliefBusExcel(PageInfoVO searchVO) throws Exception {
		HashMap<String, Object> rs = new HashMap<>();
	    HashMap<String, Object> paramMap = new HashMap<>();
	    String name = "";
	    String fileName = "";
	    String templateFile = "";
	    
	    List<HashMap<String, Object>> rslist = egovNctsDistraumaReliefBusMapper.selectReliefBusExcelDownload(searchVO);
	    paramMap.put("rslist", rslist);
	    
	    fileName = searchVO.getExcelFileNm();
	    templateFile = searchVO.getExcelPageNm()+".xlsx";
	    
	    rs.put("paramMap", paramMap);
	    rs.put("fileName", fileName);
	    rs.put("templateFile", templateFile);
		
		return rs;
	}

	@Override
	public List<HashMap<String, Object>> selectReliefMinorClassCodeList(ReliefBusVO param) throws Exception {
		return egovNctsDistraumaReliefBusMapper.selectReliefMinorClassCodeList(param);
	}

	@Override
	public void distraumaReliefBusProc(ReliefBusVO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		if (ProcType.INSERT.equals(procType)) {
			egovNctsDistraumaReliefBusMapper.insertDistraumaReliefBus(param);
		}else if (ProcType.UPDATE.equals(procType)) {
			egovNctsDistraumaReliefBusMapper.updateDistraumaReliefBus(param);
		}else if (ProcType.DELETE.equals(procType)) {
			egovNctsDistraumaReliefBusMapper.deleteDistraumaReliefBus(param);
		}else{
			throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
		}
		
	}


}
