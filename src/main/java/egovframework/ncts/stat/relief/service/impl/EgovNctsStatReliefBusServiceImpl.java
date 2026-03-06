package egovframework.ncts.stat.relief.service.impl;

import java.util.HashMap;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.stat.relief.mapper.EgovNctsStatReliefBusMapper;
import egovframework.ncts.stat.relief.service.EgovNctsStatReliefBusService;


@Service("statReliefBusService")
public class EgovNctsStatReliefBusServiceImpl implements EgovNctsStatReliefBusService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStatReliefBusServiceImpl.class);
	
	@Autowired
	private EgovNctsStatReliefBusMapper egovNctsStatReliefBusMapper;

	@Override
	public List<HashMap<String, Object>> selectReliefBusStat001(PageInfoVO pageVO) throws Exception {
		return egovNctsStatReliefBusMapper.selectReliefBusStat001(pageVO);
	}

	
}
