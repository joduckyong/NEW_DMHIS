package egovframework.com.file.controller;

import java.io.BufferedInputStream;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ResourceLoader;
import org.springframework.stereotype.Component;
import org.supercsv.io.CsvMapWriter;
import org.supercsv.io.ICsvMapWriter;
import org.supercsv.prefs.CsvPreference;



@Component
public class ExcelCsvDownloadView2{
	
	@Autowired
	ResourceLoader resourceLoader;
		
	private static Logger log = LoggerFactory.getLogger(ExcelDownloadView.class);
	
//	public void download(HttpServletRequest request, HttpServletResponse response, HashMap<String, Object> paramMap,String fileName, String templateFile) {
//		String tempPath = request.getSession().getServletContext().getRealPath("/WEB-INF/report");
//		
//		if(fileName.indexOf("../") >= 0){
//			fileName = fileName.replaceAll("../", "");
//		}
//		
//		if(templateFile.indexOf("../") >= 0){
//			templateFile = templateFile.replaceAll("../", "");
//		}
//		
//		try {
//			 InputStream is = new BufferedInputStream(new FileInputStream(tempPath + "/" + templateFile));
//			 //OutputStream os = response.getOutputStream();
//			 setDisposition(fileName,request,response, paramMap);
//		} catch (IOException e) {
//			if(log.isDebugEnabled()) log.debug(e.getMessage());
//		} catch (Exception e) {
//			if(log.isDebugEnabled()) log.debug(e.getMessage());
//		}
//	}

	public void download(HttpServletRequest request, HttpServletResponse response,
	        HashMap<String, Object> paramMap, String fileName, String templateFile) {

	    // 1. 경로 조작 방어: Path.normalize()로 안전하게 처리
	    String tempPath = request.getSession().getServletContext().getRealPath("/WEB-INF/report");
	    
	    Path basePath = Paths.get(tempPath).toAbsolutePath().normalize();
	    Path resolvedTemplate = basePath.resolve(templateFile).normalize();
	    Path resolvedFileName = basePath.resolve(fileName).normalize();

	    // 2. basePath 탈출 여부 검증
	    if (!resolvedTemplate.startsWith(basePath) || !resolvedFileName.startsWith(basePath)) {
	        log.warn("경로 조작 시도 감지: fileName={}, templateFile={}", fileName, templateFile);
	        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
	        return;
	    }

	    // 3. try-with-resources로 리소스 자동 해제 보장
	    try (InputStream is = new BufferedInputStream(
	                new FileInputStream(resolvedTemplate.toFile()));
	         OutputStream os = response.getOutputStream()) {

	        setDisposition(resolvedFileName.getFileName().toString(), request, response, paramMap);

	        byte[] buffer = new byte[8192];
	        int bytesRead;
	        while ((bytesRead = is.read(buffer)) != -1) {
	            os.write(buffer, 0, bytesRead);
	        }
	        os.flush();

	    } catch (IOException e) {
	        if (log.isDebugEnabled()) log.debug(e.getMessage());
	    } catch (Exception e) {
	        if (log.isDebugEnabled()) log.debug(e.getMessage());
	    }
	}
	
	private void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response, HashMap<String, Object> paramMap) throws Exception {
		String browser = getBrowser(request);

		String encodedFilename = null;

		if (browser.equals("MSIE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Trident")) { // IE11 문자열 깨짐 방지
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();
			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);
				if (c > '~') {
					sb.append(URLEncoder.encode("" + c, "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();
		} else {
			throw new IOException("Not supported browser");
		}
		
		response.setContentType("text/csv; charset=MS949");
		response.setHeader("Content-Disposition", "attachment; style=mso-number-format:'\\@'; filename=\"" + encodedFilename + ".csv\"");
		
		ICsvMapWriter csvMapWriter = new CsvMapWriter(response.getWriter(), CsvPreference.STANDARD_PREFERENCE);
		List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) paramMap.get("rslist");
		String name = "TARGET_REGISTDE,TARGET_NM,TARGET_GENDER,TARGET_BIRTHDAY,TARGET_REGISTWAY,TARGET_BELONGAGENCY,TARGET_BELONGAGENCYADDRS,TARGET_JOB,TARGET_HP,TARGET_REGISTERNO";
		String colnms[] = name.split(",");
		
		if (null != paramMap) {
            for (int i = 1; i < rslist.size(); i++) {
                Map<String, Object> rowData = (Map<String, Object>) rslist.get(i);
                StringBuffer sb = new StringBuffer();
                sb.append("=\"").append(rowData.get("TARGET_REGISTDE")).append("\"");
                rowData.put("TARGET_NM", sb);
                rowData.put("TARGET_GENDER", sb);
                rowData.put("TARGET_BIRTHDAY", sb);
                rowData.put("TARGET_REGISTWAY", sb);
                rowData.put("TARGET_BELONGAGENCY", sb);
                rowData.put("TARGET_BELONGAGENCYADDRS", sb);
                rowData.put("TARGET_JOB", sb);
                rowData.put("TARGET_HP", sb);
                rowData.put("TARGET_REGISTERNO", sb);
                csvMapWriter.write(rowData, colnms);
            }
        }
        csvMapWriter.close();

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
    
    private String getBrowser(HttpServletRequest request) {
		String header = request.getHeader("User-Agent");
		if (header.indexOf("MSIE") > -1) {
			return "MSIE";
		} else if (header.indexOf("Trident") > -1) { // IE11 문자열 깨짐 방지
			return "Trident";
		} else if (header.indexOf("Chrome") > -1) {
			return "Chrome";
		} else if (header.indexOf("Opera") > -1) {
			return "Opera";
		}
		return "Firefox";
	}

}
