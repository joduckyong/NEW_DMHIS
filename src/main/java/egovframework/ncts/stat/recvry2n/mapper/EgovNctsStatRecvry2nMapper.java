package egovframework.ncts.stat.recvry2n.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.stat.recvry2n.vo.Recvry2nVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsStatRecvry2nMapper {
	List<HashMap<String, Object>> selectRecvry2nStat001(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectAllRecvry2nStat001(PageInfoVO pageVO) throws Exception;
	int selectRecvry2RegisterListToCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectRecvry2RegisterList(PageInfoVO pageVO) throws Exception;
}
