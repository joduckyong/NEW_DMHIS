package egovframework.ncts.recvry2.onlinesojin.service.impl;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.apache.commons.lang.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nbp.ncp.nes.ApiClient;
import com.nbp.ncp.nes.ApiResponse;
import com.nbp.ncp.nes.api.V1Api;
import com.nbp.ncp.nes.auth.PropertiesFileCredentialsProvider;
import com.nbp.ncp.nes.exception.ApiException;
import com.nbp.ncp.nes.exception.SdkException;
import com.nbp.ncp.nes.marshaller.FormMarshaller;
import com.nbp.ncp.nes.marshaller.JsonMarshaller;
import com.nbp.ncp.nes.marshaller.XmlMarshaller;
import com.nbp.ncp.nes.model.EmailListResponse;
import com.nbp.ncp.nes.model.EmailListResponseEmailStatus;
import com.nbp.ncp.nes.model.EmailSendRequest;
import com.nbp.ncp.nes.model.EmailSendRequestRecipients;
import com.nbp.ncp.nes.model.EmailSendResponse;
import com.nbp.ncp.nes.model.NesDateTime;

import egovframework.com.ParamUtils;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.exception.ErrorExcetion;
import egovframework.com.file.FileViewMarkupBuilder;
import egovframework.com.file.service.FileMngService;
import egovframework.com.mapper.CommonCodeMapper;
import egovframework.com.vo.PageInfoVO;
import egovframework.com.vo.ProcType;
import egovframework.ncts.mngr.mlbxMngr.vo.MngrMailBoxVO;
import egovframework.ncts.recvry2.onlinesojin.mapper.EgovNctsRecvry2OnlineSojinProgrmMapper;
import egovframework.ncts.recvry2.onlinesojin.service.EgovNctsRecvry2OnlineSojinProgrmService;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinProgrmVO;
import net.sf.json.JSONObject;

