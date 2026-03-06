package egovframework.ncts.recvry2.archive.service;

import java.util.HashMap;
import java.util.List;

import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.recvry2.archive.vo.ArchiveVO;

public interface EgovNctsArchiveService {

	List<HashMap<String, Object>> selectArchiveList(PageInfoVO pageVO) throws Exception;

	HashMap<String, Object> selectArchiveDetail(ArchiveVO param)  throws Exception;

	void archiveProcess(ArchiveVO param)  throws Exception;
}
