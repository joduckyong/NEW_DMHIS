package egovframework.ncts.stat.record.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsStatRecordMapper {
	
	List<HashMap<String, Object>> selectStatRecordList(PageInfoVO searchVO) throws Exception;
	
	int selectStatRecordListTotCnt(PageInfoVO searchVO) throws Exception;
}
