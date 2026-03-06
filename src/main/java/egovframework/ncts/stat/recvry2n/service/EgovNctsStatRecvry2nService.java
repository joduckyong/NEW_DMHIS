package egovframework.ncts.stat.recvry2n.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.stat.recvry2n.vo.Recvry2nVO;

public interface EgovNctsStatRecvry2nService {
	List<HashMap<String, Object>> selectRecvry2nStat001(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectAllRecvry2nStat001(PageInfoVO pageVO) throws Exception;
	Map<String, Object> totalRecvry2nStat001(Map<String, Object> map) throws Exception;
	Map<String, Object> totalAllRecvry2nStat001(Map<String, Object> map) throws Exception;
	List<HashMap<String, Object>> selectRecvry2RegisterList(PageInfoVO pageVO) throws Exception;
}