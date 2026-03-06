package egovframework.ncts.progrs3.common.service.impl;

import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.apache.commons.lang.StringUtils;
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
import egovframework.ncts.csti.common.mapper.EgovNctsCstiCommonMapper;
import egovframework.ncts.csti.common.vo.Csti01VO;
import egovframework.ncts.progrs3.common.mapper.EgovNctsProgrs3CommonMapper;
import egovframework.ncts.progrs3.common.service.EgovNctsProgrs3CommonService;
import egovframework.ncts.progrs3.common.vo.ProgrmAtdrnDetail03VO;
import egovframework.ncts.progrs3.common.vo.Progrs03VO;

@Service
public class EgovNctsProgrs3CommonServiceImpl implements EgovNctsProgrs3CommonService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsProgrs3CommonServiceImpl.class);
	
	@Autowired
	private EgovNctsProgrs3CommonMapper egovNctsProgrs3CommonMapper;
	
	@Autowired
	private EgovNctsCstiCommonMapper egovNctsCstiMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	

	@Override
    public List<HashMap<String, Object>> selectProgrs01List(PageInfoVO searchVO) throws Exception {
        int cnt = egovNctsProgrs3CommonMapper.selectProgrs01ListTotCnt(searchVO);
        searchVO.setTotalRecordCount(cnt);
        return egovNctsProgrs3CommonMapper.selectProgrs01List(searchVO);
    }

    @Override
    public HashMap<String, Object> selectProgrs01Detail(Progrs03VO vo) throws Exception {
    	HashMap<String, Object> rs=null;
    	if("1".equals(vo.getProgrmType())){
            rs = egovNctsProgrs3CommonMapper.selectProgrs01Detail(vo);
            rs.put("PROGRS_CN", ParamUtils.reverseHtmlTag((String)rs.get("PROGRS_CN")));
            String fileView = FileViewMarkupBuilder.newInstance()
					.atchFileId(StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), ""))
					.wrapMarkup("p")
					.isIcon(true)
					.isSize(true)
					.build()
					.toString();
			rs.put("fileView", fileView);
			
    	}else if("2".equals(vo.getProgrmType())){
            rs = egovNctsProgrs3CommonMapper.selectGrpProgrs01Detail(vo);
            rs.put("PROGRS_CN", ParamUtils.reverseHtmlTag((String)rs.get("PROGRS_CN")));
            String fileView = FileViewMarkupBuilder.newInstance()
					.atchFileId(StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), ""))
					.wrapMarkup("p")
					.isIcon(true)
					.isSize(true)
					.build()
					.toString();
			rs.put("fileView", fileView);
    	}
        return rs;
    }
    
    @Override
    public HashMap<String, Object> selectProgrm01Detail(Progrs03VO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsProgrs3CommonMapper.selectProgrm01Detail(vo);
        return rs;
    }

    @Override
    public HashMap<String, Object> selectProgrs01User(Progrs03VO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsProgrs3CommonMapper.selectProgrs01User(vo);
        return rs;
    }

    @Override
    public void progrs01Process(Progrs03VO param) throws Exception {
    	ProcType procType = ProcType.findByProcType(param.getProcType());
    	Csti01VO mntrUser = new Csti01VO();
    	param.setPageType(param.getPageType());
    	
	    if (ProcType.INSERT.equals(procType)) {
	    	egovNctsProgrs3CommonMapper.insertProgrs01(param);
			 
	       	 if("1".equals(param.getProgrmType())){
	       		HashMap<String,Object> user = egovNctsProgrs3CommonMapper.selectProgrs01User(param);	
	       		ProgrmAtdrnDetail03VO vo = new ProgrmAtdrnDetail03VO();
	       		String registSn = egovNctsProgrs3CommonMapper.selectMntrngUser(user.get("REGISTER_SEQ").toString());
	       		vo.setProgrmSeq(param.getProgrmSeq());
	       		vo.setProgrsSeq(param.getProgrsSeq());
	       		vo.setCenterCd(param.getCenterCd());
	       		vo.setAtndncStat("01");
	       		vo.setRegisterSeq(user.get("REGISTER_SEQ").toString());
	       		vo.setSn(registSn);
	       		egovNctsProgrs3CommonMapper.insertAtdrnDetail01(vo);
	       	 }else if("2".equals(param.getProgrmType())){
	       		for(ProgrmAtdrnDetail03VO vo : param.getAtdrnDetailList()){
	       			String registSn = egovNctsProgrs3CommonMapper.selectMntrngUser(vo.getRegisterSeq());
					vo.setProgrmSeq(param.getProgrmSeq());
					vo.setProgrsSeq(param.getProgrsSeq());
					vo.setCenterCd(param.getCenterCd());
					vo.setSn(registSn);
					egovNctsProgrs3CommonMapper.insertAtdrnDetail01(vo); 
	       		}
	       	 }
		    
	    }else if (ProcType.UPDATE.equals(procType)) {
	    	egovNctsProgrs3CommonMapper.updateProgrs01(param);
	    }else if (ProcType.DELETE.equals(procType)) {
	    	egovNctsProgrs3CommonMapper.deleteProgrs01(param);
	    }else{
	    	throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
	    }
	    
	    if (ProcType.INSERT.equals(procType)) {
	    	if("1".equals(param.getProgrmType())){
				HashMap<String,Object> user = egovNctsProgrs3CommonMapper.selectProgrs01User(param);
				String registSn = egovNctsProgrs3CommonMapper.selectMntrngUser(user.get("REGISTER_SEQ").toString());
				mntrUser.setClosingType(param.getClosingType());
				mntrUser.setMntrngAt(param.getMntrngAt());
				mntrUser.setProgrsDe(param.getProgrsDe());
				mntrUser.setPageType(param.getPageType());
				mntrUser.setRegisterSeq(user.get("REGISTER_SEQ").toString());
				mntrUser.setProgrsSeq(param.getProgrsSeq());
				mntrUser.setProgrmSeq(param.getProgrmSeq());
				mntrUser.setRegistSn(registSn);
				mntrUser.setCgiS(param.getCgiS());
				mntrUser.setCenterCd(param.getCenterCd());
				
				int cnt1 = egovNctsProgrs3CommonMapper.selectmntrngCnt01(mntrUser);
				if(cnt1 == 0){
					egovNctsProgrs3CommonMapper.insertCstiMntrng01_1(mntrUser);
				}
				String mntrng = egovNctsProgrs3CommonMapper.selectmntrng01(mntrUser);
				mntrUser.setMntrngSeq(mntrng);
				int cnt2 = egovNctsProgrs3CommonMapper.selectmntrng02(mntrUser);
				if(cnt2 == 0){
					egovNctsProgrs3CommonMapper.insertMntrngComplt(mntrUser);
				}
				if(param.getClosingType() == null){
						if("02".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring01(mntrUser);
						}else if("03".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring02(mntrUser);
						}else if("04".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring03(mntrUser);
							egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
							egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
						}
				}else if(param.getClosingType() != null){
					 if("01".equals(param.getProgrsCounType())){
						 egovNctsProgrs3CommonMapper.updateRecvryMonitoring_00(mntrUser);
					}else if("02".equals(param.getProgrsCounType())){ 
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring04(mntrUser);
						egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
						egovNctsProgrs3CommonMapper.updateregistSn(mntrUser);
						egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
					}else if("03".equals(param.getProgrsCounType())){
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring05(mntrUser);
						egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
						egovNctsProgrs3CommonMapper.updateregistSn(mntrUser);
						egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
					}else if("04".equals(param.getProgrsCounType())){
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring06(mntrUser);
						egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
					}
				}		   	
			}else if("2".equals(param.getProgrmType())){
				for(ProgrmAtdrnDetail03VO vo : param.getAtdrnDetailList()){
					mntrUser.setClosingType(param.getClosingType());
					mntrUser.setMntrngAt(param.getMntrngAt());
					mntrUser.setPageType(param.getPageType());
					mntrUser.setRegisterSeq(vo.getRegisterSeq());
					mntrUser.setProgrsSeq(param.getProgrsSeq());
					mntrUser.setProgrmSeq(param.getProgrmSeq());
					String registSn = egovNctsProgrs3CommonMapper.selectMntrngUser(vo.getRegisterSeq());
					mntrUser.setRegistSn(registSn);
					mntrUser.setVas(vo.getAtdrnVas());
					mntrUser.setCenterCd(param.getCenterCd());
					//종결 및 완전종결
					int cnt1 = egovNctsProgrs3CommonMapper.selectmntrngCnt01(mntrUser);
					if(cnt1 == 0){
						egovNctsProgrs3CommonMapper.insertCstiMntrng01_1(mntrUser);
					}
					String mntrng = egovNctsProgrs3CommonMapper.selectmntrng01(mntrUser);
					mntrUser.setMntrngSeq(mntrng);
					int cnt2 = egovNctsProgrs3CommonMapper.selectmntrng02(mntrUser);
					if(cnt2 == 0){
						egovNctsProgrs3CommonMapper.insertMntrngComplt(mntrUser);
					}
				
					if(param.getClosingType() == null){
						if("02".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring01(mntrUser);
						}else if("03".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring02(mntrUser);
						}else if("04".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring03(mntrUser);
							egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
							egovNctsProgrs3CommonMapper.updateregistSn(mntrUser);
							egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
						}
					}else if(param.getClosingType() != null){
						if("01".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring_00(mntrUser);
						}else if("02".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring04(mntrUser);
							egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
							egovNctsProgrs3CommonMapper.updateregistSn(mntrUser);
							egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
						}else if("03".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring05(mntrUser);
							egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
							egovNctsProgrs3CommonMapper.updateregistSn(mntrUser);
							egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
						}else if("04".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring06(mntrUser);
							egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
							egovNctsProgrs3CommonMapper.updateregistSn(mntrUser);
							egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
						}
					}	
				}
			}
	    }else if (ProcType.UPDATE.equals(procType)) {
	    	if("1".equals(param.getProgrmType())){
				HashMap<String,Object> user = egovNctsProgrs3CommonMapper.selectProgrs01User(param);
				String registSn = egovNctsProgrs3CommonMapper.selectMntrngUser(user.get("REGISTER_SEQ").toString());
				mntrUser.setClosingType(param.getClosingType());
				mntrUser.setMntrngAt(param.getMntrngAt());
				mntrUser.setProgrsDe(param.getProgrsDe());
				mntrUser.setPageType(param.getPageType());
				mntrUser.setRegisterSeq(user.get("REGISTER_SEQ").toString());
				mntrUser.setProgrsSeq(param.getProgrsSeq());
				mntrUser.setProgrmSeq(param.getProgrmSeq());
				mntrUser.setRegistSn(registSn);
				mntrUser.setCgiS(param.getCgiS());
				mntrUser.setCenterCd(param.getCenterCd());
				
				String mntrng = egovNctsCstiMapper.selectmntrng01(mntrUser);
				mntrUser.setMntrngSeq(mntrng);
				
				if("02".equals(param.getProgrsCounType())){
					egovNctsProgrs3CommonMapper.updateRecvryMonitoring07(mntrUser);
				}else if("03".equals(param.getProgrsCounType())){
					egovNctsProgrs3CommonMapper.updateRecvryMonitoring08(mntrUser);
				}else if("04".equals(param.getProgrsCounType())){
					egovNctsProgrs3CommonMapper.updateRecvryMonitoring09(mntrUser);
				}
				
				if(param.getClosingType() == null){
						if("02".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring07(mntrUser);
						}else if("03".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring08(mntrUser);
						}else if("04".equals(param.getProgrsCounType())){
							egovNctsProgrs3CommonMapper.updateRecvryMonitoring09(mntrUser);
						}
				}else if(param.getClosingType() != null){
					 if("01".equals(param.getProgrsCounType())){
						 egovNctsProgrs3CommonMapper.updateRecvryMonitoring_00(mntrUser);
					}else if("02".equals(param.getProgrsCounType())){
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring04(mntrUser);
						egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
						egovNctsProgrs3CommonMapper.updateregistSn(mntrUser);
						egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
					}else if("03".equals(param.getProgrsCounType())){
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring05(mntrUser);
						egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
						egovNctsProgrs3CommonMapper.updateregistSn(mntrUser);
						egovNctsProgrs3CommonMapper.updateProgrmComplt(mntrUser);
					}else if("04".equals(param.getProgrsCounType())){
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring06(mntrUser);
						egovNctsProgrs3CommonMapper.updateMntrngComplt(mntrUser);
					}
					/* if("01".equals(param.getProgrsCounType())){
						 egovNctsCstiMapper.updateRecvryMonitoring_00(mntrUser);
					}else if("02".equals(param.getProgrsCounType())){
						egovNctsCstiMapper.updateRecvryMonitoring10(mntrUser);
					}else if("03".equals(param.getProgrsCounType())){
						egovNctsCstiMapper.updateRecvryMonitoring11(mntrUser);
					}else if("04".equals(param.getProgrsCounType())){
						egovNctsCstiMapper.updateRecvryMonitoring12(mntrUser);
					}*/
				}	   	
			}else if("2".equals(param.getProgrmType())){
				for(ProgrmAtdrnDetail03VO vo : param.getAtdrnDetailList()){
					mntrUser.setClosingType(param.getClosingType());
					mntrUser.setMntrngAt(param.getMntrngAt());
					mntrUser.setPageType(param.getPageType());
					mntrUser.setRegisterSeq(vo.getRegisterSeq());
					mntrUser.setProgrsSeq(param.getProgrsSeq());
					mntrUser.setProgrmSeq(param.getProgrmSeq());
					String registSn = egovNctsProgrs3CommonMapper.selectMntrngUser(vo.getRegisterSeq());
					mntrUser.setRegistSn(registSn);
					mntrUser.setVas(vo.getAtdrnVas());
					mntrUser.setCenterCd(param.getCenterCd());
					//종결 및 완전종결
					
					String mntrng = egovNctsCstiMapper.selectmntrng01(mntrUser);
					mntrUser.setMntrngSeq(mntrng);
					
					if("02".equals(param.getProgrsCounType())){
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring07(mntrUser);
					}else if("03".equals(param.getProgrsCounType())){
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring08(mntrUser);
					}else if("04".equals(param.getProgrsCounType())){
						egovNctsProgrs3CommonMapper.updateRecvryMonitoring09(mntrUser);
					}
					
					/*if(param.getClosingType() == null){
						if("02".equals(param.getProgrsCounType())){
							egovNctsCstiMapper.updateRecvryMonitoring07(mntrUser);
						}else if("03".equals(param.getProgrsCounType())){
							egovNctsCstiMapper.updateRecvryMonitoring08(mntrUser);
						}else if("04".equals(param.getProgrsCounType())){
							egovNctsCstiMapper.updateRecvryMonitoring09(mntrUser);
						}
					}else if(param.getClosingType() != null){
						if("01".equals(param.getProgrsCounType())){
							 egovNctsCstiMapper.updateRecvryMonitoring_001(mntrUser);
						}else if("02".equals(param.getProgrsCounType())){
							egovNctsCstiMapper.updateRecvryMonitoring10(mntrUser);
						}else if("03".equals(param.getProgrsCounType())){
							egovNctsCstiMapper.updateRecvryMonitoring11(mntrUser);
						}else if("04".equals(param.getProgrsCounType())){
							egovNctsCstiMapper.updateRecvryMonitoring12(mntrUser);
						}
					}	*/
				}
			}
	    }
    }
    
    @Override
    public List<HashMap<String, Object>> selectAtdrnDetail01List(ProgrmAtdrnDetail03VO searchVO) throws Exception {
        return egovNctsProgrs3CommonMapper.selectAtdrnDetail01List(searchVO);
    }
    
    @Override
    public void atdrnDetail01Process(ProgrmAtdrnDetail03VO param) throws Exception {
        ProcType procType = ProcType.findByProcType(param.getProcType());
            
        if (ProcType.INSERT.equals(procType)) {
        	egovNctsProgrs3CommonMapper.insertAtdrnDetail01(param);
        }else if (ProcType.UPDATE.equals(procType)) {
        	egovNctsProgrs3CommonMapper.updateAtdrnDetail01(param);
        }else if (ProcType.DELETE.equals(procType)) {
        	egovNctsProgrs3CommonMapper.deleteAtdrnDetail01(param);
        }else{
            throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
        }
    }
    
    @Override
    public HashMap<String, Object> selectAtdrnDetail01Detail(ProgrmAtdrnDetail03VO vo) throws Exception {
        HashMap<String, Object> rs = egovNctsProgrs3CommonMapper.selectAtdrnDetail01Detail(vo);
        return rs;
    }

	@Override
	public List<HashMap<String, Object>> selectProgrsMntrng01List(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsProgrs3CommonMapper.selectProgrsMntrng01ListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
        return egovNctsProgrs3CommonMapper.selectProgrsMntrng01List(pageVO);
	}
}
