package egovframework.ncts.stat.common.service.impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.Map.Entry;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.Sha256Crypto;
import egovframework.com.service.CommonCodeService;
import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.cmm.sys.center2.mapper.EgovNctsSysCenter2Mapper;
import egovframework.ncts.cmm.sys.excelDown.mapper.EgovNctsSysExcelDownMapper;
import egovframework.ncts.cmm.sys.user.mapper.EgovNctsSysUserMapper;
import egovframework.ncts.cmm.sys.user2.mapper.EgovNctsSysUser2Mapper;
import egovframework.ncts.idrt.edu.mapper.EgovNctsIdrtEduMapper;
import egovframework.ncts.recvry2.archive.mapper.EgovNctsArchiveMapper;
import egovframework.ncts.recvry2.sojinprogrs.mapper.EgovNctsRecvry2SojinStsfdgMapper;
import egovframework.ncts.risk.spt.mapper.EgovNctsMsfrtnRegisterAllMapper;
import egovframework.ncts.stat.common.service.EgovNctsStatCommonService;
import egovframework.ncts.stat.dist.mapper.EgovNctsStatDistMapper;
import egovframework.ncts.stat.idrt.mapper.EgovNctsStatIdrtMapper;
import egovframework.ncts.stat.onlinesojin.mapper.EgovNctsStatRecvry2OnlineSojinMapper;
import egovframework.ncts.stat.rcept.mapper.EgovNctsStatRceptMapper;
import egovframework.ncts.stat.recvry2.mapper.EgovNctsStatRecvry2Mapper;
import egovframework.ncts.stat.recvry2n.mapper.EgovNctsStatRecvry2nMapper;
import egovframework.ncts.stat.recvry2n.service.EgovNctsStatRecvry2nService;
import egovframework.ncts.stat.relief.mapper.EgovNctsStatReliefBusMapper;
import egovframework.ncts.stat.risk.mapper.EgovNctsStatRiskMapper;
import egovframework.ncts.stat.risk.vo.RiskVO;
import egovframework.ncts.stat.risk2.mapper.EgovNctsStatRisk2Mapper;
import egovframework.ncts.stat.sojinrecvry2.mapper.EgovNctsStatSojinRecvry2Mapper;

