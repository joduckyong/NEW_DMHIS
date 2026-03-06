package egovframework.ncts.research.service.impl;

import java.io.File;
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
import com.nbp.ncp.nes.model.FileUploadResponse;
import com.nbp.ncp.nes.model.NesDateTime;
import com.ubireport.viewer.report.preview.UbiViewer;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.mapper.CommonCodeMapper;
import egovframework.com.vo.PageInfoVO;
import egovframework.ncts.research.mapper.EgovNctsResearchBatchMapper;
import egovframework.ncts.research.mapper.EgovNctsResearchMapper;
import egovframework.ncts.research.service.EgovNctsResearchBatchService;
import egovframework.ncts.research.vo.ResearchRespondVO;
import egovframework.ncts.research.vo.ResearchVO;
import net.sf.json.JSONObject;

@Service("researchBatchService")
public class EgovNctsResearchBatchServiceImpl implements EgovNctsResearchBatchService {

	/** log */
	private static final Logger LOGGER = LoggerFactory.getLogger(EgovNctsResearchBatchServiceImpl.class);
	public static final String fileStorePath = EgovProperties.getProperty("Globals.fileStorePath");
	
	//파일구분자
	final static  String FILE_SEPARATOR = System.getProperty("file.separator");
	public static final String RELATIVE_PATH_PREFIX = EgovProperties.class.getResource("").getPath().substring(0, EgovProperties.class.getResource("").getPath().lastIndexOf("com"));
	public static final String CREDENTIALS_PROPERTIES_FILE = RELATIVE_PATH_PREFIX + "egovProps" + FILE_SEPARATOR + "credentials.properties";
	public static final String X_NCP_LANG = "ko-KR";
	
	@Autowired
	private EgovNctsResearchBatchMapper egovNctsResearchBatchMapper;
	@Autowired
	private EgovNctsResearchMapper egovNctsResearchMapper;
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
    public void researchBatchProcess() throws Exception {
        ResearchVO param = new ResearchVO();
        PageInfoVO pVO = new PageInfoVO();
        ResearchVO rVO = new ResearchVO();
        
        // 설문조사 참여인원 update
        List<HashMap<String, Object>> rslist = egovNctsResearchMapper.selectResearchCntList();
        if (null != rslist && !rslist.isEmpty()) {
            for (HashMap<String, Object> list : rslist) {
                pVO.setResearchRegistSeq(String.valueOf(list.get("RESEARCH_REGIST_SEQ")));
                pVO.setResearchRegistSet(String.valueOf(list.get("RESEARCH_REGIST_SET")));
                
                int cnt = egovNctsResearchMapper.selectResearchRespondBatchListTotCnt(pVO);
                Object nmprObj = list.get("RESEARCH_REGIST_NMPR");
                if (null != nmprObj) {
                    int nmpr = Integer.parseInt(nmprObj.toString());
                    if (nmpr != cnt) {
                        rVO.setResearchRegistSeq(String.valueOf(list.get("RESEARCH_REGIST_SEQ")));
                        rVO.setResearchRegistNmpr(String.valueOf(cnt));
                        egovNctsResearchBatchMapper.updateResearchRegistNmpr(rVO);
                    }
                }
            }
        }
		
		// 문자 대상자 key 업데이트
		List<HashMap<String, Object>> mailAtList = egovNctsResearchMapper.selectResearchMailAtList();
		if(!(null == mailAtList || mailAtList.isEmpty())) {
			for(HashMap<String, Object> list : mailAtList) {
				param.setResearchRegistSet(String.valueOf(list.get("SURVEY_SEQ")));
				egovNctsResearchBatchMapper.updateTargetRespondCheck(param);
			}
		}
		
		ResearchRespondVO rrVO = new ResearchRespondVO();
		rrVO.setsGubun("");
		// pdf생성 후 전송, mailAt 업데이트
		researchBatchPdfDownload(rrVO);
	}
	 
	 @Override
	 public void researchBatchProcess33() throws Exception {
				 
		 ResearchRespondVO rrVO = new ResearchRespondVO();
		 // pdf생성 후 전송, mailAt 업데이트
		 researchBatchPdfDownload33(rrVO);
	 }


