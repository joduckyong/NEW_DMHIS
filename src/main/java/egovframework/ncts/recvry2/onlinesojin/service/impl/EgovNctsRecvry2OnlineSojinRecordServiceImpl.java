package egovframework.ncts.recvry2.onlinesojin.service.impl;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.file.service.FileMngService;
import egovframework.com.mapper.CommonCodeMapper;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.recvry2.onlinesojin.mapper.EgovNctsRecvry2OnlineSojinProgrmMapper;
import egovframework.ncts.recvry2.onlinesojin.mapper.EgovNctsRecvry2OnlineSojinRecordMapper;
import egovframework.ncts.recvry2.onlinesojin.service.EgovNctsRecvry2OnlineSojinRecordService;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinRecordVO;

@Service
public class EgovNctsRecvry2OnlineSojinRecordServiceImpl implements EgovNctsRecvry2OnlineSojinRecordService{

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsRecvry2OnlineSojinRecordServiceImpl.class);
	
	@Autowired
	private EgovNctsRecvry2OnlineSojinRecordMapper egovNctsRecvry2OnlineSojinRecordMapper;
	
	@Autowired
	private FileMngService fileMngService;
	
	@Autowired
	private CommonCodeMapper commonCodeMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Override
	public List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsRecvry2OnlineSojinRecordMapper.selectRecvry2OnlineSojinRecordListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsRecvry2OnlineSojinRecordMapper.selectRecvry2OnlineSojinRecordList(pageVO);
	}
	
	@Override
	public HashMap<String, Object> selectRecvry2OnlineSojinRecordDetail(Recvry2OnlineSojinRecordVO param) throws Exception {
		// TODO Auto-generated method stub
		return egovNctsRecvry2OnlineSojinRecordMapper.selectRecvry2OnlineSojinRecordDetail(param);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordApplcntDetail(Recvry2OnlineSojinRecordApplcntVO param) throws Exception {
		return egovNctsRecvry2OnlineSojinRecordMapper.selectRecvry2OnlineSojinRecordApplcntDetail(param);
	}
	
	@Override
	public HashMap<String, Object> selectRecvry2OnlineSojinRecordApplcntStat(Recvry2OnlineSojinRecordVO param) throws Exception {
		return egovNctsRecvry2OnlineSojinRecordMapper.selectRecvry2OnlineSojinRecordApplcntStat(param);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRecvry2OnlineSojinRecordApplcntList(Recvry2OnlineSojinApplcntVO param) throws Exception {
		return egovNctsRecvry2OnlineSojinRecordMapper.selectRecvry2OnlineSojinRecordApplcntList(param);
	}

	@Override
	public List<HashMap<String, Object>> selectSojinMiddleCodeList(Recvry2OnlineSojinRecordVO param) throws Exception {
		return egovNctsRecvry2OnlineSojinRecordMapper.selectSojinMiddleCodeList(param);
	}

	@Override
	public void recvry2OnlineSojinRecordProc(Recvry2OnlineSojinRecordVO param, Recvry2OnlineSojinRecordApplcntVO recordApplcntVO) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		if (ProcType.INSERT.equals(procType)) {
			egovNctsRecvry2OnlineSojinRecordMapper.insertRecvry2OnlineSojinRecord(param);
			if(recordApplcntVO.getRecordApplcntList() != null) {
				for(Recvry2OnlineSojinRecordApplcntVO vo : recordApplcntVO.getRecordApplcntList()) {
					vo.setRecordSeq(param.getRecordSeq());
					egovNctsRecvry2OnlineSojinRecordMapper.insertRecvry2OnlineSojinRecordApplcnt(vo);
				}
			}
		}else if (ProcType.UPDATE.equals(procType)) {
			egovNctsRecvry2OnlineSojinRecordMapper.updateRecvry2OnlineSojinRecord(param);
			
			String currentProgrmSeq = param.getCurrentProgrmSeq();
			String newProgrmSeq = param.getProgrmSeq();
			
			if(!newProgrmSeq.equals(currentProgrmSeq)) {	//프로그램 변경이 있을 경우
				egovNctsRecvry2OnlineSojinRecordMapper.removeRecvry2OnlineSojinRecordApplcnt(param);
				if(recordApplcntVO.getRecordApplcntList() != null) {
					for(Recvry2OnlineSojinRecordApplcntVO vo : recordApplcntVO.getRecordApplcntList()) {
						vo.setRecordSeq(param.getRecordSeq());
						egovNctsRecvry2OnlineSojinRecordMapper.insertRecvry2OnlineSojinRecordApplcnt(vo);
					}
				}
			}else {
				if(recordApplcntVO.getRecordApplcntList() != null) {
					for(Recvry2OnlineSojinRecordApplcntVO vo : recordApplcntVO.getRecordApplcntList()) {
						egovNctsRecvry2OnlineSojinRecordMapper.updateRecvry2OnlineSojinRecordApplcnt(vo);
					}
				}
			}
			
		}else if (ProcType.DELETE.equals(procType)) {
			egovNctsRecvry2OnlineSojinRecordMapper.deleteRecvry2OnlineSojinRecord(param);
			egovNctsRecvry2OnlineSojinRecordMapper.deleteRecvry2OnlineSojinRecordApplcnt(param);
		}else{
			throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
		}
	}

}
