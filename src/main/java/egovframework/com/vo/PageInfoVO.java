package egovframework.com.vo;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

public class PageInfoVO extends PaginationInfo{
	
	private String searchKeyword1;
	private String searchKeyword2;
	private String searchKeyword3;
	private String searchKeyword4;
	private String searchKeyword5;
	private String searchKeyword6;
	private String searchKeyword7;
	private String searchKeyword8;
	private String searchKeyword9;
	private String searchKeyword10;
	private String searchKeyword11;
	private String searchCondition1;
	private String searchCondition2;
	private String searchCondition3;
	private String searchCondition4;
	private String searchCondition5;
	private String searchCondition6;
	private String searchCondition7;
	private List<String> searchKeywordList1;
	
	
	private String centerCd;
	private String centerNm;
	private String deptCd;
	private String teamCd;
	private String userId;
	private String userNm;
	private String registerNo;
	private String pRegisterNo;
	private String registerNm;
	private String registerSeq;
	private String familySeq;
	private String progrmSeq;
	private String refnceCd;
	private String refnceCd2;
    private String counTypeDetail;
    private String progrmType;
	private String distIndvdSeq;
	private String stsfdgSeq;
	private String trSeq;
	private String oneDayReprt;
	private String groupId;
	private String sGubun;
	private String sGubun1;
	private String sGubun2;
	private String sGubun3;
	private String wideArea;
	
	private String sYear;
	private String sMonth;
	private String sDate;
	private String sDate01;
	private String sDate02;
	private String sDate03;
	private String sDate04;
	
	private String sHour01;
	private String sHour02;
	private String sMin01;
	private String sMin02;

	private String cstiType;
	
	private String distPageType;
	private String distSeq;
	private String distType;
	private String distTypeFrm;
	private String distGrupSeq;
	private String grupSeq;
	private String seSeq;
	private String orderSeq;
	private String boardType;
	private String infectious;
	
	private String excelFileNm;
	private String excelPageNm;
	
	private String eduSeq;
	
	private int userNo;
	private int hisSq;
	
	private String registSeq;
	private String trgterGrpSeq;
	private String trgterGrpGubun;
	private String targetTmpSeq;
	private String processingYn;
	
	private String researchRegistSeq;
	private String researchRegistSet;
	private String researchRegistGubun;
	
	private HashMap<String, Object> foreachData;	
	private HashMap<String, Object> foreachData2;
	
	private ArrayList<String> atdrnCenter;
	private ArrayList<String> atdrnDept;
	
	private String progrmGubun;
	private String progrsSn;
	private String ipAdress;
	private String ipSeq;
	
	private String distGubun;
	private String pageType;
	private String showRange;
	
