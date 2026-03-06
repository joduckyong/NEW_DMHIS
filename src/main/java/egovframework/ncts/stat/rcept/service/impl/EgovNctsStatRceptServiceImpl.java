package egovframework.ncts.stat.rcept.service.impl;

import java.util.HashMap;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.stat.rcept.mapper.EgovNctsStatRceptMapper;
import egovframework.ncts.stat.rcept.service.EgovNctsStatRceptService;


@Service
public class EgovNctsStatRceptServiceImpl implements EgovNctsStatRceptService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStatRceptServiceImpl.class);
	
	@Autowired
	private EgovNctsStatRceptMapper grprRceptMapper;

	@Override
	public List<HashMap<String, Object>> selectRceptStat001(PageInfoVO vo) throws Exception {
		return grprRceptMapper.selectRceptStat001(vo);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRceptStat002(PageInfoVO vo) throws Exception {
		return grprRceptMapper.selectRceptStat002(vo);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRceptStat003(PageInfoVO vo) throws Exception {
		return grprRceptMapper.selectRceptStat003(vo);
	}


}
