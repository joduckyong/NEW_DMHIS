package egovframework.com.file.controller;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.net.URLEncoder;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.Map.Entry;

import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.lang3.StringUtils;
import org.apache.poi.hssf.usermodel.HSSFCellStyle;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.FillPatternType;
import org.apache.poi.ss.usermodel.IndexedColors;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.xssf.streaming.SXSSFRow;
import org.apache.poi.xssf.streaming.SXSSFSheet;
import org.apache.poi.xssf.streaming.SXSSFWorkbook;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ResourceLoader;
import org.springframework.stereotype.Component;

import egovframework.com.cmm.service.EgovProperties;


@Component
public class LargeExcelDownloadView {
	
	@Autowired
	ResourceLoader resourceLoader;

	private static Logger log = LoggerFactory.getLogger(ExcelDownloadView.class);
	private static int FIRST_SHEET_INDEX = 0;
	private static int ROW_ACCESS_WINDOW_SIZE = 500;
	private static final String fileStorePath = EgovProperties.getProperty("Globals.fileStorePath");
    
//	public void download(HttpServletRequest request, HttpServletResponse response, HashMap<String, Object> paramMap,
//			String fileName, String templateFile) throws IOException {
//		
//		String tempPath = request.getSession().getServletContext().getRealPath("/WEB-INF/report");
//		
//		if(fileName.indexOf("../") >= 0){
//			fileName = fileName.replaceAll("../", "");
//		}
//		if(templateFile.indexOf("../") >= 0){
//			templateFile = templateFile.replaceAll("../", "");
//		}
//		
//		SXSSFWorkbook sxssfWorkbook = null;
//		try {
//			 InputStream is = new BufferedInputStream(new FileInputStream(tempPath + "/" + templateFile));
//			 setDisposition(fileName,request,response);
//			 
//			 XSSFWorkbook xssfWorkbook = new XSSFWorkbook(is);
//			 int sheetNum = xssfWorkbook.getNumberOfSheets();
//			 sxssfWorkbook = new SXSSFWorkbook(xssfWorkbook, ROW_ACCESS_WINDOW_SIZE);
//			 
//			 for(int i=0; i<sheetNum; i++) {
//				 XSSFSheet orginSheet = xssfWorkbook.getSheetAt(i);
//				 int rowNo = orginSheet.getLastRowNum();
//				 
//				 Sheet sheet = null;
//				 Cell cell = null;
//				 
//				 // 셀 헤더 카운트
//				 // int cellHeaderIndex = 0;								
//				 int cellIndex = 0;								
//				 
//				 sheet = sxssfWorkbook.getSheetAt(i); // 워크시트 생성
//				 sxssfWorkbook.setCompressTempFiles(true); // 임시파일 압축
//				 
//				 List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) paramMap.get("rslist"+i);
//				 /*String headerName = paramMap.get("headerName").toString();
//			String headerColnms[] = headerName.split(",");*/
//				 String name = paramMap.get("name"+i).toString();
//				 String columns[] = name.split(",");
//				 
//				 // Row row = sheet.createRow(rowNo);
//				 // header 생성
//				 /*for(String header : headerColnms) {
//					cell = row.createCell(cellHeaderIndex++);
//					cell.setCellValue(header);
//					//cell.setCellStyle(createBodyStyle(workbook, "CENTER");
//				}*/
//				 
//				 //row = sheet.createRow(rowNo);
//				 
//				 CellStyle cellStyle = getCellStyle(sxssfWorkbook);
//				 // 데이터 생성
//				 for (Map<String, Object> tempRow : rslist) {
//					 cellIndex = null == paramMap.get("cellIndex") ? 0 :Integer.parseInt(paramMap.get("cellIndex").toString());
//					 Row row = sheet.createRow(++rowNo);
//					 
//					 for(String key : columns) {
//						 if(StringUtils.isEmpty(key)) {
//							 continue;
//						 }
//						 
//						 cell = row.createCell(cellIndex);
//						 if(null != paramMap.get("cellStyle")) cell.setCellStyle(cellStyle);
//						 
//						 Object value = tempRow.get(key);
//						 
//						 if (value instanceof BigDecimal) {
//							 cell.setCellValue(((BigDecimal) value).toString());
//						 } else if (value instanceof Double) {
//							 cell.setCellValue(((Double) value).toString());
//						 } else if (value instanceof Long) {
//							 cell.setCellValue(((Long) value).toString());
//						 } else if (value instanceof Integer) {
//							 cell.setCellValue(((Integer) value).toString());
//						 } else {
//							 cell.setCellValue((String) value);
//						 }
//						 
//						 cellIndex++;
//					 }
//				 }	 
//				 ((SXSSFSheet) sheet).flushRows(rslist.size());
//			 }
//			 ServletOutputStream output = response.getOutputStream();
//			 output.flush();
//			 sxssfWorkbook.write(output);
//			 output.flush();			 
//			 output.close();	
//			 sxssfWorkbook.dispose();
//			
//		} catch (IOException e) {
//			if(log.isDebugEnabled()) log.debug(e.getMessage());
//		} catch (Exception e) {
//			if(log.isDebugEnabled()) log.debug(e.getMessage());
//		} finally {
//			if(null != sxssfWorkbook) sxssfWorkbook.close();
//		}
//	}
	