	@Override
	public void researchBatchPdfDownload(ResearchRespondVO param) throws Exception {
		getMailList(param);
		
		List<HashMap<String, Object>> list = egovNctsResearchBatchMapper.selectResearchRespondList(param);
		if(null != list && !list.isEmpty()) {
			for(HashMap<String, Object> rs : list) {
				rs.put("PAGE_TYPE", "nctsresearch");
				rs.put("SEND_TYPE", "mail");
				if(!(null == rs.get("SEND_TYPE") || "".equals(rs.get("SEND_TYPE")))) {
					if(ubiPdfDownload(rs)) { 
						String requestId = pefSendMailer(rs); 
						if(!(null == requestId || "".equals(requestId))) {
							rs.put("REQUEST_ID", requestId);
							updateMailStatus(rs);
						}
					}
				}
			}
		}
		
		getMailList(param);
	}
	
	@Override
	public void researchBatchPdfDownload33(ResearchRespondVO param) throws Exception {
		getMailList33(param);
		
		List<HashMap<String, Object>> list = egovNctsResearchBatchMapper.selectResearchRespondList33(param);
		if(null != list && !list.isEmpty()) {
			for(HashMap<String, Object> rs : list) {
				rs.put("PAGE_TYPE", "nctsresearch");
				rs.put("SEND_TYPE", "mail");
				if(!(null == rs.get("SEND_TYPE") || "".equals(rs.get("SEND_TYPE")))) {
					if(ubiPdfDownload(rs)) { 
						String requestId = pefSendMailer(rs); 
						if(!(null == requestId || "".equals(requestId))) {
							rs.put("REQUEST_ID", requestId);
							updateMailStatus(rs);
						}
					}
				}
			}
		}
		
		getMailList33(param);
	}
	
	@Override
	public boolean ubiPdfDownload(HashMap<String, Object> rs) throws Exception {
		boolean isSuccess = true;
		String exportPath = fileStorePath + "/research/";
		String exportFileName = "result_" + rs.get("PAGE_TYPE") +  "_" + rs.get("RESEARCH_REGIST_SET") + "_" + rs.get("RESPOND_SEQ") + ".pdf";
		
		HashMap<String, Object> ubiInfo = egovNctsResearchBatchMapper.selectResearchUbiInfo();
		String appUrl		= String.valueOf(ubiInfo.get("APP_URL"));
		String fileURL		= appUrl + "/ubi4";	
		String ubiServerURL	= appUrl + "/UbiServer.jsp";
		String jrfFileDir = String.valueOf(ubiInfo.get("JRF_FILE_DIR"));
		String dataSource	= String.valueOf(ubiInfo.get("DATA_SOURCE"));
		
		String arg = "RESPOND_SEQ#"+rs.get("RESPOND_SEQ")
        		   + "#RESEARCH_REGIST_SEQ#"+rs.get("RESEARCH_REGIST_SEQ")
        		   + "#RESEARCH_REGIST_SET#"+rs.get("RESEARCH_REGIST_SET")
        ;
		if(!(null == rs.get("CSTI_SEQ") || "".equals(rs.get("CSTI_SEQ")))) arg+= "#CSTI_SEQ#"+rs.get("CSTI_SEQ");
		if(!(null == rs.get("IMPORT_SN") || "".equals(rs.get("IMPORT_SN")))) arg+= "#IMPORT_SN#"+rs.get("IMPORT_SN");
		
		String exportFileType = "PDF";
		String jrf = "evalReport_" + rs.get("PAGE_TYPE") + ".jrf";
		
		try {
			UbiViewer ubi = new UbiViewer(false, false);
			
			ubi.exectype = "TYPE6";
			ubi.fileURL = fileURL;
			ubi.ubiServerURL = ubiServerURL;
			ubi.isLocalFile = true;
			ubi.dataSource = dataSource;
			ubi.jrfFileDir = jrfFileDir;
			ubi.jrfFileName = jrf;
			ubi.arg = arg;
			ubi.setExportParams(exportFileType, exportPath+exportFileName);
			ubi.isDebug = true;
			ubi.setFontPath("/usr/local/server/tomcat8.5/UbiService/fonts/"); //폰트 경로 설정
//			ubi.setFontPath("C:\\dev\\eGovFrameDev-3.9.0-64bit\\workspace\\d-mhis\\src\\main\\webapp\\UbiService\\fonts\\"); //폰트 경로 설정
			
			isSuccess = ubi.loadReport();
			
			if(isSuccess) {
				rs.put("EXPORT_FILE_NAME", exportFileName);
				rs.put("EXPORT_PATH", exportPath);
			}
			
			/*if(isSuccess) {
				rs.put("EXPORT_FILE_NAME", exportFileName);
				rs.put("EXPORT_PATH", exportPath);
				String requestId = pefSendMailer(rs);
				if(!(null == requestId || "".equals(requestId))) {
					
				}
				if(!(null == rs.get("SEND_TYPE") || "".equals(rs.get("SEND_TYPE")))) {
					//pdfSendMail(rs);
				}
			}
			else {
				System.out.println("Export Fail!");
			}*/
		}
		catch(Exception e) {
			LOGGER.debug(e.getMessage());
		}
		return isSuccess;
	}

