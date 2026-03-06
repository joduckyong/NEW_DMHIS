package egovframework.ncts.distrauma.risk2.common.service.impl;

import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.ParamUtils;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.file.FileViewMarkupBuilder;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.distrauma.risk.common.vo.DistraumaRiskCommonVO;
import egovframework.ncts.distrauma.risk2.common.mapper.EgovNctsDistraumaRisk2CommonMapper;
import egovframework.ncts.distrauma.risk2.common.service.EgovNctsDistraumaRisk2CommonService;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaHnsVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaRiskNoticeReplyVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaRiskNoticeVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaUtilsTimeVO;
import egovframework.ncts.distrauma.risk2.common.vo.DistraumaUtilsVO;
import egovframework.ncts.distrauma.risk2.spt.mapper.EgovNctsDistraumaRisk2RegisterCstiMapper;
import egovframework.ncts.distrauma.risk2.spt.mapper.EgovNctsDistraumaRisk2RegisterEdMapper;
import egovframework.ncts.distrauma.risk2.spt.mapper.EgovNctsDistraumaRisk2RegisterMntrngMapper;
import egovframework.ncts.distrauma.risk2.spt.vo.DistraumaRisk2RegisterMntrngVO;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaInitialConsultVO;
import egovframework.ncts.distrauma.risk2.svr.vo.DistraumaSmsSendVO;

