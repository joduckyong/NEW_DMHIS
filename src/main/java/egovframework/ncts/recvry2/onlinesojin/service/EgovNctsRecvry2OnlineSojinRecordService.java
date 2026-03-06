package egovframework.ncts.recvry2.onlinesojin.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordVO;;

public interface EgovNctsRecvry2OnlineSojinRecordService {
	
	List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectRecvry2OnlineSojinRecordDetail(Recvry2OnlineSojinRecordVO param) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordApplcntDetail(Recvry2OnlineSojinRecordApplcntVO param) throws Exception;
	HashMap<String, Object> selectRecvry2OnlineSojinRecordApplcntStat(Recvry2OnlineSojinRecordVO param) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordApplcntList(Recvry2OnlineSojinApplcntVO param) throws Exception;
	List<HashMap<String, Object>> selectSojinMiddleCodeList(Recvry2OnlineSojinRecordVO param) throws Exception;
	void recvry2OnlineSojinRecordProc(Recvry2OnlineSojinRecordVO param, Recvry2OnlineSojinRecordApplcntVO recordApplcntVO) throws Exception;

}
