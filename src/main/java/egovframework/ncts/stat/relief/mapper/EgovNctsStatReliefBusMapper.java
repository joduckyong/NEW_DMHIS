package egovframework.ncts.stat.relief.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsStatReliefBusMapper {
	List<HashMap<String, Object>> selectReliefBusStat001(PageInfoVO pageVO) throws Exception;
}
