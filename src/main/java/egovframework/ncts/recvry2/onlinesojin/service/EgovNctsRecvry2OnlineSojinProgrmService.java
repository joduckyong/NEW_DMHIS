package egovframework.ncts.recvry2.onlinesojin.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.csti.common.vo.Csti01VO;
import egovframework.ncts.eval.common.vo.EvalCommonVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinProgrmVO;
import egovframework.ncts.recvry2.sojin.vo.Recvry2SojinRegistVO;
import egovframework.ncts.sms.sndng.vo.SndngRegistVO;;

public interface EgovNctsRecvry2OnlineSojinProgrmService {

	List<HashMap<String, Object>> selectRecvry2OnlineSojinProgrmList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectRecvry2OnlineSojinProgrmDetail(Recvry2OnlineSojinProgrmVO param) throws Exception;
	void recvry2OnlineSojinProgrmProc(Recvry2OnlineSojinProgrmVO param) throws Exception;
	
	void applcntProcess(Recvry2OnlineSojinApplcntVO param) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinApplcntList(Recvry2OnlineSojinApplcntVO param) throws Exception;
	HashMap<String, Object> selectRecvry2OnlineSojinApplcntExcelDownload(Recvry2OnlineSojinApplcntVO param) throws Exception;
	void applcntStatProcess(Recvry2OnlineSojinApplcntVO applcntParam) throws Exception;
	void getOnlineSojinMailList() throws Exception;
	
	HashMap<String, Object> selectRecvry2OnlineSojinProgrmApplcntInfoDetail(Recvry2OnlineSojinApplcntVO param) throws Exception;
	


}