	private String recordType;
	private String code						;
	private String progrmNm             	;
	private String applcntSeq             	;
	private String applcntNm             	;
	private String distCd	             	;
	private String recordLargeCd	        ;
	private String recordMiddleCd         	;
	private String startDe         			;
	private String endDe         			;
	private String recordClosingTypeCd      ;
	private String recordTypeCd         	;
	private String rangeTypeCd         		;
	private String applcntJobCd         	;
	private String emcTypeCd         		;
	private String emcNm         			;
	private String progrsSnType         	;
	private String searchGubun				;
	
	
	public String getRefnceCd2() {
		return refnceCd2;
	}
	public void setRefnceCd2(String refnceCd2) {
		this.refnceCd2 = refnceCd2;
	}
	public String getShowRange() {
		return showRange;
	}
	public void setShowRange(String showRange) {
		this.showRange = showRange;
	}
	public String getWideArea() {
		return wideArea;
	}
	public void setWideArea(String wideArea) {
		this.wideArea = wideArea;
	}
	public ArrayList<String> getAtdrnCenter() {
		return atdrnCenter;
	}
	public void setAtdrnCenter(ArrayList<String> atdrnCenter) {
		this.atdrnCenter = atdrnCenter;
	}
	public ArrayList<String> getAtdrnDept() {
		return atdrnDept;
	}
	public void setAtdrnDept(ArrayList<String> atdrnDept) {
		this.atdrnDept = atdrnDept;
	}
	public HashMap<String, Object> getForeachData2() {
		return foreachData2;
	}
	public void setForeachData2(HashMap<String, Object> foreachData2) {
		this.foreachData2 = foreachData2;
	}
	public String getGroupId() {
		return groupId;
	}
	public void setGroupId(String groupId) {
		this.groupId = groupId;
	}
	public String getsHour01() {
		return sHour01;
	}
	public void setsHour01(String sHour01) {
		this.sHour01 = sHour01;
	}
	public String getsHour02() {
		return sHour02;
	}
	public void setsHour02(String sHour02) {
		this.sHour02 = sHour02;
	}
	public String getsMin01() {
		return sMin01;
	}
	public void setsMin01(String sMin01) {
		this.sMin01 = sMin01;
	}
	public String getsMin02() {
		return sMin02;
	}
	public void setsMin02(String sMin02) {
		this.sMin02 = sMin02;
	}
	public String getSearchCondition6() {
		return searchCondition6;
	}
	public void setSearchCondition6(String searchCondition6) {
		this.searchCondition6 = searchCondition6;
	}
	public String getSearchCondition7() {
		return searchCondition7;
	}
	public List<String> getSearchKeywordList1() {
		return searchKeywordList1;
	}
	public void setSearchKeywordList1(List<String> searchKeywordList1) {
		this.searchKeywordList1 = searchKeywordList1;
	}
	public void setSearchCondition7(String searchCondition7) {
		this.searchCondition7 = searchCondition7;
	}
	public String getIpSeq() {
		return ipSeq;
	}
	public void setIpSeq(String ipSeq) {
		this.ipSeq = ipSeq;
	}
	public String getIpAdress() {
		return ipAdress;
	}
	public void setIpAdress(String ipAdress) {
		this.ipAdress = ipAdress;
	}
	public String getOneDayReprt() {
		return oneDayReprt;
	}
	public void setOneDayReprt(String oneDayReprt) {
		this.oneDayReprt = oneDayReprt;
	}
	public String getStsfdgSeq() {
		return stsfdgSeq;
	}
	public void setStsfdgSeq(String stsfdgSeq) {
		this.stsfdgSeq = stsfdgSeq;
	}
	public String getCstiType() {
		return cstiType;
	}
	public void setCstiType(String cstiType) {
		this.cstiType = cstiType;
	}
	public String getDistTypeFrm() {
		return distTypeFrm;
	}
	public void setDistTypeFrm(String distTypeFrm) {
		this.distTypeFrm = distTypeFrm;
	}
	public String getProgrmType() {
		return progrmType;
	}
	public void setProgrmType(String progrmType) {
		this.progrmType = progrmType;
	}
	public String getCounTypeDetail() {
		return counTypeDetail;
	}
	public void setCounTypeDetail(String counTypeDetail) {
		this.counTypeDetail = counTypeDetail;
	}
	public String getInfectious() {
		return infectious;
	}

	public void setInfectious(String infectious) {
		this.infectious = infectious;
	}

	public String getDistType() {
		return distType;
	}

	public void setDistType(String distType) {
		this.distType = distType;
	}

	public String getGrupSeq() {
		return grupSeq;
	}

	public void setGrupSeq(String grupSeq) {
		this.grupSeq = grupSeq;
	}

	public String getFamilySeq() {
		return familySeq;
	}

	public void setFamilySeq(String familySeq) {
		this.familySeq = familySeq;
	}

	public String getRegisterNm() {
		return registerNm;
	}

	public void setRegisterNm(String registerNm) {
		this.registerNm = registerNm;
	}

	public String getRegisterSeq() {
		return registerSeq;
	}

	public void setRegisterSeq(String registerSeq) {
		this.registerSeq = registerSeq;
	}

	public String getDistPageType() {
		return distPageType;
	}

	public void setDistPageType(String distPageType) {
		this.distPageType = distPageType;
	}

	public String getOrderSeq() {
		return orderSeq;
	}

	public void setOrderSeq(String orderSeq) {
		this.orderSeq = orderSeq;
	}

	public String getEduSeq() {
		return eduSeq;
	}

	public void setEduSeq(String eduSeq) {
		this.eduSeq = eduSeq;
	}

	public String getsDate() {
		return sDate;
	}

	public void setsDate(String sDate) {
		this.sDate = sDate;
	}

	public String getExcelPageNm() {
		return excelPageNm;
	}

	public void setExcelPageNm(String excelPageNm) {
		this.excelPageNm = excelPageNm;
	}

	public String getExcelFileNm() {
		return excelFileNm;
	}

	public void setExcelFileNm(String excelFileNm) {
		this.excelFileNm = excelFileNm;
	}