	public String pefSendMailer(HashMap<String, Object> rs) throws Exception {
		String requestId = "";
		try{
			V1Api apiInstance = getApiInstane();

			List<EmailSendRequestRecipients> esrrList = new ArrayList<EmailSendRequestRecipients>();
			EmailSendRequestRecipients esrr = new EmailSendRequestRecipients();
			
			// 수신자 정보
			JSONObject jo = new JSONObject();
			esrr.setAddress(String.valueOf(rs.get("RESPOND_EMAIL")));
			esrr.setName(String.valueOf(rs.get("RESPOND_NAME")));
			esrr.setType("R"); // 수신자 유형 : 수신자
			jo.put("name", String.valueOf(rs.get("RESPOND_NAME")));
			esrr.setParameters(jo);
			esrrList.add(esrr);
			
			// 첨부파일 업로드
			File file = new File(String.valueOf(rs.get("EXPORT_PATH")) + String.valueOf(rs.get("EXPORT_FILE_NAME")));
			ApiResponse<FileUploadResponse> fileUpload = apiInstance.filesPost(file, X_NCP_LANG);
			//String tempRequestId = fileUpload.getBody().getTempRequestId();
			String fileId = fileUpload.getBody().getFiles().get(0).getFileId();
			
			List<String> fileIdList = new ArrayList<>();
			fileIdList.add(fileId);
			
			int templateSid = commonCodeMapper.selectNaverCloudMailerTemplateDetail("NCTSRESEARCH_" + Integer.parseInt(rs.get("TEMPLATE_VERSION").toString()));
			
			EmailSendRequest requestBody = new EmailSendRequest();
			requestBody.setSenderAddress("nct.trauma@gmail.com");
			requestBody.setRecipients(esrrList);
			requestBody.setTemplateSid(templateSid);
			requestBody.setConfirmAndSend(false); // 확인 후 발송 여부, true면 발송준비 유지됨
			requestBody.attachFileIds(fileIdList); 
			
			ApiResponse<EmailSendResponse> result = apiInstance.mailsPost(requestBody, X_NCP_LANG);
			requestId = result.getBody().getRequestId();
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
		return requestId;
			
	}
	
	public void updateMailStatus(HashMap<String,Object> rs) throws Exception {
		ResearchRespondVO vo = new ResearchRespondVO();
		vo.setRespondSeq(String.valueOf(rs.get("RESPOND_SEQ")));
		vo.setResearchRegistSet(String.valueOf(rs.get("RESEARCH_REGIST_SET")));
		vo.setPdfFileNm(String.valueOf(rs.get("EXPORT_FILE_NAME")));
		vo.setPageType(String.valueOf(rs.get("PAGE_TYPE")));
		vo.setRequestId(String.valueOf(rs.get("REQUEST_ID")));
		if(!(null == rs.get("RESEARCH_REGIST_SEQ") || "".equals(rs.get("RESEARCH_REGIST_SEQ")))) vo.setResearchRegistSeq(String.valueOf(rs.get("RESEARCH_REGIST_SEQ")));
		if(!(null == rs.get("CSTI_SEQ") || "".equals(rs.get("CSTI_SEQ")))) vo.setCstiSeq(String.valueOf(rs.get("CSTI_SEQ")));
		if(!(null == rs.get("IMPORT_SN") || "".equals(rs.get("IMPORT_SN")))) vo.setImportSn(String.valueOf(rs.get("IMPORT_SN")));
		
		if(!(null == rs.get("PAGE_TYPE") || "".equals(rs.get("PAGE_TYPE")))) {
			if("research".equals(rs.get("PAGE_TYPE"))) egovNctsResearchBatchMapper.updateRealTimeRespondMailStatus(vo);
			else egovNctsResearchBatchMapper.updateRespondMailStatus(vo);
		}
	}

	public void getMailList(ResearchRespondVO rrVO) throws Exception {
		String nullStr = null;
		List<String> nullList = null;
		Integer nullInt = null;
		
		V1Api apiInstance = getApiInstane();
		List<HashMap<String, Object>> list = egovNctsResearchBatchMapper.selectResearchRespondRequestList(rrVO);
		
		if(null != list && !list.isEmpty()) {
			for(HashMap<String, Object> rs : list) {
				String requestId = String.valueOf(rs.get("REQUEST_ID"));
				String requestDateTime = null;
				String sendDateTime = null;
				String code = null;
				
				try{
					ApiResponse<EmailListResponse> result = apiInstance.mailsRequestsRequestIdMailsGet(requestId, X_NCP_LANG, nullStr, nullInt, nullStr, nullList, nullInt, nullList, nullStr);
					NesDateTime requestDate = result.getBody().getContent().get(0).getRequestDate();
					NesDateTime sendDate = result.getBody().getContent().get(0).getSendDate();
					EmailListResponseEmailStatus emailStatus = result.getBody().getContent().get(0).getEmailStatus();
					
					if(null != requestDate) requestDateTime = requestDate.getFormattedDateTime();
					if(null != sendDate) sendDateTime = sendDate.getFormattedDateTime();
					if(null != emailStatus) code = emailStatus.getCode();
				    /*ApiResponse<EmailRequestStatusResponse> result = apiInstance.mailsRequestsRequestIdStatusGet(requestId, X_NCP_LANG);
				    String statusCode = result.getBody().getCountsByStatus().get(0).getStatus().getCode();*/
					
				    ResearchRespondVO param = new ResearchRespondVO();
				    param.setRequestId(requestId);
				    param.setSendStatus(code);
				    param.setRequestDate(requestDateTime);
				    param.setSendDate(sendDateTime);
				    param.setRespondSeq(String.valueOf(rs.get("RESPOND_SEQ")));
				    param.setResearchRegistSet(String.valueOf(rs.get("RESEARCH_REGIST_SET")));
				    egovNctsResearchBatchMapper.researchMailListProc(param);
				    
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

	}
	
	public void getMailList33(ResearchRespondVO rrVO) throws Exception {
		String nullStr = null;
		List<String> nullList = null;
		Integer nullInt = null;
		
		V1Api apiInstance = getApiInstane();
		List<HashMap<String, Object>> list = egovNctsResearchBatchMapper.selectResearchRespondRequestList33(rrVO);
		
		if(null != list && !list.isEmpty()) {
			for(HashMap<String, Object> rs : list) {
				String requestId = String.valueOf(rs.get("REQUEST_ID"));
				String requestDateTime = null;
				String sendDateTime = null;
				String code = null;
				
				try{
					ApiResponse<EmailListResponse> result = apiInstance.mailsRequestsRequestIdMailsGet(requestId, X_NCP_LANG, nullStr, nullInt, nullStr, nullList, nullInt, nullList, nullStr);
					NesDateTime requestDate = result.getBody().getContent().get(0).getRequestDate();
					NesDateTime sendDate = result.getBody().getContent().get(0).getSendDate();
					EmailListResponseEmailStatus emailStatus = result.getBody().getContent().get(0).getEmailStatus();
					
					if(null != requestDate) requestDateTime = requestDate.getFormattedDateTime();
					if(null != sendDate) sendDateTime = sendDate.getFormattedDateTime();
					if(null != emailStatus) code = emailStatus.getCode();
					/*ApiResponse<EmailRequestStatusResponse> result = apiInstance.mailsRequestsRequestIdStatusGet(requestId, X_NCP_LANG);
				    String statusCode = result.getBody().getCountsByStatus().get(0).getStatus().getCode();*/
					
					ResearchRespondVO param = new ResearchRespondVO();
					param.setRequestId(requestId);
					param.setSendStatus(code);
					param.setRequestDate(requestDateTime);
					param.setSendDate(sendDateTime);
					param.setRespondSeq(String.valueOf(rs.get("RESPOND_SEQ")));
					param.setResearchRegistSet(String.valueOf(rs.get("RESEARCH_REGIST_SET")));
					egovNctsResearchBatchMapper.researchMailListProc(param);
					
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
		
	}

}
