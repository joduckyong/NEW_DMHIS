package egovframework.ncts.distrauma.relief.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.relief.vo.ReliefBusVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsDistraumaReliefBusMapper {
	int selectDistraumaReliefBusListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectDistraumaReliefBusList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectDistraumaReliefBusDetail(ReliefBusVO reliefBusVO) throws Exception;
	List<HashMap<String, Object>> selectReliefBusExcelDownload(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectReliefMinorClassCodeList(ReliefBusVO reliefBusVO) throws Exception;
	void insertDistraumaReliefBus(ReliefBusVO reliefBusVO) throws Exception;
	void updateDistraumaReliefBus(ReliefBusVO reliefBusVO) throws Exception;
	void deleteDistraumaReliefBus(ReliefBusVO reliefBusVO) throws Exception;
}
