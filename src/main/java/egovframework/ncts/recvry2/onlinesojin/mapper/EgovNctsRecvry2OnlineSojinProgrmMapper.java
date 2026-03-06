package egovframework.ncts.recvry2.onlinesojin.mapper;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinProgrmVO;
import egovframework.rte.psl.dataaccess.mapper.Mapper;

@Mapper
public interface EgovNctsRecvry2OnlineSojinProgrmMapper {

	int selectRecvry2OnlineSojinProgrmListTotCnt(PageInfoVO pageVO) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinProgrmList(PageInfoVO pageVO) throws Exception;
	HashMap<String, Object> selectRecvry2OnlineSojinProgrmDetail(Recvry2OnlineSojinProgrmVO param) throws Exception;
	
	void insertRecvry2OnlineSojinProgrm(Recvry2OnlineSojinProgrmVO param) throws Exception;
	void updateRecvry2OnlineSojinProgrm(Recvry2OnlineSojinProgrmVO param) throws Exception;
	void deleteRecvry2OnlineSojinProgrm(Recvry2OnlineSojinProgrmVO param) throws Exception;
	boolean selectApplcntOverlap(Recvry2OnlineSojinApplcntVO param) throws Exception;
	void insertRecvry2OnlineSojinApplcnt(Recvry2OnlineSojinApplcntVO param) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinApplcntList(Recvry2OnlineSojinApplcntVO param) throws Exception;
	void updateRecvry2OnlineSojinApplcnt(Recvry2OnlineSojinApplcntVO param) throws Exception;
	void modifyRecvry2OnlineSojinApplcnt(Recvry2OnlineSojinApplcntVO param) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinApplcntExcelDownload(Recvry2OnlineSojinApplcntVO param) throws Exception;
	
	HashMap<String, Object> selectRecvry2OnlineSojinProgrmApplcntDetail(Recvry2OnlineSojinApplcntVO param) throws Exception;
	void insertRecvry2OnlineSojinSmsSndngInfo(Recvry2OnlineSojinApplcntVO param) throws Exception;
	void insertOnlineSojinNuriMmsContInfo(Recvry2OnlineSojinApplcntVO param) throws Exception;
	void insertOnlineSojinNuriMsgData(Recvry2OnlineSojinApplcntVO param) throws Exception;
	
	void recvry2OnlineSojinMailListProc(Recvry2OnlineSojinApplcntVO param) throws Exception;
	List<HashMap<String, Object>> selectRecvry2OnlineSojinMailList() throws Exception;
	void updateRecvry2OnlineSojinApplcntInnb(Recvry2OnlineSojinApplcntVO applcntParam) throws Exception;
	
	HashMap<String, Object> selectRecvry2OnlineSojinProgrmApplcntInfoDetail(Recvry2OnlineSojinApplcntVO applcntParam) throws Exception;
	
	List<HashMap<String, Object>> selectRecvry2OnlineSojinApprovalMailApplcntList() throws Exception;
	void recvry2OnlineSojinApprovalMailApplcntProc(Recvry2OnlineSojinApplcntVO param) throws Exception;
	

}
