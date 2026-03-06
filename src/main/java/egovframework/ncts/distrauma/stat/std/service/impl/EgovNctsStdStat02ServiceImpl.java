package egovframework.ncts.distrauma.stat.std.service.impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.mapper.CommonCodeMapper;
import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.distrauma.stat.std.mapper.EgovNctsStdStat02Mapper;
import egovframework.ncts.distrauma.stat.std.service.EgovNctsStdStat02Service;

@Service
public class EgovNctsStdStat02ServiceImpl implements EgovNctsStdStat02Service {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsStdStat02ServiceImpl.class);
	
	@Autowired
	private EgovNctsStdStat02Mapper egovNctsStdStat02Mapper;

	@Autowired
	private CommonCodeMapper commonCodeMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Override
	public List<HashMap<String, Object>> selectStdDistrauma02(PageInfoVO pageVO) throws Exception {
		List<HashMap<String, Object>> rsList = new ArrayList<>();
		List<HashMap<String, Object>> codeList = commonCodeMapper.getCodeByGroup("DIST01");
		if( codeList.size() > 0 ) {
			int addIndex = 0;
			HashMap<String, Object> sumData = new HashMap<String, Object>();
			for(HashMap<String, Object> temp : codeList ) {
				System.out.println("11111111111111111111111111111111");
				pageVO.setsGubun1(String.valueOf(temp.get("CODE_NM")));
				pageVO.setRefnceCd(String.valueOf(temp.get("CODE_DC")));
				pageVO.setRefnceCd2(String.valueOf(temp.get("CODE_ORD")));
				HashMap<String, Object> rs = egovNctsStdStat02Mapper.selectStdDistrauma02(pageVO);
				sumData = getSumData(rs, sumData);
				if( 0 == addIndex ) {
					rsList.add(sumData);
					rsList.add(rs);
				} else {
					rsList.add(rs);
				}
				addIndex++; 
			}
			rsList.set(0, sumData);
		}
		return rsList;
	}

	@Override
	public HashMap<String, Object> stStdDistrauma02Download(PageInfoVO pageVO) throws Exception {
		HashMap<String, Object> paramMap = new HashMap<>();
		List<HashMap<String, Object>> stat02 = egovNctsStdStat02Mapper.selectStdDistrauma02_02(pageVO);
		paramMap.put("stat02", stat02);
		List<HashMap<String, Object>> stat03 = egovNctsStdStat02Mapper.selectStdDistrauma02_03(pageVO);
		paramMap.put("stat03", stat03);
		List<HashMap<String, Object>> stat04 = egovNctsStdStat02Mapper.selectStdDistrauma02_04(pageVO);
		paramMap.put("stat04", stat04);
		List<HashMap<String, Object>> stat05 = egovNctsStdStat02Mapper.selectStdDistrauma02_05(pageVO);
		paramMap.put("stat05", stat05);
		List<HashMap<String, Object>> stat06 = egovNctsStdStat02Mapper.selectStdDistrauma02_06(pageVO);
		paramMap.put("stat06", stat06);
		List<HashMap<String, Object>> stat07 = egovNctsStdStat02Mapper.selectStdDistrauma02_07(pageVO);
		paramMap.put("stat07", stat07);
		List<HashMap<String, Object>> stat08 = egovNctsStdStat02Mapper.selectStdDistrauma02_08(pageVO);
		paramMap.put("stat08", stat08);
		
		return paramMap;
	}
	
	public HashMap<String, Object> getSumData(HashMap<String, Object> inData, HashMap<String, Object> outData) throws Exception{
		if( outData.isEmpty() ) {
			outData.put("TEXT", "소계");
			outData.put("DIST_MANAGE_NM", inData.get("DIST_MANAGE_NM"));
			outData.put("TOTAL_REGISTER_CNT", 	inData.get("TOTAL_REGISTER_CNT"));
			outData.put("COUN_REAL_CNT", 	inData.get("COUN_REAL_CNT"));
			outData.put("FST_COUN_CNT", 	inData.get("FST_COUN_CNT"));
			outData.put("COUN_CNT", 	inData.get("COUN_CNT"));	
			outData.put("CSTI_RESULT_1", 	inData.get("CSTI_RESULT_1"));
			outData.put("CSTI_RESULT_2", 	inData.get("CSTI_RESULT_2"));
			outData.put("CSTI_RESULT_3", 	inData.get("CSTI_RESULT_3"));
			outData.put("CSTI_RESULT_4", 	inData.get("CSTI_RESULT_4"));		
			outData.put("CSTI_RESULT_5", 	inData.get("CSTI_RESULT_5"));
		} else {
			outData.put("DIST_MANAGE_NM", 			inData.get("DIST_MANAGE_NM"));
			outData.put("TOTAL_REGISTER_CNT", 	Integer.parseInt(String.valueOf(outData.get("TOTAL_REGISTER_CNT"))) + Integer.parseInt(String.valueOf(inData.get("TOTAL_REGISTER_CNT"))));
			outData.put("COUN_REAL_CNT", 	Integer.parseInt(String.valueOf(outData.get("COUN_REAL_CNT"))) + Integer.parseInt(String.valueOf(inData.get("COUN_REAL_CNT"))));
			outData.put("FST_COUN_CNT", 	Integer.parseInt(String.valueOf(outData.get("FST_COUN_CNT"))) + Integer.parseInt(String.valueOf(inData.get("FST_COUN_CNT"))));
			outData.put("COUN_CNT", 	Integer.parseInt(String.valueOf(outData.get("COUN_CNT"))) + Integer.parseInt(String.valueOf(inData.get("COUN_CNT"))));
			outData.put("CSTI_RESULT_1", 	Integer.parseInt(String.valueOf(outData.get("CSTI_RESULT_1"))) + Integer.parseInt(String.valueOf(inData.get("CSTI_RESULT_1"))));
			outData.put("CSTI_RESULT_2", 	Integer.parseInt(String.valueOf(outData.get("CSTI_RESULT_2"))) + Integer.parseInt(String.valueOf(inData.get("CSTI_RESULT_2"))));
			outData.put("CSTI_RESULT_3", 	Integer.parseInt(String.valueOf(outData.get("CSTI_RESULT_3"))) + Integer.parseInt(String.valueOf(inData.get("CSTI_RESULT_3"))));
			outData.put("CSTI_RESULT_4", 	Integer.parseInt(String.valueOf(outData.get("CSTI_RESULT_4"))) + Integer.parseInt(String.valueOf(inData.get("CSTI_RESULT_4"))));	
			outData.put("CSTI_RESULT_5", 	Integer.parseInt(String.valueOf(outData.get("CSTI_RESULT_5"))) + Integer.parseInt(String.valueOf(inData.get("CSTI_RESULT_5"))));
		}
		return outData;
	}
}