	public String getDistGrupSeq() {
		return distGrupSeq;
	}

	public void setDistGrupSeq(String distGrupSeq) {
		this.distGrupSeq = distGrupSeq;
	}

	public String getSeSeq() {
		return seSeq;
	}

	public void setSeSeq(String seSeq) {
		this.seSeq = seSeq;
	}

	public String getsGubun() {
		return sGubun;
	}

	public void setsGubun(String sGubun) {
		this.sGubun = sGubun;
	}
	
	public String getsGubun2() {
        return sGubun2;
    }

    public void setsGubun2(String sGubun2) {
        this.sGubun2 = sGubun2;
    }

	public String getsDate01() {
		return sDate01;
	}

	public void setsDate01(String sDate01) {
		this.sDate01 = sDate01;
	}

	public String getsDate02() {
		return sDate02;
	}

	public void setsDate02(String sDate02) {
		this.sDate02 = sDate02;
	}

	public String getDistIndvdSeq() {
		return distIndvdSeq;
	}

	public void setDistIndvdSeq(String distIndvdSeq) {
		this.distIndvdSeq = distIndvdSeq;
	}

	public String getsYear() {
		return sYear;
	}

	public void setsYear(String sYear) {
		this.sYear = sYear;
	}

	public String getsMonth() {
		return sMonth;
	}

	public void setsMonth(String sMonth) {
		this.sMonth = sMonth;
	}

	public String getTrSeq() {
		return trSeq;
	}

	public void setTrSeq(String trSeq) {
		this.trSeq = trSeq;
	}

