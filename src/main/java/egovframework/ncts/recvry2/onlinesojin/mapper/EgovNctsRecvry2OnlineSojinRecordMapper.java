package egovframework.ncts.recvry2.onlinesojin.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsRecvry2OnlineSojinRecordMapper {

	int selectRecvry2OnlineSojinRecordListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectRecvry2OnlineSojinRecordDetail(Recvry2OnlineSojinRecordVO param) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordApplcntDetail(Recvry2OnlineSojinRecordApplcntVO param) throws Exception;
	HashMap<String, Object> selectRecvry2OnlineSojinRecordApplcntStat(Recvry2OnlineSojinRecordVO param) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordApplcntList(Recvry2OnlineSojinApplcntVO param) throws Exception;
	List<HashMap<String, Object>> selectSojinMiddleCodeList(Recvry2OnlineSojinRecordVO param) throws Exception;
	int insertRecvry2OnlineSojinRecord(Recvry2OnlineSojinRecordVO param) throws Exception;
	void insertRecvry2OnlineSojinRecordApplcnt(Recvry2OnlineSojinRecordApplcntVO recordApplcntVO) throws Exception;
	void updateRecvry2OnlineSojinRecord(Recvry2OnlineSojinRecordVO param) throws Exception;
	void updateRecvry2OnlineSojinRecordApplcnt(Recvry2OnlineSojinRecordApplcntVO recordApplcntVO) throws Exception;
	void deleteRecvry2OnlineSojinRecord(Recvry2OnlineSojinRecordVO param) throws Exception;
	void deleteRecvry2OnlineSojinRecordApplcnt(Recvry2OnlineSojinRecordVO param) throws Exception;
	void removeRecvry2OnlineSojinRecordApplcnt(Recvry2OnlineSojinRecordVO param) throws Exception;

}
