package egovframework.ncts.distrauma.risk2.svr.service.impl;

import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.ParamUtils;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.research.vo.DistraumaResearchEvlVO;
import egovframework.ncts.distrauma.risk2.svr.mapper.EgovNctsDistraumaInitialConsultMapper;
import egovframework.ncts.distrauma.risk2.svr.mapper.EgovNctsDistraumaProgressRecordMapper;
import egovframework.ncts.distrauma.risk2.svr.service.EgovNctsDistraumaProgressRecordService;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;

@Service
public class EgovNctsDistraumaProgressRecordServiceImpl implements EgovNctsDistraumaProgressRecordService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaProgressRecordServiceImpl.class);
	
	@Autowired
	private EgovNctsDistraumaInitialConsultMapper egovNctsInitialConsultMapper;
	
	@Autowired
	private EgovNctsDistraumaProgressRecordMapper egovNctsProgressRecordMapper;

	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Override
    public List<HashMap<String, Object>> selectProgressRecordList(PageInfoVO searchVO) throws Exception {
        int cnt = egovNctsProgressRecordMapper.selectProgressRecordListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsProgressRecordMapper.selectProgressRecordList(searchVO);
    }

    @Override
    public HashMap<String, Object> selectProgressRecordDetail(DistraumaInitialConsultVO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsProgressRecordMapper.selectProgressRecordDetail(vo);
        rs.put("CSTI_CN1", ParamUtils.reverseHtmlTag((String)rs.get("CSTI_CN1")));
        rs.put("CSTI_CN2", ParamUtils.reverseHtmlTag((String)rs.get("CSTI_CN2")));
        rs.put("CSTI_CN3", ParamUtils.reverseHtmlTag((String)rs.get("CSTI_CN3")));
        rs.put("CSTI_CN4", ParamUtils.reverseHtmlTag((String)rs.get("CSTI_CN4")));
        return rs;
    }

	@Override
	public int selectProgressRecordRound(DistraumaInitialConsultVO vo) throws Exception {
		return egovNctsProgressRecordMapper.selectProgressRecordRound(vo);
	}
	
	@Override
    public HashMap<String, Object> selectCstiChk(DistraumaInitialConsultVO vo) throws Exception {
    	HashMap<String, Object> rs = egovNctsInitialConsultMapper.selectCstiChk(vo);
    	return rs;
    }
	
	@Override
	public HashMap<String, Object> selectAllCstiDetail(DistraumaInitialConsultVO param) throws Exception {
		return egovNctsProgressRecordMapper.selectAllCstiDetail(param);
	}
	
}
