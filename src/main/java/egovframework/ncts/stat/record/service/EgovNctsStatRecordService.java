package egovframework.ncts.stat.record.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;

public interface EgovNctsStatRecordService {
	List<HashMap<String, Object>> selectStatRecordList(PageInfoVO searchVO) throws Exception;
}