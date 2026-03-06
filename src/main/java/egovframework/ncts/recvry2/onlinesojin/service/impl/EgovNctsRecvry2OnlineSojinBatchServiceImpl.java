package egovframework.ncts.recvry2.onlinesojin.service.impl;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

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

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.mapper.CommonCodeMapper;
import egovframework.ncts.recvry2.onlinesojin.mapper.EgovNctsRecvry2OnlineSojinProgrmMapper;
import egovframework.ncts.recvry2.onlinesojin.service.EgovNctsRecvry2OnlineSojinBatchService;
import egovframework.ncts.recvry2.onlinesojin.vo.Recvry2OnlineSojinApplcntVO;
import net.sf.json.JSONObject;

@Service("onlineSojinBatchService")
public class EgovNctsRecvry2OnlineSojinBatchServiceImpl implements EgovNctsRecvry2OnlineSojinBatchService{
	
	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsRecvry2OnlineSojinBatchServiceImpl.class);
	final static  String FILE_SEPARATOR = System.getProperty("file.separator");
	public static final String RELATIVE_PATH_PREFIX = EgovProperties.class.getResource("").getPath().substring(0, EgovProperties.class.getResource("").getPath().lastIndexOf("com"));
	public static final String CREDENTIALS_PROPERTIES_FILE = RELATIVE_PATH_PREFIX + "egovProps" + FILE_SEPARATOR + "credentials.properties";
	public static final String X_NCP_LANG = "ko-KR";
	
	@Autowired
	private CommonCodeMapper commonCodeMapper;
	
	@Autowired
	private EgovNctsRecvry2OnlineSojinProgrmMapper egovNctsRecvry2OnlineSojinProgrmMapper;
	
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

	private void mailProc(List<HashMap<String, Object>> list) throws Exception {
		// 수신자 정보
		JSONObject jo = new JSONObject();
		for(Map<String, Object> rs : list) {
			Recvry2OnlineSojinApplcntVO applcntParam = new Recvry2OnlineSojinApplcntVO();
			List<EmailSendRequestRecipients> esrrList = new ArrayList<EmailSendRequestRecipients>();
			EmailSendRequestRecipients esrr = new EmailSendRequestRecipients();
			
			String progrmSeq = String.valueOf(rs.get("PROGRM_SEQ"));
			String applcntSeq = String.valueOf(rs.get("APPLCNT_SEQ"));
			String applcntStat = String.valueOf(rs.get("APPLCNT_STAT"));
			String applcntStatDetail = !"null".equals(String.valueOf(rs.get("APPLCNT_STAT_DETAIL"))) ? String.valueOf(rs.get("APPLCNT_STAT_DETAIL")) : "";
			
			esrr.setAddress(String.valueOf(rs.get("APPLCNT_EMAIL")));
			esrr.setName(String.valueOf(rs.get("APPLCNT_NM")));
			esrr.setType("R"); // 수신자 유형 : 수신자
			jo.put("applcntName", String.valueOf(rs.get("APPLCNT_NM")));
			jo.put("progrmNm", String.valueOf(rs.get("PROGRM_NM")));
			jo.put("progrmDeSmsFormat", String.valueOf(rs.get("PROGRM_DE_SMS_FORMAT")));
			jo.put("applcntStat", applcntStat);
			jo.put("applcntStatDetail", applcntStatDetail);
			jo.put("centerNm", String.valueOf(rs.get("CENTER_NM")));
			jo.put("centerTel", String.valueOf(rs.get("CENTER_TEL")));
			jo.put("centerEmail", String.valueOf(rs.get("CENTER_EMAIL")));
			jo.put("managerNm", String.valueOf(rs.get("MANAGER_NM")));
			esrr.setParameters(jo);
			esrrList.add(esrr);
			
			
			int TEMPLATE_SID = 0;
			if("승인".equals(applcntStat)) {
				TEMPLATE_SID = commonCodeMapper.selectNaverCloudMailerTemplateDetail("ONLINESOJIN_APPROVAL");
			}else if("반려".equals(applcntStat)) {
				TEMPLATE_SID = commonCodeMapper.selectNaverCloudMailerTemplateDetail("ONLINESOJIN_REJECT");
			}
			
			ApiResponse<EmailSendResponse> result = mailPosts(TEMPLATE_SID, esrrList, null, String.valueOf(rs.get("CENTER_NM")), "nct.trauma@gmail.com");
			String requestId = result.getBody().getRequestId();
			applcntParam.setRequestId(requestId);
			applcntParam.setProgrmSeq(progrmSeq);
			applcntParam.setApplcntSeq(applcntSeq);
			recvry2OnlineSojinMailListProc(applcntParam);
		}
		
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

	@Override
	public void onlineSojinApprovalBatchProcess() throws Exception {
		
		List<HashMap<String, Object>> list = egovNctsRecvry2OnlineSojinProgrmMapper.selectRecvry2OnlineSojinApprovalMailApplcntList();
		// 메일
		mailProc(list);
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
		    egovNctsRecvry2OnlineSojinProgrmMapper.recvry2OnlineSojinApprovalMailApplcntProc(param);
		    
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

	
}