	public void download(HttpServletRequest request, HttpServletResponse response,
	        HashMap<String, Object> paramMap, String fileName, String templateFile) throws IOException {

	    // 1. 경로 조작 방어: Path.normalize() + basePath 탈출 검증
	    String tempPath = request.getSession().getServletContext().getRealPath("/WEB-INF/report");
	    Path basePath = Paths.get(tempPath).toAbsolutePath().normalize();
	    Path resolvedTemplate = basePath.resolve(templateFile).normalize();
	    Path resolvedFileName = basePath.resolve(fileName).normalize();

	    if (!resolvedTemplate.startsWith(basePath) || !resolvedFileName.startsWith(basePath)) {
	        log.warn("경로 조작 시도 감지: fileName={}, templateFile={}", fileName, templateFile);
	        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
	        return;
	    }

	    SXSSFWorkbook sxssfWorkbook = null;

	    // 2. InputStream과 XSSFWorkbook을 try-with-resources로 자동 해제
	    try (InputStream is = new BufferedInputStream(
	                new FileInputStream(resolvedTemplate.toFile()));
	         XSSFWorkbook xssfWorkbook = new XSSFWorkbook(is)) {

	        setDisposition(resolvedFileName.getFileName().toString(), request, response);

	        int sheetNum = xssfWorkbook.getNumberOfSheets();
	        sxssfWorkbook = new SXSSFWorkbook(xssfWorkbook, ROW_ACCESS_WINDOW_SIZE);
	        sxssfWorkbook.setCompressTempFiles(true);

	        for (int i = 0; i < sheetNum; i++) {
	            XSSFSheet originSheet = xssfWorkbook.getSheetAt(i);
	            int rowNo = originSheet.getLastRowNum();

	            Sheet sheet = sxssfWorkbook.getSheetAt(i);
	            CellStyle cellStyle = getCellStyle(sxssfWorkbook);

	            List<HashMap<String, Object>> rslist =
	                (List<HashMap<String, Object>>) paramMap.get("rslist" + i);
	            String[] columns = paramMap.get("name" + i).toString().split(",");

	            for (Map<String, Object> tempRow : rslist) {
	                int cellIndex = (paramMap.get("cellIndex") == null)
	                    ? 0 : Integer.parseInt(paramMap.get("cellIndex").toString());

	                Row row = sheet.createRow(++rowNo);

	                for (String key : columns) {
	                    if (StringUtils.isEmpty(key)) continue;

	                    Cell cell = row.createCell(cellIndex);
	                    if (paramMap.get("cellStyle") != null) cell.setCellStyle(cellStyle);

	                    Object value = tempRow.get(key);
	                    if      (value instanceof BigDecimal) cell.setCellValue(value.toString());
	                    else if (value instanceof Double)     cell.setCellValue(value.toString());
	                    else if (value instanceof Long)       cell.setCellValue(value.toString());
	                    else if (value instanceof Integer)    cell.setCellValue(value.toString());
	                    else                                  cell.setCellValue((String) value);

	                    cellIndex++;
	                }
	            }
	            ((SXSSFSheet) sheet).flushRows(rslist.size());
	        }

	        // 3. ServletOutputStream도 try-with-resources로 관리
	        try (ServletOutputStream output = response.getOutputStream()) {
	            sxssfWorkbook.write(output);
	            output.flush();
	        }
	        sxssfWorkbook.dispose();

	    } catch (IOException e) {
	        if (log.isDebugEnabled()) log.debug(e.getMessage());
	    } catch (Exception e) {
	        if (log.isDebugEnabled()) log.debug(e.getMessage());
	    } finally {
	        // 4. SXSSFWorkbook은 Closeable이므로 finally에서 안전하게 해제
	        if (sxssfWorkbook != null) {
	            try { sxssfWorkbook.close(); } catch (IOException ignored) {}
	        }
	    }
	}
	
