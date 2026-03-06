package egovframework.ncts.stat.rcept.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsStatRceptMapper {
	List<HashMap<String, Object>> selectRceptStat001(PageInfoVO vo) throws Exception;
	List<HashMap<String, Object>> selectRceptStat002(PageInfoVO vo) throws Exception;
	List<HashMap<String, Object>> selectRceptStat003(PageInfoVO vo) throws Exception;
	List<HashMap<String, Object>> selectRceptStat004(PageInfoVO vo) throws Exception;
}