@Service
public class EgovNctsDistraumaRisk2CommonServiceImpl implements EgovNctsDistraumaRisk2CommonService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsDistraumaRisk2CommonServiceImpl.class);
	
	@Autowired
	private EgovNctsDistraumaRisk2CommonMapper egovNctsRisk2CommonMapper;
	

	@Autowired
	private EgovNctsDistraumaRisk2RegisterCstiMapper egovNctsRisk2RegisterCstiMapper;
	@Autowired
	private EgovNctsDistraumaRisk2RegisterEdMapper egovNctsRisk2RegisterEdMapper;
	@Autowired
	private EgovNctsDistraumaRisk2RegisterMntrngMapper egovNctsRisk2RegisterMntrngMapper;
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Override
	public List<HashMap<String, Object>> selectRiskDisasterList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectRiskDisasterListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsRisk2CommonMapper.selectRiskDisasterList(pageVO);
	}

	@Override
	public List<HashMap<String, Object>> selectCodeDistSeList(String distSeq) throws Exception {
		HashMap<String, Object> param = new HashMap<String, Object>();
		param.put("distSeq", distSeq);
		return egovNctsRisk2CommonMapper.selectCodeDistSeList(param);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRisk2RegisterList(PageInfoVO searchVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectRisk2RegisterListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectRisk2RegisterList(searchVO);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRecvry2RegisterList(PageInfoVO searchVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectRecvry2RegisterListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectRecvry2RegisterList(searchVO);
	}
	
	
	@Override
    public List<HashMap<String, Object>> selectUtilsList(PageInfoVO searchVO) throws Exception {
        int cnt = egovNctsRisk2CommonMapper.selectUtilsListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectUtilsList(searchVO);
    }

    @Override
    public HashMap<String, Object> selectUtilsDetail(DistraumaUtilsVO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsRisk2CommonMapper.selectUtilsDetail(vo);
        rs.put("UTILS_CN_01", ParamUtils.reverseHtmlTag((String)rs.get("UTILS_CN_01")));
        rs.put("UTILS_CN_02", ParamUtils.reverseHtmlTag((String)rs.get("UTILS_CN_02")));
        String fileView = FileViewMarkupBuilder.newInstance()
                .atchFileId(StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), ""))
                .wrapMarkup("p")
                .isIcon(true)
                .isSize(true)
                .build()
                .toString();
            rs.put("fileView", fileView);
            return rs;
    }

    @Override
    public void utilsProcess(DistraumaUtilsVO param) throws Exception {
        ProcType procType = ProcType.findByProcType(param.getProcType());
            
        if (ProcType.INSERT.equals(procType)) {
            egovNctsRisk2CommonMapper.insertUtils(param);
            List<DistraumaHnsVO> hnList = param.getHnList();
            if(null != hnList){
            	for(DistraumaHnsVO vo : hnList){
            		vo.setUtilsSeq(param.getUtilsSeq());
            		egovNctsRisk2CommonMapper.insertUtilsHn(vo);
            	}
            	
            }
            
            List<DistraumaUtilsTimeVO> utilsTimeList = param.getUtilsTimeList();
            if(null != utilsTimeList){
            	for(DistraumaUtilsTimeVO vo : utilsTimeList){
            		if(null != vo.getUtilsTimeHour() && ! "".equals(vo.getUtilsTimeHour())){
                		vo.setUtilsSeq(param.getUtilsSeq());
                		egovNctsRisk2CommonMapper.insertUtilsTime(vo);
            		}
            	}
            }
            
        }else if (ProcType.UPDATE.equals(procType)) {
            egovNctsRisk2CommonMapper.updateUtils(param);
            List<DistraumaHnsVO> hnList = param.getHnList();
            if(null != hnList){
            	egovNctsRisk2CommonMapper.deleteUtilsHn(param);
            	for(DistraumaHnsVO vo : hnList){
            		vo.setUtilsSeq(param.getUtilsSeq());
            		egovNctsRisk2CommonMapper.insertUtilsHn(vo);
            	}
            }
            List<DistraumaUtilsTimeVO> utilsTimeList = param.getUtilsTimeList();
            if(null != utilsTimeList){
            	egovNctsRisk2CommonMapper.deleteUtilsTime(param);
            	for(DistraumaUtilsTimeVO vo : utilsTimeList){
            		if(null != vo.getUtilsTimeHour() && ! "".equals(vo.getUtilsTimeHour())){
                		vo.setUtilsSeq(param.getUtilsSeq());
                		egovNctsRisk2CommonMapper.insertUtilsTime(vo);
            		}
            	}
            }
        }else if (ProcType.DELETE.equals(procType)) {
            egovNctsRisk2CommonMapper.deleteUtils(param);
            egovNctsRisk2CommonMapper.deleteUtilsHn(param);
        }else{
            throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
        }
    }
    
	@Override
	public List<HashMap<String, Object>> selectRiskHnList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectRiskHnListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectRiskHnList(pageVO);
	}

	@Override
	public List<HashMap<String, Object>> selectUtilsHnList(DistraumaHnsVO vo) throws Exception {
		return egovNctsRisk2CommonMapper.selectUtilsHnList(vo);
	}

	@Override
	public List<HashMap<String, Object>> selectUtilsTimeList(DistraumaUtilsTimeVO vo) throws Exception {
		return egovNctsRisk2CommonMapper.selectUtilsTimeList(vo);
	}
	
	@Override
	public List<HashMap<String, Object>> selectNoticeList(PageInfoVO searchVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectNoticeListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectNoticeList(searchVO);
	}

	@Override
	public HashMap<String, Object> selectNoticeDetail(DistraumaRiskNoticeVO param) throws Exception {
		HashMap<String, Object> rs = egovNctsRisk2CommonMapper.selectNoticeDetail(param);
        rs.put("NOTICE_CN", ParamUtils.reverseHtmlTag((String)rs.get("NOTICE_CN")));
        String fileView = FileViewMarkupBuilder.newInstance()
                .atchFileId(StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), ""))
                .wrapMarkup("p")
                .isIcon(true)
                .isSize(true)
                .build()
                .toString();
            rs.put("fileView", fileView);
            return rs;
	}
	
	@Override
	public void noticeProcess(DistraumaRiskNoticeVO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
        
        if (ProcType.INSERT.equals(procType)) {
            egovNctsRisk2CommonMapper.insertNotice(param);
        }else if (ProcType.UPDATE.equals(procType)) {
            egovNctsRisk2CommonMapper.updateNotice(param);
        }else if (ProcType.DELETE.equals(procType)) {
            egovNctsRisk2CommonMapper.deleteNotice(param);
        }else{
            throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
        }
	}

	@Override
	public List<HashMap<String, Object>> selectNoticeReplyList(DistraumaRiskNoticeReplyVO riskNoticeReplyVO) throws Exception {
		return egovNctsRisk2CommonMapper.selectNoticeReplyList(riskNoticeReplyVO);
	}
	
	@Override
	public void noticeReplyProcess(DistraumaRiskNoticeReplyVO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
        
        if (ProcType.INSERT.equals(procType)) {
            egovNctsRisk2CommonMapper.insertNoticeReply(param);
        }else if (ProcType.UPDATE.equals(procType)) {
            egovNctsRisk2CommonMapper.updateNoticeReply(param);
        }else if (ProcType.DELETE.equals(procType)) {
            egovNctsRisk2CommonMapper.deleteNoticeReply(param);
        }else{
            throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
        }
	}

	@Override
	public HashMap<String, Object> selectRiskHnfDetail(DistraumaRiskCommonVO param) throws Exception {
		return egovNctsRisk2CommonMapper.selectRiskHnfDetail(param);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRegisterList(PageInfoVO searchVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectRegisterListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectRegisterList(searchVO);
	}
	
	@Override
	public List<HashMap<String, Object>> selectRegisterList3(PageInfoVO searchVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectRegisterList3TotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectRegisterList3(searchVO);
	}
	
	
	
	@Override
	public List<HashMap<String, Object>> selectRegisterList2(PageInfoVO searchVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectRegisterList2TotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectRegisterList2(searchVO);
	}
	
	
	
	@Override
	public List<HashMap<String, Object>> selectFamilyList(PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> rs = egovNctsRisk2CommonMapper.selectFamilySeq(pageVO);
		if(null != rs) pageVO.setFamilySeq(rs.get("FAMILY_SEQ").toString());
		else return null;
		pageVO.setTotalRecordCount(10000);
        return egovNctsRisk2CommonMapper.selectFamilyList(pageVO);
	}
	
	@Override
	public List<HashMap<String, Object>> selectAgencyList(PageInfoVO searchVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectAgencyListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectAgencyList(searchVO);
	}
	
	@Override
	public List<HashMap<String, Object>> selectEmcList(PageInfoVO searchVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectEmcListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsRisk2CommonMapper.selectEmcList(searchVO);
	}

	@Override
	public List<HashMap<String, Object>> selectRiskDistSeList(String distSeq) throws Exception {
		
		return egovNctsRisk2CommonMapper.selectRiskDistSeList(distSeq);
	}

	@Override
	public List<HashMap<String, Object>> selectRisk2List(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsRisk2CommonMapper.selectRisk2ListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsRisk2CommonMapper.selectRisk2List(pageVO);
	}

	// 대량문자 대상자 등록
	@Override
	public void saveSmsSendListProc(DistraumaInitialConsultVO param) throws Exception {
		LOGGER.debug("DistraumaInitialConsultVO size :: " + param.getInintialConsultList().size());
		for(DistraumaSmsSendVO tempVo : param.getInintialConsultList()){
			LOGGER.debug("DistraumaInitialConsultVO :: " + tempVo.getRegisterSeq());
			egovNctsRisk2CommonMapper.insertSmsSendProc(tempVo);
		}
	}
	
	@Override
	public List<HashMap<String, Object>> selectCstiList(DistraumaInitialConsultVO param) throws Exception {
		return egovNctsRisk2CommonMapper.selectCstiList(param);
	}
	
}