	public void serverSave(HttpServletRequest request, HttpServletResponse response, HashMap<String, Object> paramMap,
	        String fileName, String templateFile, String savePath) throws IOException {

	    String tempPath = request.getSession().getServletContext().getRealPath("/WEB-INF/report");

	    if (fileName.indexOf("../") >= 0) {
	        fileName = fileName.replaceAll("../", "");
	    }
	    if (templateFile.indexOf("../") >= 0) {
	        templateFile = templateFile.replaceAll("../", "");
	    }

	    SXSSFWorkbook sxssfWorkbook = null;
	    FileOutputStream outputStream = null;
	    try {
	        InputStream is = new BufferedInputStream(new FileInputStream(tempPath + "/" + templateFile));

	        XSSFWorkbook xssfWorkbook = new XSSFWorkbook(is);
	        int sheetNum = xssfWorkbook.getNumberOfSheets();
	        sxssfWorkbook = new SXSSFWorkbook(xssfWorkbook, ROW_ACCESS_WINDOW_SIZE);

	        for (int i = 0; i < sheetNum; i++) {
	            SXSSFSheet sheet = sxssfWorkbook.getSheetAt(i);
	            int rowNo = sheet.getLastRowNum();

	            List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) paramMap.get("rslist" + i);

	            String name = paramMap.get("name" + i).toString();
	            String columns[] = name.split(",");

	            CellStyle cellStyle = getCellStyle(sxssfWorkbook);
	            for (Map<String, Object> tempRow : rslist) {
	                int cellIndex = null == paramMap.get("cellIndex") ? 0 : Integer.parseInt(paramMap.get("cellIndex").toString());
	                Row row = sheet.createRow(++rowNo);

	                for (String key : columns) {
	                    if (StringUtils.isEmpty(key)) {
	                        continue;
	                    }

	                    Cell cell = row.createCell(cellIndex);
	                    if (null != paramMap.get("cellStyle")) cell.setCellStyle(cellStyle);

	                    Object value = tempRow.get(key);

	                    if (value instanceof BigDecimal) {
	                        cell.setCellValue(((BigDecimal) value).toString());
	                    } else if (value instanceof Double) {
	                        cell.setCellValue(((Double) value).toString());
	                    } else if (value instanceof Long) {
	                        cell.setCellValue(((Long) value).toString());
	                    } else if (value instanceof Integer) {
	                        cell.setCellValue(((Integer) value).toString());
	                    } else {
	                        cell.setCellValue((String) value);
	                    }

	                    cellIndex++;
	                }
	            }
	            sheet.flushRows(rslist.size());
	        }
	        
			File saveFolder = new File(savePath);
			if(!saveFolder.exists() || saveFolder.isFile()){
				saveFolder.mkdirs();
			}	        

	        outputStream = new FileOutputStream(savePath + fileName);
	        sxssfWorkbook.write(outputStream);
	    } catch (IOException e) {
	        if (log.isDebugEnabled()) log.debug(e.getMessage());
	    } catch (Exception e) {
	        if (log.isDebugEnabled()) log.debug(e.getMessage());
	    } finally {
	        if (null != sxssfWorkbook) sxssfWorkbook.close();
	        if (null != outputStream) {
	            outputStream.flush();
	            outputStream.close();
	        }
	    }
	}
	
	public void groupDownload(HttpServletRequest request, HttpServletResponse response, HashMap<String, Object> paramMap,
			String fileName, String templateFile) throws IOException {
		
		String tempPath = request.getSession().getServletContext().getRealPath("/WEB-INF/report");
		
		if(fileName.indexOf("../") >= 0){
			fileName = fileName.replaceAll("../", "");
		}
		if(templateFile.indexOf("../") >= 0){
			templateFile = templateFile.replaceAll("../", "");
		}
		
		SXSSFWorkbook sxssfWorkbook = null;
		try {
			 InputStream is = new BufferedInputStream(new FileInputStream(tempPath + "/" + templateFile));
			 setDisposition(fileName,request,response);
			 
			 XSSFWorkbook xssfWorkbook = new XSSFWorkbook(is);
			 int sheetNum = (int) paramMap.get("size");
			 sxssfWorkbook = new SXSSFWorkbook(xssfWorkbook, ROW_ACCESS_WINDOW_SIZE);
			 
			 for(int i=0; i<sheetNum; i++) {
//				 XSSFSheet orginSheet = xssfWorkbook.getSheetAt(i);
				 int rowNo = 0;
				 
				 Sheet sheet = null;
				 Cell cell = null;
				 
				 // 셀 헤더 카운트
				 // int cellHeaderIndex = 0;								
				 int cellIndex = 0;	
				 
				 
				 if(i == 0) {	//메인 시트
					 sheet = sxssfWorkbook.getSheetAt(i); // 워크시트 생성
				 }else {
					 sheet = sxssfWorkbook.createSheet("Sheet"+i);	// 워크시트 생성
				 }
				 
				 sxssfWorkbook.setCompressTempFiles(true); // 임시파일 압축
				 
				 List<HashMap<String, Object>> rslist = (List<HashMap<String, Object>>) paramMap.get("rslist"+i);
				 String headerName = paramMap.get("headerName"+i).toString();
				 String headerColnms[] = headerName.split(",");
				 String name = paramMap.get("name"+i).toString();
				 String columns[] = name.split(",");
				 
				 Row row = sheet.createRow(rowNo);
				 // header 스타일 생성
				 CellStyle headerCellStyle = getCellStyle(sxssfWorkbook);
				// 셀의 텍스트 가운데정렬
				 headerCellStyle.setAlignment(CellStyle.ALIGN_CENTER);
				 headerCellStyle.setVerticalAlignment(CellStyle.VERTICAL_CENTER);
				 // 셀 테두리 지정 
				 headerCellStyle.setBorderBottom(HSSFCellStyle.BORDER_THIN);
				 headerCellStyle.setBorderRight(HSSFCellStyle.BORDER_THIN);
				 headerCellStyle.setBorderLeft(HSSFCellStyle.BORDER_MEDIUM);
				 headerCellStyle.setBorderTop(HSSFCellStyle.BORDER_MEDIUM);
				 
				 headerCellStyle.setFillForegroundColor(IndexedColors.LIGHT_ORANGE.getIndex());
				 headerCellStyle.setFillPattern((short)FillPatternType.SOLID_FOREGROUND.ordinal());
				 
				 for(String header : headerColnms) {
					cell = row.createCell(cellIndex++);
					cell.setCellValue(header);
					cell.setCellStyle(headerCellStyle);
					//cell.setCellStyle(createBodyStyle(workbook, "CENTER");
				}
				 
				 //row = sheet.createRow(rowNo);
				 
				 CellStyle cellStyle = getCellStyle(sxssfWorkbook);
				 // 데이터 생성
				 for (Map<String, Object> tempRow : rslist) {
					 cellIndex = null == paramMap.get("cellIndex") ? 0 :Integer.parseInt(paramMap.get("cellIndex").toString());
					 row = sheet.createRow(++rowNo);
					 
					 for (String key : columns) {
	                    if (StringUtils.isEmpty(key)) {
	                        continue;
	                    }
						
						cell = row.createCell(cellIndex);
						if(null != paramMap.get("cellStyle")) cell.setCellStyle(cellStyle);
						 
						Object value = tempRow.get(key);
						 
						 if (value instanceof BigDecimal) {
							 cell.setCellValue(((BigDecimal) value).toString());
						 } else if (value instanceof Double) {
							 cell.setCellValue(((Double) value).toString());
						 } else if (value instanceof Long) {
							 cell.setCellValue(((Long) value).toString());
						 } else if (value instanceof Integer) {
							 cell.setCellValue(((Integer) value).toString());
						 } else {
							 cell.setCellValue((String) value);
						 }
						 
						 cellIndex++;
					}
				 }	 
				 ((SXSSFSheet) sheet).flushRows(rslist.size());
			 }
			 ServletOutputStream output = response.getOutputStream();
			 output.flush();
			 sxssfWorkbook.write(output);
			 output.flush();			 
			 output.close();	
			 sxssfWorkbook.dispose();
			
		} catch (IOException e) {
			if(log.isDebugEnabled()) log.debug(e.getMessage());
		} catch (Exception e) {
			if(log.isDebugEnabled()) log.debug(e.getMessage());
		} finally {
			if(null != sxssfWorkbook) sxssfWorkbook.close();
		}
	}
	
	private CellStyle getCellStyle(SXSSFWorkbook sxssfWorkbook) {
		CellStyle centerBorder = sxssfWorkbook.createCellStyle();
		
		centerBorder.setAlignment(CellStyle.ALIGN_CENTER); //가운데 정렬
		centerBorder.setVerticalAlignment(CellStyle.VERTICAL_CENTER); //높이 가운데 정렬
		
		centerBorder.setBorderRight(HSSFCellStyle.BORDER_THIN);
		centerBorder.setBorderLeft(HSSFCellStyle.BORDER_THIN);
		centerBorder.setBorderTop(HSSFCellStyle.BORDER_THIN);
		centerBorder.setBorderBottom(HSSFCellStyle.BORDER_THIN);
		
		return centerBorder;
	}
	
	private void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) throws Exception {
		String bobjRowser = getBobjRowser(request);

		String encodedFilename = null;

		if (bobjRowser.equals("MSIE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (bobjRowser.equals("Trident")) { // IE11 문자열 깨짐 방지
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (bobjRowser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (bobjRowser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (bobjRowser.equals("Chrome")) {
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
			throw new IOException("Not supported bobjRowser");
		}
		response.setContentType("application/msexcel");
		response.setHeader("Content-Disposition", "attachment; filename=\"" + encodedFilename + ".xlsx\"");

		if ("Opera".equals(bobjRowser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
    
    private String getBobjRowser(HttpServletRequest request) {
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
    
    public Map<String, String> getExcelHeaderName(HttpServletRequest request, HttpServletResponse response, String templateFile) throws IOException {
		
    	Map<String, String> map = new HashMap<>();
		String tempPath = request.getSession().getServletContext().getRealPath("/WEB-INF/report");
		
		if(templateFile.indexOf("../") >= 0){
			templateFile = templateFile.replaceAll("../", "");
		}
		
		SXSSFWorkbook sxssfWorkbook = null;
		try {
			 InputStream is = new BufferedInputStream(new FileInputStream(tempPath + "/" + templateFile));
			 
			 XSSFWorkbook xssfWorkbook = new XSSFWorkbook(is);
			 int sheetNum = xssfWorkbook.getNumberOfSheets();
			 sxssfWorkbook = new SXSSFWorkbook(xssfWorkbook, ROW_ACCESS_WINDOW_SIZE);
			 
			 
			 for(int i=0; i<sheetNum; i++) {
				 XSSFSheet orginSheet = xssfWorkbook.getSheetAt(i);
				 
				 int rowNo = 0;
				 
				 //1번째 행
				 XSSFRow row = orginSheet.getRow(rowNo);
				 
				 List<String> headerList = new ArrayList<String>();
				 if(row != null){
					 int cells = row.getPhysicalNumberOfCells();
					 for(int cellIndex = 0; cellIndex <= cells; cellIndex++){
						XSSFCell cell = row.getCell(cellIndex);      
	                    String value = "";
	                    if(cell == null){ // 빈 셀 체크 
	                        continue;
	                    }else{
	                        // 타입 별로 내용을 읽는다
	                        switch (cell.getCellType()){
	                        case XSSFCell.CELL_TYPE_FORMULA:
	                            value = cell.getCellFormula();
	                            break;
	                        case XSSFCell.CELL_TYPE_NUMERIC:
	                            value = cell.getNumericCellValue() + "";
	                            break;
	                        case XSSFCell.CELL_TYPE_STRING:
	                            value = cell.getStringCellValue() + "";
	                            break;
	                        case XSSFCell.CELL_TYPE_BLANK:
	                            value = cell.getBooleanCellValue() + "";
	                            break;
	                        case XSSFCell.CELL_TYPE_ERROR:
	                            value = cell.getErrorCellValue() + "";
	                            break;
	                        }
	                    }
	                    
	                    headerList.add(value);
					 }
				 }
				 
				 map.put("header"+i, String.join(",", headerList));
			 }
			
		} catch (IOException e) {
			if(log.isDebugEnabled()) log.debug(e.getMessage());
		} catch (Exception e) {
			if(log.isDebugEnabled()) log.debug(e.getMessage());
		} finally {
			if(null != sxssfWorkbook) sxssfWorkbook.close();
		}
		
		return map;
	}

}