@Service
public class EgovNctsStatCommonServiceImpl implements EgovNctsStatCommonService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStatCommonServiceImpl.class);
	
	@Autowired
	private CommonCodeService commonCodeService;
	
	@Autowired
	private EgovNctsStatSojinRecvry2Mapper sojinRecvry2Mapper;
	
	@Autowired
	private EgovNctsSysUser2Mapper sysUser2Mapper;
	
	@Autowired
	private EgovNctsSysCenter2Mapper sysCenterMapper;
	
	@Autowired
	private EgovNctsArchiveMapper archiveMapper;
	
	@Autowired
	private EgovNctsStatRceptMapper statRceptMapper;

	@Autowired
	private EgovNctsStatDistMapper statDistMapper;
	
	@Autowired
	private EgovNctsStatRiskMapper statRiskMapper;
	
	@Autowired
	private EgovNctsStatRecvry2Mapper statRecvry2Mapper;
	
	@Autowired
	private EgovNctsStatIdrtMapper statIdrtMapper;
	
	@Autowired
	private EgovNctsSysUserMapper sysUserMapper;
	
	@Autowired
	private EgovNctsRecvry2SojinStsfdgMapper Recvry2SojinStsfdgMapper;

	@Autowired
	private EgovNctsIdrtEduMapper idrtEduMapper;
	
	@Autowired
	private EgovNctsMsfrtnRegisterAllMapper EgovNctsMsfrtnRegisterAllMapper;
	
	@Autowired
	private EgovNctsStatRisk2Mapper statRisk2Mapper;
	
	@Autowired
	private EgovNctsSysExcelDownMapper excelDownMapper;
	
	@Autowired
	private EgovNctsStatRecvry2OnlineSojinMapper egovNctsStatRecvry2OnlineSojinMapper;
	
	@Autowired
	private EgovNctsStatRecvry2nService grprRecvry2nService;
	
	@Autowired
	private EgovNctsStatRecvry2nMapper grprRecvry2nMapper;
	
	@Autowired
	private EgovNctsStatReliefBusMapper egovNctsStatReliefBusMapper;

	
	@Override
	public HashMap<String, Object> selectCommonStat(PageInfoVO vo) throws Exception {
		HashMap<String, Object> rs = new HashMap<>();
		HashMap<String, Object> paramMap = new HashMap<>();
		String fileName = "";
		String templateFile = "";
		

		if(null != vo.getsGubun()){
			if(vo.getsGubun().equals("01")) paramMap.put("dateSe", vo.getsYear()+"년");
			else if(vo.getsGubun().equals("02")) paramMap.put("dateSe", vo.getsYear()+"년 "+vo.getsMonth()+"월");
			else if(vo.getsGubun().equals("03")) paramMap.put("dateSe", vo.getsDate01()+" ~ "+vo.getsDate02());
			else if(vo.getsGubun().equals("04")) paramMap.put("dateSe", vo.getsDate03()+" ~ "+vo.getsDate04());
		}
		
		//파일 분기처리
		if(null != vo.getExcelPageNm()){
			if(vo.getExcelPageNm().equals("statRcept01")){
				paramMap.put("stat01",statRceptMapper.selectRceptStat001(vo));
				paramMap.put("stat02",statRceptMapper.selectRceptStat002(vo));
				paramMap.put("stat03",statRceptMapper.selectRceptStat003(vo));
				paramMap.put("stat04",statRceptMapper.selectRceptStat004(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRcept01.xlsx";
			}else if(vo.getExcelPageNm().equals("statDist01")){
				paramMap.put("stat01",statDistMapper.selectDistStat001(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statDist01.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk01")){
				paramMap.put("stat01",statRiskMapper.selectRiskStat0101(vo));
				paramMap.put("stat02",statRiskMapper.selectRiskStat0102(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk01.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk02")){
				RiskVO stat01 = statRiskMapper.selectRiskStat0201(vo);
				if(null != stat01){
					int tmp = statRiskMapper.selectRiskStatRegistCnt0201(vo);
					stat01.setRegistCnt(tmp);
				}
				paramMap.put("stat01",stat01);
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk02.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk03")){
				paramMap.put("stat01",statRiskMapper.selectRiskStat0301(vo));
				paramMap.put("stat02",statRiskMapper.selectRiskStat0302(vo));
				paramMap.put("stat03",statRiskMapper.selectRiskStat0303(vo));
				paramMap.put("stat04",statRiskMapper.selectRiskStat0304(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk03.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk04")){
				paramMap.put("stat01",statRiskMapper.selectRiskStat0401(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk04.xlsx";
			}else if(vo.getExcelPageNm().equals("statRiskCovid01")){
				paramMap.put("stat01",statRisk2Mapper.selectRisk2CovidRegisterStat(vo));
				paramMap.put("stat02",statRisk2Mapper.selectRisk2CovidRegisterStat2(vo));
				paramMap.put("stat03",statRisk2Mapper.selectRisk2CovidRegisterStat3(vo));
				paramMap.put("stat04",statRisk2Mapper.selectRisk2CovidRegisterStat4(vo));
				paramMap.put("stat05",statRisk2Mapper.selectRisk2CovidRegisterStat5(vo));
				paramMap.put("stat06",statRisk2Mapper.selectRisk2CovidRegisterStat6(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRiskCovid01.xlsx";
			}else if(vo.getExcelPageNm().equals("statEval01")){
				paramMap.put("stat01",statRecvry2Mapper.selectRecvry2Stat0401(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statEval01.xlsx";
			}else if(vo.getExcelPageNm().equals("statRecvry01")){
				paramMap.put("stat00",statRecvry2Mapper.selectRecvry2Stat0100(vo));
				paramMap.put("stat01",statRecvry2Mapper.selectRecvry2Stat0101(vo));
				paramMap.put("stat02",statRecvry2Mapper.selectRecvry2Stat0102(vo));
				paramMap.put("stat03",statRecvry2Mapper.selectRecvry2Stat0103(vo));
				paramMap.put("stat04",statRecvry2Mapper.selectRecvry2Stat0104(vo));
				paramMap.put("stat05",statRecvry2Mapper.selectRecvry2Stat0201(vo));
				paramMap.put("stat06",statRecvry2Mapper.selectRecvry2Stat0202(vo));
				paramMap.put("stat07",statRecvry2Mapper.selectRecvry2Stat0203(vo));
				paramMap.put("stat08",statRecvry2Mapper.selectRecvry2StatGrp0101(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRecvry01.xlsx";
			}else if(vo.getExcelPageNm().equals("statRecvry02")){
				paramMap.put("stat01",statRecvry2Mapper.selectRecvry2Stat0301(vo));
				paramMap.put("statRs01",statRecvry2Mapper.selectRecvry2Stat0301Result(vo));
				paramMap.put("stat02",statRecvry2Mapper.selectRecvry2Stat0302(vo));
				paramMap.put("statRs02",statRecvry2Mapper.selectRecvry2Stat0302Result(vo));
				vo.setProgrmType("1");
				paramMap.put("stat0101A",statRecvry2Mapper.selectRecvry2Stat030101(vo));
				paramMap.put("stat0102A",statRecvry2Mapper.selectRecvry2Stat030102(vo));
				paramMap.put("stat0103A",statRecvry2Mapper.selectRecvry2Stat030103(vo));
				vo.setProgrmType("2");
				paramMap.put("stat0101B",statRecvry2Mapper.selectRecvry2Stat030101(vo));
				paramMap.put("stat0102B",statRecvry2Mapper.selectRecvry2Stat030102(vo));
				paramMap.put("stat0103B",statRecvry2Mapper.selectRecvry2Stat030103(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRecvry02.xlsx";
			}else if(vo.getExcelPageNm().equals("statIdrt01")){
				paramMap.put("stat01",statIdrtMapper.selectIdrtStat0101(vo));
				paramMap.put("stat02",statIdrtMapper.selectIdrtStat0102(vo));
				paramMap.put("stat03",statIdrtMapper.selectIdrtStat0103(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statIdrt01.xlsx";
			}else if(vo.getExcelPageNm().equals("statIdrt02")){
				paramMap.put("stat01",statIdrtMapper.selectIdrtStat0201(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statIdrt02.xlsx";
			}else if(vo.getExcelPageNm().equals("statIdrt03")){
				paramMap.put("stat01",statIdrtMapper.selectIdrtStat0301(vo));
				paramMap.put("stat02",statIdrtMapper.selectIdrtStat0302(vo));
				paramMap.put("stat03",statIdrtMapper.selectIdrtStat0303(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statIdrt03.xlsx";
			}else if(vo.getExcelPageNm().equals("statIdrt04")){
				paramMap.put("stat01",statIdrtMapper.selectIdrtStat0401(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statIdrt04.xlsx";
			}else if(vo.getExcelPageNm().equals("statIdrt05")){
				paramMap.put("stat01",statIdrtMapper.selectIdrtStat0501(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statIdrt05.xlsx";
			}else if(vo.getExcelPageNm().equals("statIdrt06")){
				paramMap.put("stat01",statIdrtMapper.selectIdrtStat0601(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statIdrt06.xlsx";
			}else if(vo.getExcelPageNm().equals("stsfdgList")){
				paramMap.put("stat01",Recvry2SojinStsfdgMapper.selectStsfdgList2(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "stsfdgList.xlsx";
			}else if(vo.getExcelPageNm().equals("registerAll")){
		        vo.setRecordCountPerPage(99999);
				paramMap.put("rsList",EgovNctsMsfrtnRegisterAllMapper.selectMsfrtnRegisterAllList(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "msfrtnRegisterAllList.xlsx";
			}else if(vo.getExcelPageNm().equals("userAll")){
		        vo.setRecordCountPerPage(99999);
		        List<HashMap<String, Object>> rsTp = sysUserMapper.selectUserList(vo);
				for(HashMap<String, Object> tmp : rsTp){
					if(Sha256Crypto.authenticate(Sha256Crypto.INIT_PWD, (String) tmp.get("USER_PWD"))) tmp.put("INIT_PW_STAT", "Y");
					else tmp.put("INIT_PW_STAT", "N");
				}
				paramMap.put("rsList",rsTp);
				fileName = vo.getExcelFileNm();
				templateFile = "userAllList.xlsx";
			}else if(vo.getExcelPageNm().equals("userAll2")){
		        vo.setRecordCountPerPage(99999);
		        List<HashMap<String, Object>> rsTp = sysUser2Mapper.selectUserList(vo);
				for(HashMap<String, Object> tmp : rsTp){
					if(Sha256Crypto.authenticate(Sha256Crypto.INIT_PWD, (String) tmp.get("USER_PWD"))) tmp.put("INIT_PW_STAT", "Y");
					else tmp.put("INIT_PW_STAT", "N");
				}
				paramMap.put("rsList",rsTp);
				fileName = vo.getExcelFileNm();
				templateFile = "userAllList.xlsx";
			}else if(vo.getExcelPageNm().equals("mngrAll")){
		        vo.setRecordCountPerPage(99999);
		        List<HashMap<String, Object>> rsTp = sysCenterMapper.selectUserList(vo);
				for(HashMap<String, Object> tmp : rsTp){
					if(Sha256Crypto.authenticate(Sha256Crypto.INIT_PWD, (String) tmp.get("USER_PWD"))) tmp.put("INIT_PW_STAT", "Y");
					else tmp.put("INIT_PW_STAT", "N");
				}
				paramMap.put("rsList",rsTp);
				fileName = vo.getExcelFileNm();
				templateFile = "userAllList.xlsx";
			}else if(vo.getExcelPageNm().equals("eduAppliList")){
		        vo.setRecordCountPerPage(99999);
		        
		        List<HashMap<String, Object>> rsTp = idrtEduMapper.selectEduApplicantListExcel(vo);
		        
				for(HashMap<String, Object> tmp : rsTp){
					if(null!=tmp.get("APPL_STAT")){
						if(tmp.get("APPL_STAT").equals("Y")) tmp.put("APPL_STAT_TXT", "승인");
						else tmp.put("APPL_STAT_TXT", "반려");
					}
					ArrayList<String> tp = new ArrayList<>();
					if(null!=tmp.get("EDU_SUPORT_AREAS01")) tp.add((String) tmp.get("EDU_SUPORT_AREAS01_TXT"));
					if(null!=tmp.get("EDU_SUPORT_AREAS02")) tp.add((String) tmp.get("EDU_SUPORT_AREAS02_TXT"));
					if(null!=tmp.get("EDU_SUPORT_AREAS03")) tp.add((String) tmp.get("EDU_SUPORT_AREAS03_TXT"));
					if(null!=tmp.get("EDU_SUPORT_AREAS04")) tp.add((String) tmp.get("EDU_SUPORT_AREAS04_TXT"));
					if(null!=tmp.get("EDU_SUPORT_AREAS05")) tp.add((String) tmp.get("EDU_SUPORT_AREAS05_TXT"));
					if(null!=tmp.get("EDU_SUPORT_AREAS06")) tp.add((String) tmp.get("EDU_SUPORT_AREAS06_TXT"));
					tmp.put("EDU_SUPORT_AREAS", tp.toString().replace("[", "").replace("]", ""));
					
					ArrayList<String> tp2 = new ArrayList<>();
					if(null!=tmp.get("EDU_QUALIFICATION01")) tp2.add((String) tmp.get("EDU_QUALIFICATION01_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION02")) tp2.add((String) tmp.get("EDU_QUALIFICATION02_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION03")) tp2.add((String) tmp.get("EDU_QUALIFICATION03_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION04")) tp2.add((String) tmp.get("EDU_QUALIFICATION04_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION05")) tp2.add((String) tmp.get("EDU_QUALIFICATION05_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION06")) tp2.add((String) tmp.get("EDU_QUALIFICATION06_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION07")) tp2.add((String) tmp.get("EDU_QUALIFICATION07_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION08")) tp2.add((String) tmp.get("EDU_QUALIFICATION08_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION09")) tp2.add((String) tmp.get("EDU_QUALIFICATION09_TXT"));
					if(null!=tmp.get("EDU_QUALIFICATION10")) tp2.add((String) tmp.get("EDU_QUALIFICATION10_TXT"));
					tmp.put("EDU_QUALIFICATIONS", tp2.toString().replace("[", "").replace("]", ""));
				}
				
				paramMap.put("rsList",rsTp);
				fileName = vo.getExcelFileNm();
				templateFile = "eduAppliList.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk201")){
				paramMap.put("stat01",statRisk2Mapper.selectRisk2Stat0101(vo));
				paramMap.put("stat02",statRisk2Mapper.selectRisk2Stat0102(vo));
				paramMap.put("stat03",statRisk2Mapper.selectRisk2Stat0103(vo));
				paramMap.put("stat04",statRisk2Mapper.selectRisk2Stat0104(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk201.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk202")){
				paramMap.put("stat01",statRisk2Mapper.selectRisk2Stat0201(vo));
				paramMap.put("stat02",statRisk2Mapper.selectRisk2Stat0202(vo));
				paramMap.put("stat03",statRisk2Mapper.selectRisk2Stat0203(vo));
				paramMap.put("stat04",statRisk2Mapper.selectRisk2Stat0204(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk202.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk203")){
				paramMap.put("stat01",statRisk2Mapper.selectRisk2Stat0301(vo));
				paramMap.put("stat02",statRisk2Mapper.selectRisk2Stat0302(vo));
				paramMap.put("stat03",statRisk2Mapper.selectRisk2Stat0303(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk203.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk204")){
				paramMap.put("stat01",statRisk2Mapper.selectRisk2Stat0401(vo));
				paramMap.put("stat02",statRisk2Mapper.selectRisk2Stat0402(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk204.xlsx";
			}else if(vo.getExcelPageNm().equals("statRisk205")){
				paramMap.put("stat01",statRisk2Mapper.selectRisk2Stat0501(vo));
				paramMap.put("stat02",statRisk2Mapper.selectRisk2Stat0502(vo));
				//paramMap.put("stat03",statRisk2Mapper.selectRisk2Stat0503(vo));
				paramMap.put("stat04",statRisk2Mapper.selectRisk2Stat0504(vo));
				paramMap.put("stat051",statRisk2Mapper.selectRisk2Stat05051(vo));
				paramMap.put("stat052",statRisk2Mapper.selectRisk2Stat05052(vo));
				paramMap.put("stat06",statRisk2Mapper.selectRisk2Stat0506(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRisk205.xlsx";
			}else if(vo.getExcelPageNm().equals("statRiskWrte401")){
				paramMap.put("stat01",statRisk2Mapper.selectRisk2WrteStat71(vo));
				paramMap.put("stat02",statRisk2Mapper.selectRisk2WrteStat72(vo));
				paramMap.put("stat03",statRisk2Mapper.selectRisk2WrteStat73(vo));
				paramMap.put("stat04",statRisk2Mapper.selectRisk2WrteStat74(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRiskWrte401.xlsx";
			}else if(vo.getExcelPageNm().equals("statRiskWrte402")){
				paramMap.put("stat01",statRisk2Mapper.selectRisk2WrteStat71(vo));
				paramMap.put("stat02",statRisk2Mapper.selectRisk2WrteStat72(vo));
				paramMap.put("stat03",statRisk2Mapper.selectRisk2WrteStat73(vo));
				paramMap.put("stat04",statRisk2Mapper.selectRisk2WrteStat74(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statRiskWrte402.xlsx";
			}else if(vo.getExcelPageNm().equals("archiveExcel")){
				paramMap.put("stat01",archiveMapper.selectArchiveExcel2(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "archiveExcel.xlsx";
			}else if(vo.getExcelPageNm().equals("statSojinRecvry01")){
				paramMap.put("stat00",sojinRecvry2Mapper.selectSojinRecvry2Stat0100(vo));
				paramMap.put("stat01",sojinRecvry2Mapper.selectSojinRecvry2Stat0101(vo));
				paramMap.put("stat02",sojinRecvry2Mapper.selectSojinRecvry2Stat0102(vo));
				paramMap.put("stat03",sojinRecvry2Mapper.selectSojinRecvry2Stat0103(vo));
				paramMap.put("stat04",sojinRecvry2Mapper.selectSojinRecvry2Stat0104(vo));
				paramMap.put("stat05",sojinRecvry2Mapper.selectSojinRecvry2Stat0105(vo));
				paramMap.put("stat06",sojinRecvry2Mapper.selectSojinRecvry2Stat0106(vo));
				paramMap.put("stat07",sojinRecvry2Mapper.selectSojinRecvry2Stat0107(vo));
				paramMap.put("stat08",sojinRecvry2Mapper.selectSojinRecvry2Stat0108(vo));
				paramMap.put("stat09",sojinRecvry2Mapper.selectSojinRecvry2Stat0109(vo));
				paramMap.put("stat10",sojinRecvry2Mapper.selectSojinRecvry2Stat0110(vo));
				paramMap.put("stat11",sojinRecvry2Mapper.selectSojinRecvry2Stat0111(vo));
				paramMap.put("stat12",sojinRecvry2Mapper.selectSojinRecvry2Stat0112(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statSojinRecvry01.xlsx";
			}else if(vo.getExcelPageNm().equals("statSojinRecvry02")){
				paramMap.put("stat00",sojinRecvry2Mapper.selectSojinRecvry2Stat0200(vo));
				paramMap.put("stat00R",sojinRecvry2Mapper.selectSojinRecvry2Stat0200R(vo));
				paramMap.put("stat01",sojinRecvry2Mapper.selectSojinRecvry2Stat0201(vo));
				paramMap.put("stat01R",sojinRecvry2Mapper.selectSojinRecvry2Stat0201R(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statSojinRecvry02.xlsx";
			}else if(vo.getExcelPageNm().equals("excelDownLoad")){
				paramMap.put("stat00",excelDownMapper.selectExcelAllList(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "excelDownLoad.xlsx";
			}else if(vo.getExcelPageNm().equals("stOnlineSojin001")){
				paramMap.put("stat0101",egovNctsStatRecvry2OnlineSojinMapper.selectRecvry2OnlineSojinStat0101(vo));
				paramMap.put("stat0103",egovNctsStatRecvry2OnlineSojinMapper.selectRecvry2OnlineSojinStat0103(vo));
				paramMap.put("stat0104",egovNctsStatRecvry2OnlineSojinMapper.selectRecvry2OnlineSojinStat0104(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "stOnlineSojin001.xlsx";
			}else if(vo.getExcelPageNm().equals("stOnlineSojin002")){
				paramMap.put("stat0201",egovNctsStatRecvry2OnlineSojinMapper.selectRecvry2OnlineSojinStat0201(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "stOnlineSojin002.xlsx";
				
			}else if(vo.getExcelPageNm().equals("statRecvry2n01")){
				List<HashMap<String, Object>> ncts124 = commonCodeService.getCodeByGroup("NCTS124");
				List<HashMap<String, Object>> dmh24 = commonCodeService.getCodeByGroup("DMH24");
				
				Map<String, Object> tempMap = new HashMap<>();
				for(Map<String, Object> map1 : ncts124) {	//모든 항목 빈 map으로 초기화
					String code1 = (String) map1.get("CODE");
					for(Map<String, Object> map2 : dmh24) {
						String code2 = (String) map2.get("CODE");
						paramMap.put("stat_"+code1+"_"+code2, new HashMap<>());	//stat_{재난코드}_{직종코드} 		: 재난별 통계
						paramMap.put("stat_"+code1+"_00", new HashMap<>()); //stat_{재난코드}_00				: 재난별 합계
						paramMap.put("stat_all"+"_"+code2, new HashMap<>()); //stat_전체재난_{직종코드}			: 전체재난별 통계
					}
				}
				
				Map<String, Object> result = new HashMap<>();
				String distCd = vo.getDistCd();
				if(distCd != null && !"".equals(distCd)) {
					result.put("stat_"+distCd, grprRecvry2nMapper.selectRecvry2nStat001(vo));
				}else {
					for(Map<String, Object> map : ncts124) {
						String code = (String) map.get("CODE");
						vo.setCode(code);
						//재난별 통계 데이터
						result.put("stat_"+code, grprRecvry2nMapper.selectRecvry2nStat001(vo));	//stat_{재난코드}
					}
				}
				
				for(Map<String, Object> map : dmh24) {
					String code = (String) map.get("CODE");
					Set<Entry<String, Object>> entrySet = result.entrySet();
					for(Entry<String, Object> entry : entrySet) {
						String entryKey = entry.getKey();
						List<Map<String, Object>> list = (List<Map<String, Object>>) entry.getValue();
						
						for(Map<String, Object> statMap : list) {
							String applcntJob = (String) statMap.get("APPLCNT_JOB");
							if(code.equals(applcntJob)) {
								paramMap.put(entryKey+"_"+code, statMap);	//stat_{재난코드}_{직종코드}
								tempMap = statMap;
							}
						}
					}
				}
				
				//재난별 합계
				Map<String, Object> resultTotal = grprRecvry2nService.totalRecvry2nStat001(result);
				Set<Entry<String, Object>> resultTotalEntrySet = resultTotal.entrySet();
				for(Entry<String, Object> resultTotalEntry : resultTotalEntrySet) {
					String key = resultTotalEntry.getKey();
					Map<String, Object> valueMap = (Map<String, Object>) resultTotalEntry.getValue();
					paramMap.put(key+"_00", valueMap);	//stat_재난코드_00
				}
				
				//전체재난 통계
				List<HashMap<String, Object>> resultAll = grprRecvry2nMapper.selectAllRecvry2nStat001(vo);
				for(Map<String, Object> statAllMap : resultAll) {
					String applcntJob = (String) statAllMap.get("APPLCNT_JOB");
					paramMap.put("stat_all_"+applcntJob, statAllMap);	//stat_all_{직종코드}
				}
				
				//전체재난 합계
				Map<String, Object> resultAllTotal = grprRecvry2nService.totalAllRecvry2nStat001(result);
				paramMap.put("stat_all_00", resultAllTotal);
				
				for (String key : tempMap.keySet()) {
					tempMap.put(key, 0);
		        }
				
				for(String key : paramMap.keySet()) {
					Map<String, Object> valueMap = (Map<String, Object>) paramMap.get(key);
					if(valueMap.isEmpty()) {
						paramMap.put(key, tempMap);	//리스트에 없는 항목 모든 항목 0으로 설정
					}
				}
				
				fileName = vo.getExcelFileNm();
				templateFile = "statRecvry2n01.xlsx";
			}else if(vo.getExcelPageNm().equals("statReliefBus01")){
				paramMap.put("stat00",egovNctsStatReliefBusMapper.selectReliefBusStat001(vo));
				fileName = vo.getExcelFileNm();
				templateFile = "statReliefBus01.xlsx";
			}
		}
		
		rs.put("paramMap", paramMap);
		rs.put("fileName", fileName);
		rs.put("templateFile", templateFile);
		
		return rs;
	}
	
}
