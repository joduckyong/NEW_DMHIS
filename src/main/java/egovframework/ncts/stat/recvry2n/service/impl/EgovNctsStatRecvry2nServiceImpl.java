package egovframework.ncts.stat.recvry2n.service.impl;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Map.Entry;
import java.util.Set;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.stat.recvry2n.mapper.EgovNctsStatRecvry2nMapper;
import egovframework.ncts.stat.recvry2n.service.EgovNctsStatRecvry2nService;
import egovframework.ncts.stat.recvry2n.vo.Recvry2nVO;


@Service("statRecvry2nService")
public class EgovNctsStatRecvry2nServiceImpl implements EgovNctsStatRecvry2nService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStatRecvry2nServiceImpl.class);
	
	@Autowired
	private EgovNctsStatRecvry2nMapper grprRecvry2nMapper;
	
	private List<String> excludeKeys = Arrays.asList("APPLCNT_JOB");

	@Override
	public List<HashMap<String, Object>> selectRecvry2nStat001(PageInfoVO pageVO) throws Exception {
		return grprRecvry2nMapper.selectRecvry2nStat001(pageVO);
	}
	
	@Override
	public List<HashMap<String, Object>> selectAllRecvry2nStat001(PageInfoVO pageVO) throws Exception {
		return grprRecvry2nMapper.selectAllRecvry2nStat001(pageVO);
	}

	@Override
	public Map<String, Object> totalRecvry2nStat001(Map<String, Object> map) throws Exception {
		Map<String, Object> totalMap = new HashMap<>();
		Set<Entry<String, Object>> entrySet = map.entrySet();
		for(Entry<String, Object> entry : entrySet) {
			List<Map<String, Object>> list = (List<Map<String, Object>>) entry.getValue();
			Map<String, Object> tempMap = new HashMap<>();
			for(Map<String, Object> statMap : list) {
				Set<Entry<String, Object>> statEntrySet = statMap.entrySet();
				for(Entry<String, Object> statEntry : statEntrySet) {
					String key = statEntry.getKey();
	                int value = Integer.parseInt(String.valueOf(statEntry.getValue()));
	                
	                if(!excludeKeys.contains(key)) {
	                	// 키가 이미 결과 맵에 존재하면 값을 더함
	                	tempMap.put(key, (int)tempMap.getOrDefault(key, 0) + value);
	                }
	                
				}
			}
			totalMap.put(entry.getKey(), tempMap);
		}
		return totalMap;
	}
	
	@Override
	public Map<String, Object> totalAllRecvry2nStat001(Map<String, Object> map) throws Exception {
		Map<String, Object> totalMap = new HashMap<>();
		Set<Entry<String, Object>> entrySet = map.entrySet();
		for(Entry<String, Object> entry : entrySet) {
			List<Map<String, Object>> list = (List<Map<String, Object>>) entry.getValue();
			for(Map<String, Object> statMap : list) {
				Set<Entry<String, Object>> statEntrySet = statMap.entrySet();
				for(Entry<String, Object> statEntry : statEntrySet) {
					String key = statEntry.getKey();
	                int value = Integer.parseInt(String.valueOf(statEntry.getValue()));
	                
	                if(!excludeKeys.contains(key)) {
	                	// 키가 이미 결과 맵에 존재하면 값을 더함
	                	totalMap.put(key, (int)totalMap.getOrDefault(key, 0) + value);
	                }
	                
				}
			}
		}
		return totalMap;
	}

	@Override
	public List<HashMap<String, Object>> selectRecvry2RegisterList(PageInfoVO pageVO) throws Exception {
		int cnt = grprRecvry2nMapper.selectRecvry2RegisterListToCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return grprRecvry2nMapper.selectRecvry2RegisterList(pageVO);
	}

}
