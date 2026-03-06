package egovframework.ncts.stat.record.service.impl;

import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.risk2.svr.service.impl.EgovNctsDistraumaProgressRecordServiceImpl;
import egovframework.ncts.stat.record.mapper.EgovNctsStatRecordMapper;
import egovframework.ncts.stat.record.service.EgovNctsStatRecordService;


@Service
public class EgovNctsStatRecordServiceImpl implements EgovNctsStatRecordService {
	
	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaProgressRecordServiceImpl.class);
	
	@Autowired
	private EgovNctsStatRecordMapper egovNctsStatRccordMapper;

	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Override
	public List<HashMap<String, Object>> selectStatRecordList(PageInfoVO searchVO) throws Exception {
		searchVO.setRecordCountPerPage(50);
		int cnt = egovNctsStatRccordMapper.selectStatRecordListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsStatRccordMapper.selectStatRecordList(searchVO);
	}


}