@Service
public class EgovNctsRecvry2OnlineSojinProgrmServiceImpl implements EgovNctsRecvry2OnlineSojinProgrmService{

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsRecvry2OnlineSojinProgrmServiceImpl.class);
	final static  String FILE_SEPARATOR = System.getProperty("file.separator");
	public static final String RELATIVE_PATH_PREFIX = EgovProperties.class.getResource("").getPath().substring(0, EgovProperties.class.getResource("").getPath().lastIndexOf("com"));
	public static final String CREDENTIALS_PROPERTIES_FILE = RELATIVE_PATH_PREFIX + "egovProps" + FILE_SEPARATOR + "credentials.properties";
	public static final String X_NCP_LANG = "ko-KR";
	
	@Autowired
	private EgovNctsRecvry2OnlineSojinProgrmMapper egovNctsRecvry2OnlineSojinProgrmMapper;
	
	@Autowired
	private FileMngService fileMngService;
	
	@Autowired
	private CommonCodeMapper commonCodeMapper;
	
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	public V1Api getApiInstane() throws Exception {
		ApiClient apiClient = new ApiClient.ApiClientBuilder()
				.addMarshaller(JsonMarshaller.getInstance())
				.addMarshaller(XmlMarshaller.getInstance())
				.addMarshaller(FormMarshaller.getInstance())
				.setCredentials(new PropertiesFileCredentialsProvider(CREDENTIALS_PROPERTIES_FILE).getCredentials())
				.setLogging(true)
				.build();
		
		V1Api apiInstance = new V1Api(apiClient);
		return apiInstance;
	}

	@Override
	public List<HashMap<String, Object>> selectRecvry2OnlineSojinProgrmList(PageInfoVO pageVO) throws Exception {
		int cnt = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinProgrmListTotCnt(pageVO);
		pageVO.setTotalRecordCount(cnt);
		return egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinProgrmList(pageVO);
	}

	@Override
	public HashMap<String, Object> selectRecvry2OnlineSojinProgrmDetail(Recvry2OnlineSojinProgrmVO param) throws Exception {
		HashMap<String, Object> rs = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinProgrmDetail(param);
		rs.put("PROGRM_CN", ParamUtils.reverseHtmlTag((String)rs.get("PROGRM_CN")));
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
	
	public void recvry2OnlineSojinProgrmProc(Recvry2OnlineSojinProgrmVO param) throws Exception {
		ProcType procType = ProcType.findByProcType(param.getProcType());
		if (ProcType.INSERT.equals(procType)) {
			egovNctsRecvry2OnlineSojinProgrmMapper.insertRecvry2OnlineSojinProgrm(param);
		}else if (ProcType.UPDATE.equals(procType)) {
			egovNctsRecvry2OnlineSojinProgrmMapper.updateRecvry2OnlineSojinProgrm(param);
		}else if (ProcType.DELETE.equals(procType)) {
			egovNctsRecvry2OnlineSojinProgrmMapper.deleteRecvry2OnlineSojinProgrm(param);
		}else{
			throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
		}
	}
	@Override
	public void applcntProcess(Recvry2OnlineSojinApplcntVO param) throws Exception {
		// 중복신청자 체크한다면...
		/*boolean isTrue = egovNctsRecvry2OnlineSojinProgrmMapper.selectApplcntOverlap(param);
		if(isTrue) {
			// insert
		} else throw new Exception("overlap");
		*/
		ProcType procType = ProcType.findByProcType(param.getProcType());
		if (ProcType.INSERT.equals(procType)) {
			egovNctsRecvry2OnlineSojinProgrmMapper.insertRecvry2OnlineSojinApplcnt(param);
			HashMap<String, Object> rs = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinProgrmApplcntDetail(param);
			// 메일
			mailProc(rs, param);
		}else if (ProcType.UPDATE.equals(procType)) {
			egovNctsRecvry2OnlineSojinProgrmMapper.modifyRecvry2OnlineSojinApplcnt(param);
			HashMap<String, Object> rs = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinProgrmApplcntDetail(param);
			// 메일
			mailProc(rs, param);
		}else{
			throw new ErrorExcetion(egovMessageSource.getMessage("errors.proctype"));
		}
	}

	@Override
	public List<HashMap<String, Object>> selectRecvry2OnlineSojinApplcntList(Recvry2OnlineSojinApplcntVO param) throws Exception {
		List<HashMap<String, Object>> rslist = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinApplcntList(param);
		
		for(HashMap<String, Object> rs : rslist) {
			if(null != rs.get("ATCH_FILE_ID")) {
				String fileView = FileViewMarkupBuilder.newInstance()
						.atchFileId(StringUtils.defaultIfEmpty((String) rs.get("ATCH_FILE_ID"), ""))
						.wrapMarkup("p")
						.isIcon(true)
						.isSize(true)
						.build()
						.toString(); 
				
				rs.put("fileView", fileView);
			}
		}
		
		return rslist;
	}

	@Override
	public HashMap<String, Object> selectRecvry2OnlineSojinApplcntExcelDownload(Recvry2OnlineSojinApplcntVO param) throws Exception {
		HashMap<String, Object> rs = new HashMap<>();
	    HashMap<String, Object> paramMap = new HashMap<>();
	    String name = "";
	    String fileName = "";
	    String templateFile = "";
	    
	    List<HashMap<String, Object>> rslist = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinApplcntExcelDownload(param);
	    paramMap.put("rslist0", rslist);
	    name = "APPLCNT_NM,PRIVACY_AGREE_AT,APPLCNT_GENDER,APPLCNT_BIRTHDAY,APPLCNT_HP,APPLCNT_EMAIL,APPLCNT_PSITN,APPLCNT_CLSF,APPLCNT_CL,APPLCNT_JOB,APPLCNT_YEAR_SERVICE,APPLCNT_YEAR_DISASTER,APPLCNT_CNTRMSR_MSFRTN_NM,APPLCNT_COVID19_CN,APPLCNT_AREA,APPLCNT_STAT";
	    paramMap.put("name0", name);
	    paramMap.put("cellIndex", "1");
	    paramMap.put("cellStyle", "centerBorder");
	    
	    fileName = param.getExcelFileNm();
	    templateFile = param.getExcelPageNm();
	    
	    rs.put("paramMap", paramMap);
	    rs.put("fileName", fileName);
	    rs.put("templateFile", templateFile);
		
		return rs;
	}

	@Override
	public void applcntStatProcess(Recvry2OnlineSojinApplcntVO applcntParam) throws Exception {
		ProcType procType = ProcType.findByProcType(applcntParam.getProcType());
		if(ProcType.UPDATE.equals(procType)) {
			egovNctsRecvry2OnlineSojinProgrmMapper.updateRecvry2OnlineSojinApplcnt(applcntParam);
			HashMap<String, Object> rs = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinProgrmApplcntDetail(applcntParam);
			// 문자
			/*createMmsInfo(rs, applcntParam);
			egovNctsRecvry2OnlineSojinProgrmMapper.insertOnlineSojinNuriMmsContInfo(applcntParam);
			egovNctsRecvry2OnlineSojinProgrmMapper.insertRecvry2OnlineSojinSmsSndngInfo(applcntParam);
			egovNctsRecvry2OnlineSojinProgrmMapper.insertOnlineSojinNuriMsgData(applcntParam);*/
			
			if(!(null == applcntParam.getApplcntStat() || "".equals(applcntParam.getApplcntStat())) && "Y".equals(applcntParam.getApplcntStat())) {
				// 고유식별번호 등록
				applcntParam.setProgrmDeSix(String.valueOf(rs.get("PROGRM_DE_SIX")));
				applcntParam.setCenterCode(String.valueOf(rs.get("CENTER_CODE")));
				egovNctsRecvry2OnlineSojinProgrmMapper.updateRecvry2OnlineSojinApplcntInnb(applcntParam);
			}
			
			// 메일
			//mailProc(rs, applcntParam);
		}
	}
	
	private void createMmsInfo(HashMap<String, Object> rs, Recvry2OnlineSojinApplcntVO applcntParam) throws Exception {
		String mmsSubject = "";
		String mmsBody = "";
		
		mmsSubject = "신청" + rs.get("APPLCNT_STAT");
		if(!(null == rs.get("APPLCNT_STAT_DETAIL")) && "반려".equals(rs.get("APPLCNT_STAT"))) {
			mmsBody = rs.get("APPLCNT_NM") + "님 " + rs.get("PROGRM_DE_SMS_FORMAT") + " 진행되는 '" + rs.get("PROGRM_NM") + "' 신청이 " + rs.get("APPLCNT_STAT") + "되었습니다. "
					+ "\n"
					+ "반려사유는 " + rs.get("APPLCNT_STAT_DETAIL") + "입니다. "
					+ "\n"
					+ "문의사항은 " + rs.get("CENTER_TEL") + " 로 연락 주시면 됩니다. ";
		}
		else {
			mmsBody = rs.get("APPLCNT_NM") + "님 " + rs.get("PROGRM_DE_SMS_FORMAT") + " 진행되는 '" + rs.get("PROGRM_NM") + "' 신청이 " + rs.get("APPLCNT_STAT") + "되었습니다. "
					+ "\n"
					+ "문의사항은 " + rs.get("CENTER_TEL") + " 로 연락 주시면 됩니다. ";
		}
		
		if(null != rs.get("CENTER_CD") && "60000000".equals(rs.get("CENTER_CD"))) mmsBody += "(평일 9:00-18:00)";
		else mmsBody += "(평일 8:30-17:00시)";
		
		applcntParam.setMmsSubject(mmsSubject);
		applcntParam.setMmsBody(mmsBody);
		applcntParam.setCenterTel((String) rs.get("CENTER_TEL"));
	}
	
	private void mailProc(HashMap<String, Object> rs, Recvry2OnlineSojinApplcntVO applcntParam) throws Exception {
		List<EmailSendRequestRecipients> esrrList = new ArrayList<EmailSendRequestRecipients>();
		EmailSendRequestRecipients esrr = new EmailSendRequestRecipients();
		
		// 수신자 정보
		JSONObject jo = new JSONObject();
		esrr.setAddress(String.valueOf(rs.get("APPLCNT_EMAIL")));
		esrr.setName(String.valueOf(rs.get("APPLCNT_NM")));
		esrr.setType("R"); // 수신자 유형 : 수신자
		jo.put("applcntName", String.valueOf(rs.get("APPLCNT_NM")));
		jo.put("progrmNm", String.valueOf(rs.get("PROGRM_NM")));
		jo.put("progrmPart", String.valueOf(rs.get("PROGRM_PART")));
		jo.put("progrmDe", String.valueOf(rs.get("PROGRM_DE")));
		jo.put("progrmHh", String.valueOf(rs.get("PROGRM_HH")));
		jo.put("progrmMm", String.valueOf(rs.get("PROGRM_MM")));
		jo.put("progrmPlace", String.valueOf(rs.get("PROGRM_PLACE")));
		jo.put("centerNm", String.valueOf(rs.get("CENTER_NM")));
		jo.put("centerTel", String.valueOf(rs.get("CENTER_TEL")));
		jo.put("centerEmail", String.valueOf(rs.get("CENTER_EMAIL")));
		jo.put("managerNm", String.valueOf(rs.get("MANAGER_NM")));
		esrr.setParameters(jo);
		esrrList.add(esrr);
		
		int TEMPLATE_SID = commonCodeMapper.selectNaverCloudMailerTemplateDetail("ONLINESOJIN_RESULT");
		
		ApiResponse<EmailSendResponse> result = mailPosts(TEMPLATE_SID, esrrList, null, String.valueOf(rs.get("CENTER_NM")), String.valueOf(rs.get("CENTER_EMAIL")));
		String requestId = result.getBody().getRequestId();
		applcntParam.setRequestId(requestId);
		recvry2OnlineSojinMailListProc(applcntParam);
	}
	
	
    public ApiResponse<EmailSendResponse> mailPosts(int templateSid, List<EmailSendRequestRecipients> esrrList, List<String> fileIdList, String centerNm, String senderAddress) throws Exception {
		V1Api apiInstance = getApiInstane();
		EmailSendRequest requestBody = new EmailSendRequest();
		requestBody.setSenderAddress(senderAddress);
		requestBody.setSenderName(centerNm);
		requestBody.setRecipients(esrrList);
		requestBody.setTemplateSid(templateSid); 
		requestBody.setConfirmAndSend(false); // 확인 후 발송 여부, true면 발송준비 유지됨
		if(!(null == fileIdList || fileIdList.isEmpty())) requestBody.attachFileIds(fileIdList); 
		return apiInstance.mailsPost(requestBody, X_NCP_LANG);
    }
    

    public void recvry2OnlineSojinMailListProc(Recvry2OnlineSojinApplcntVO param) throws Exception {
		String requestId = String.valueOf(param.getRequestId());
		String requestDateTime = null;
		String sendDateTime = null;
		String code = null;
		
		try{
			V1Api apiInstance = getApiInstane();
			String nullStr = null;
			List<String> nullList = null;
			Integer nullInt = null;
			
			ApiResponse<EmailListResponse> result = apiInstance.mailsRequestsRequestIdMailsGet(requestId, X_NCP_LANG, nullStr, nullInt, nullStr, nullList, nullInt, nullList, nullStr);
			NesDateTime requestDate = result.getBody().getContent().get(0).getRequestDate();
			NesDateTime sendDate = result.getBody().getContent().get(0).getSendDate();
			EmailListResponseEmailStatus emailStatus = result.getBody().getContent().get(0).getEmailStatus();
			
			if(null != requestDate) requestDateTime = result.getBody().getContent().get(0).getRequestDate().getFormattedDateTime();
			if(null != sendDate) sendDateTime = result.getBody().getContent().get(0).getSendDate().getFormattedDateTime();
			if(null != emailStatus) code = result.getBody().getContent().get(0).getEmailStatus().getCode();
			
		    param.setRequestId(requestId);
		    param.setSendStatus(code);
		    param.setRequestDate(requestDateTime);
		    param.setSendDate(sendDateTime);
		    egovNctsRecvry2OnlineSojinProgrmMapper.recvry2OnlineSojinMailListProc(param);
		    
		}catch (ApiException e) {
			LOGGER.debug(e.getMessage());
			int statusCode = e.getHttpStatusCode();
			LOGGER.debug(Integer.toString(statusCode));
			Map<String, List<String>> responseHeaders = e.getHttpHeaders();
			InputStream byteStream = e.getByteStream();
		} catch (SdkException e) {
			LOGGER.debug(e.getMessage());
		} catch(Exception e) {
			LOGGER.debug(e.getMessage());
		}
   }

	@Override
	public void getOnlineSojinMailList() throws Exception {
		List<HashMap<String, Object>> rslist = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinMailList();
		
		for(HashMap<String, Object> rs: rslist) {
			Recvry2OnlineSojinApplcntVO param = new Recvry2OnlineSojinApplcntVO();
			param.setRequestId(String.valueOf(rs.get("REQUEST_ID")));
			param.setProgrmSeq(String.valueOf(rs.get("PROGRM_SEQ")));
			param.setApplcntSeq(String.valueOf(rs.get("APPLCNT_SEQ")));
			recvry2OnlineSojinMailListProc(param);
		}
	}

	@Override
	public HashMap<String, Object> selectRecvry2OnlineSojinProgrmApplcntInfoDetail(Recvry2OnlineSojinApplcntVO param) throws Exception {
		return egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinProgrmApplcntInfoDetail(param);
	}
	
}