	public String getUserNm() {
		return userNm;
	}

	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}

	
	public String getRegisterNo() {
		return registerNo;
	}

	public void setRegisterNo(String registerNo) {
		this.registerNo = registerNo;
	}

	public String getpRegisterNo() {
		return pRegisterNo;
	}
	public void setpRegisterNo(String pRegisterNo) {
		this.pRegisterNo = pRegisterNo;
	}
	
	public PageInfoVO() {
		super();
		setCurrentPageNo(1);
		setRecordCountPerPage(10);
		setPageSize(10);
	}
	
	public String getProgrmSeq() {
		return progrmSeq;
	}

	public void setProgrmSeq(String progrmSeq) {
		this.progrmSeq = progrmSeq;
	}

	@Override
	public void setCurrentPageNo(int currentPageNo) {
		super.setCurrentPageNo(currentPageNo);
	}
	
	@Override
	public void setRecordCountPerPage(int recordCountPerPage) {
		super.setRecordCountPerPage(recordCountPerPage);
	}

	@Override
	public void setPageSize(int pageSize) {
		super.setPageSize(pageSize);
	}

	@Override
	public void setTotalRecordCount(int totalRecordCount) {
		super.setTotalRecordCount(totalRecordCount);
	}

	public String getSearchKeyword1() {
		return searchKeyword1;
	}

	public void setSearchKeyword1(String searchKeyword1) {
		this.searchKeyword1 = searchKeyword1;
	}

	public String getSearchKeyword2() {
		return searchKeyword2;
	}

	public void setSearchKeyword2(String searchKeyword2) {
		this.searchKeyword2 = searchKeyword2;
	}

	public String getSearchKeyword3() {
		return searchKeyword3;
	}

	public void setSearchKeyword3(String searchKeyword3) {
		this.searchKeyword3 = searchKeyword3;
	}

	public String getSearchKeyword4() {
		return searchKeyword4;
	}

	public void setSearchKeyword4(String searchKeyword4) {
		this.searchKeyword4 = searchKeyword4;
	}
	
	public String getSearchKeyword5() {
		return searchKeyword5;
	}

	public void setSearchKeyword5(String searchKeyword5) {
		this.searchKeyword5 = searchKeyword5;
	}

	public String getSearchCondition1() {
		return searchCondition1;
	}

	public void setSearchCondition1(String searchCondition1) {
		this.searchCondition1 = searchCondition1;
	}

	public String getSearchCondition2() {
		return searchCondition2;
	}

	public void setSearchCondition2(String searchCondition2) {
		this.searchCondition2 = searchCondition2;
	}

	public String getSearchCondition3() {
		return searchCondition3;
	}

	public void setSearchCondition3(String searchCondition3) {
		this.searchCondition3 = searchCondition3;
	}

	public String getSearchCondition4() {
		return searchCondition4;
	}

	public void setSearchCondition4(String searchCondition4) {
		this.searchCondition4 = searchCondition4;
	}

	public String getCenterCd() {
		return centerCd;
	}

	public void setCenterCd(String centerCd) {
		this.centerCd = centerCd;
	}
	
	public String getCenterNm() {
		return centerNm;
	}
	
	public void setCenterNm(String centerNm) {
		this.centerNm = centerNm;
	}
	
	public String getDeptCd() {
		return deptCd;
	}

	public void setDeptCd(String deptCd) {
		this.deptCd = deptCd;
	}

	public String getTeamCd() {
		return teamCd;
	}

	public void setTeamCd(String teamCd) {
		this.teamCd = teamCd;
	}

	public String getUserId() {
		return userId;
	}

	public void setUserId(String userId) {
		this.userId = userId;
	}

	public String getBoardType() {
		return boardType;
	}

	public void setBoardType(String boardType) {
		this.boardType = boardType;
	}

	public String getDistSeq() {
		return distSeq;
	}

	public void setDistSeq(String distSeq) {
		this.distSeq = distSeq;
	}

	public String getRefnceCd() {
		return refnceCd;
	}

	public void setRefnceCd(String refnceCd) {
		this.refnceCd = refnceCd;
	}

    public int getUserNo() {
        return userNo;
    }

    public void setUserNo(int userNo) {
        this.userNo = userNo;
    }

    public String getsGubun1() {
        return sGubun1;
    }

    public void setsGubun1(String sGubun1) {
        this.sGubun1 = sGubun1;
    }

    public int getHisSq() {
        return hisSq;
    }

    public void setHisSq(int hisSq) {
        this.hisSq = hisSq;
    }
	public String getsGubun3() {
		return sGubun3;
	}
	public void setsGubun3(String sGubun3) {
		this.sGubun3 = sGubun3;
	}
	public String getRegistSeq() {
		return registSeq;
	}
	public void setRegistSeq(String registSeq) {
		this.registSeq = registSeq;
	}
	public String getTrgterGrpSeq() {
		return trgterGrpSeq;
	}
	public void setTrgterGrpSeq(String trgterGrpSeq) {
		this.trgterGrpSeq = trgterGrpSeq;
	}
	public String getTrgterGrpGubun() {
		return trgterGrpGubun;
	}
	public void setTrgterGrpGubun(String trgterGrpGubun) {
		this.trgterGrpGubun = trgterGrpGubun;
	}
	public String getTargetTmpSeq() {
		return targetTmpSeq;
	}
	public void setTargetTmpSeq(String targetTmpSeq) {
		this.targetTmpSeq = targetTmpSeq;
	}
	public String getProcessingYn() {
		return processingYn;
	}
	public void setProcessingYn(String processingYn) {
		this.processingYn = processingYn;
	}
	public String getResearchRegistSeq() {
		return researchRegistSeq;
	}
	public void setResearchRegistSeq(String researchRegistSeq) {
		this.researchRegistSeq = researchRegistSeq;
	}
	public String getResearchRegistSet() {
		return researchRegistSet;
	}
	public void setResearchRegistSet(String researchRegistSet) {
		this.researchRegistSet = researchRegistSet;
	}
	public String getSearchKeyword6() {
		return searchKeyword6;
	}
	public void setSearchKeyword6(String searchKeyword6) {
		this.searchKeyword6 = searchKeyword6;
	}
	public String getSearchKeyword7() {
		return searchKeyword7;
	}
	public void setSearchKeyword7(String searchKeyword7) {
		this.searchKeyword7 = searchKeyword7;
	}
	public String getSearchKeyword8() {
		return searchKeyword8;
	}
	public void setSearchKeyword8(String searchKeyword8) {
		this.searchKeyword8 = searchKeyword8;
	}
	public String getSearchKeyword9() {
		return searchKeyword9;
	}
	public void setSearchKeyword9(String searchKeyword9) {
		this.searchKeyword9 = searchKeyword9;
	}
	public String getSearchKeyword10() {
		return searchKeyword10;
	}
	public void setSearchKeyword10(String searchKeyword10) {
		this.searchKeyword10 = searchKeyword10;
	}
	public String getResearchRegistGubun() {
		return researchRegistGubun;
	}
	public void setResearchRegistGubun(String researchRegistGubun) {
		this.researchRegistGubun = researchRegistGubun;
	}
	public HashMap<String, Object> getForeachData() {
		return foreachData;
	}
	public void setForeachData(HashMap<String, Object> foreachData) {
		this.foreachData = foreachData;
	}
	public String getsDate03() {
		return sDate03;
	}
	public void setsDate03(String sDate03) {
		this.sDate03 = sDate03;
	}
	public String getsDate04() {
		return sDate04;
	}
	public void setsDate04(String sDate04) {
		this.sDate04 = sDate04;
	}
	public String getProgrmGubun() {
		return progrmGubun;
	}
	public void setProgrmGubun(String progrmGubun) {
		this.progrmGubun = progrmGubun;
	}
	public String getProgrsSn() {
		return progrsSn;
	}
	public void setProgrsSn(String progrsSn) {
		this.progrsSn = progrsSn;
	}
	public String getSearchCondition5() {
		return searchCondition5;
	}
	public void setSearchCondition5(String searchCondition5) {
		this.searchCondition5 = searchCondition5;
	}
	public String getSearchKeyword11() {
		return searchKeyword11;
	}
	public void setSearchKeyword11(String searchKeyword11) {
		this.searchKeyword11 = searchKeyword11;
	}
	public String getDistGubun() {
		return distGubun;
	}
	public void setDistGubun(String distGubun) {
		this.distGubun = distGubun;
	}
	public String getPageType() {
		return pageType;
	}
	public void setPageType(String pageType) {
		this.pageType = pageType;
	}
	public String getRecordType() {
		return recordType;
	}
	public void setRecordType(String recordType) {
		this.recordType = recordType;
	}
	public String getCode() {
		return code;
	}
	public void setCode(String code) {
		this.code = code;
	}
	public String getProgrmNm() {
		return progrmNm;
	}
	public void setProgrmNm(String progrmNm) {
		this.progrmNm = progrmNm;
	}
	public String getApplcntSeq() {
		return applcntSeq;
	}
	public void setApplcntSeq(String applcntSeq) {
		this.applcntSeq = applcntSeq;
	}
	public String getApplcntNm() {
		return applcntNm;
	}
	public void setApplcntNm(String applcntNm) {
		this.applcntNm = applcntNm;
	}
	public String getDistCd() {
		return distCd;
	}
	public void setDistCd(String distCd) {
		this.distCd = distCd;
	}
	public String getRecordLargeCd() {
		return recordLargeCd;
	}
	public void setRecordLargeCd(String recordLargeCd) {
		this.recordLargeCd = recordLargeCd;
	}
	public String getRecordMiddleCd() {
		return recordMiddleCd;
	}
	public void setRecordMiddleCd(String recordMiddleCd) {
		this.recordMiddleCd = recordMiddleCd;
	}
	public String getStartDe() {
		return startDe;
	}
	public void setStartDe(String startDe) {
		this.startDe = startDe;
	}
	public String getEndDe() {
		return endDe;
	}
	public void setEndDe(String endDe) {
		this.endDe = endDe;
	}
	public String getRecordClosingTypeCd() {
		return recordClosingTypeCd;
	}
	public void setRecordClosingTypeCd(String recordClosingTypeCd) {
		this.recordClosingTypeCd = recordClosingTypeCd;
	}
	public String getRecordTypeCd() {
		return recordTypeCd;
	}
	public void setRecordTypeCd(String recordTypeCd) {
		this.recordTypeCd = recordTypeCd;
	}
	public String getRangeTypeCd() {
		return rangeTypeCd;
	}
	public void setRangeTypeCd(String rangeTypeCd) {
		this.rangeTypeCd = rangeTypeCd;
	}
	public String getApplcntJobCd() {
		return applcntJobCd;
	}
	public void setApplcntJobCd(String applcntJobCd) {
		this.applcntJobCd = applcntJobCd;
	}
	public String getEmcTypeCd() {
		return emcTypeCd;
	}
	public void setEmcTypeCd(String emcTypeCd) {
		this.emcTypeCd = emcTypeCd;
	}
	public String getEmcNm() {
		return emcNm;
	}
	public void setEmcNm(String emcNm) {
		this.emcNm = emcNm;
	}
	public String getProgrsSnType() {
		return progrsSnType;
	}
	public void setProgrsSnType(String progrsSnType) {
		this.progrsSnType = progrsSnType;
	}
	public String getSearchGubun() {
		return searchGubun;
	}
	public void setSearchGubun(String searchGubun) {
		this.searchGubun = searchGubun;
	}
	
    
}
