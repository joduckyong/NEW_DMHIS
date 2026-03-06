package egovframework.ncts.progrs3.common.vo;

import java.util.List;

import egovframework.com.vo.CommonVO;

public class Progrs03VO extends CommonVO{
	private String progrsSeq;
	private String progrmSeq;
	private String progrsSn;
	private String grupNm;
	private String progrmType;
	private String progrsDe;
	private String progrsBeginTimeHour;
	private String progrsBeginTimeMin;
	private String progrsEndTimeHour;
	private String progrsEndTimeMin;
	private String progrsType;
	private String progrsCounType;
	private String counType;
	private String counTypeDetail;
	private String counTypeDetail2;
	private String progrmSe1;
	private String progrmSe2;
	private String progrmSe3;
	private String progrmSe4;
	private String progrmSe5;
	private String progrmSe6;
	private String progrmSe7;
	private String progrmSe9;
	private String progrmSe8;
	private String progrmSe8Detail;
	private String progrsCn;
	private String progrsCnSnapshot;
	private String vas;
	private String cgiS;
	private String progrsGroupType;
	private String closingType;
	private String closingTypeDetail;
	private String cntcAgency;
	private String cntcManager;
	private String mntrngAt;
	private String mntrngDe;
	private String remarks;
	private String returnUrl;
	private String assiCounType		;
	private String assiCounTypeDetail;
	private String assiCounTypeDetail2;
	private String medicalEquipment01;
	private String medicalEquipment02;
	private String medicalEquipment03;
	private String medicalEquipment04;
	private String medicalEquipmentDetail;
	private String progrmSn;
	private String centerCd;
	private String inputTemplate;
	private String tempYn;
	
	
	public String getCenterCd() {
		return centerCd;
	}
	public void setCenterCd(String centerCd) {
		this.centerCd = centerCd;
	}
	public String getProgrmSn() {
		return progrmSn;
	}
	public void setProgrmSn(String progrmSn) {
		this.progrmSn = progrmSn;
	}
	public String getAssiCounTypeDetail2() {
		return assiCounTypeDetail2;
	}
	public void setAssiCounTypeDetail2(String assiCounTypeDetail2) {
		this.assiCounTypeDetail2 = assiCounTypeDetail2;
	}
	public String getProgrmSe1() {
		return progrmSe1;
	}
	public void setProgrmSe1(String progrmSe1) {
		this.progrmSe1 = progrmSe1;
	}
	public String getProgrmSe2() {
		return progrmSe2;
	}
	public void setProgrmSe2(String progrmSe2) {
		this.progrmSe2 = progrmSe2;
	}
	public String getProgrmSe3() {
		return progrmSe3;
	}
	public void setProgrmSe3(String progrmSe3) {
		this.progrmSe3 = progrmSe3;
	}
	public String getProgrmSe4() {
		return progrmSe4;
	}
	public void setProgrmSe4(String progrmSe4) {
		this.progrmSe4 = progrmSe4;
	}
	public String getProgrmSe5() {
		return progrmSe5;
	}
	public void setProgrmSe5(String progrmSe5) {
		this.progrmSe5 = progrmSe5;
	}
	public String getProgrmSe6() {
		return progrmSe6;
	}
	public void setProgrmSe6(String progrmSe6) {
		this.progrmSe6 = progrmSe6;
	}
	public String getProgrmSe7() {
		return progrmSe7;
	}
	public void setProgrmSe7(String progrmSe7) {
		this.progrmSe7 = progrmSe7;
	}
	public String getProgrmSe9() {
		return progrmSe9;
	}
	public void setProgrmSe9(String progrmSe9) {
		this.progrmSe9 = progrmSe9;
	}
	public String getProgrmSe8() {
		return progrmSe8;
	}
	public void setProgrmSe8(String progrmSe8) {
		this.progrmSe8 = progrmSe8;
	}
	
	public String getProgrmSe8Detail() {
		return progrmSe8Detail;
	}
	public void setProgrmSe8Detail(String progrmSe8Detail) {
		this.progrmSe8Detail = progrmSe8Detail;
	}
	public String getMedicalEquipment01() {
		return medicalEquipment01;
	}
	public void setMedicalEquipment01(String medicalEquipment01) {
		this.medicalEquipment01 = medicalEquipment01;
	}
	public String getMedicalEquipment02() {
		return medicalEquipment02;
	}
	public void setMedicalEquipment02(String medicalEquipment02) {
		this.medicalEquipment02 = medicalEquipment02;
	}
	public String getMedicalEquipment03() {
		return medicalEquipment03;
	}
	public void setMedicalEquipment03(String medicalEquipment03) {
		this.medicalEquipment03 = medicalEquipment03;
	}
	public String getMedicalEquipment04() {
		return medicalEquipment04;
	}
	public void setMedicalEquipment04(String medicalEquipment04) {
		this.medicalEquipment04 = medicalEquipment04;
	}
	public String getMedicalEquipmentDetail() {
		return medicalEquipmentDetail;
	}
	public void setMedicalEquipmentDetail(String medicalEquipmentDetail) {
		this.medicalEquipmentDetail = medicalEquipmentDetail;
	}
	public String getGrupNm() {
		return grupNm;
	}
	public void setGrupNm(String grupNm) {
		this.grupNm = grupNm;
	}
	private List<ProgrmAtdrnDetail03VO> atdrnDetailList;
	
	public List<ProgrmAtdrnDetail03VO> getAtdrnDetailList() {
		return atdrnDetailList;
	}
	public void setAtdrnDetailList(List<ProgrmAtdrnDetail03VO> atdrnDetailList) {
		this.atdrnDetailList = atdrnDetailList;
	}
	public String getProgrsSn() {
		return progrsSn;
	}
	public void setProgrsSn(String progrsSn) {
		this.progrsSn = progrsSn;
	}
	public String getProgrsCnSnapshot() {
		return progrsCnSnapshot;
	}
	public void setProgrsCnSnapshot(String progrsCnSnapshot) {
		this.progrsCnSnapshot = progrsCnSnapshot;
	}
	public String getAssiCounType() {
		return assiCounType;
	}
	public void setAssiCounType(String assiCounType) {
		this.assiCounType = assiCounType;
	}
	public String getAssiCounTypeDetail() {
		return assiCounTypeDetail;
	}
	public void setAssiCounTypeDetail(String assiCounTypeDetail) {
		this.assiCounTypeDetail = assiCounTypeDetail;
	}
	public String getReturnUrl() {
		return returnUrl;
	}
	public void setReturnUrl(String returnUrl) {
		this.returnUrl = returnUrl;
	}
	public String getRemarks() {
		return remarks;
	}
	public void setRemarks(String remarks) {
		this.remarks = remarks;
	}
	public String getProgrsSeq() {
		return progrsSeq;
	}
	public void setProgrsSeq(String progrsSeq) {
		this.progrsSeq = progrsSeq;
	}
	public String getProgrmSeq() {
		return progrmSeq;
	}
	public void setProgrmSeq(String progrmSeq) {
		this.progrmSeq = progrmSeq;
	}
	public String getProgrmType() {
		return progrmType;
	}
	public void setProgrmType(String progrmType) {
		this.progrmType = progrmType;
	}
	public String getProgrsDe() {
		return progrsDe;
	}
	public void setProgrsDe(String progrsDe) {
		this.progrsDe = progrsDe;
	}
	public String getProgrsBeginTimeHour() {
		return progrsBeginTimeHour;
	}
	public void setProgrsBeginTimeHour(String progrsBeginTimeHour) {
		this.progrsBeginTimeHour = progrsBeginTimeHour;
	}
	public String getProgrsBeginTimeMin() {
		return progrsBeginTimeMin;
	}
	public void setProgrsBeginTimeMin(String progrsBeginTimeMin) {
		this.progrsBeginTimeMin = progrsBeginTimeMin;
	}
	public String getProgrsEndTimeHour() {
		return progrsEndTimeHour;
	}
	public void setProgrsEndTimeHour(String progrsEndTimeHour) {
		this.progrsEndTimeHour = progrsEndTimeHour;
	}
	public String getProgrsEndTimeMin() {
		return progrsEndTimeMin;
	}
	public void setProgrsEndTimeMin(String progrsEndTimeMin) {
		this.progrsEndTimeMin = progrsEndTimeMin;
	}
	public String getProgrsType() {
		return progrsType;
	}
	public void setProgrsType(String progrsType) {
		this.progrsType = progrsType;
	}
	public String getCounType() {
		return counType;
	}
	public void setCounType(String counType) {
		this.counType = counType;
	}
	public String getCounTypeDetail() {
		return counTypeDetail;
	}
	public void setCounTypeDetail(String counTypeDetail) {
		this.counTypeDetail = counTypeDetail;
	}
	
	public String getCounTypeDetail2() {
		return counTypeDetail2;
	}
	public void setCounTypeDetail2(String counTypeDetail2) {
		this.counTypeDetail2 = counTypeDetail2;
	}
	public String getProgrsCn() {
		return progrsCn;
	}
	public void setProgrsCn(String progrsCn) {
		this.progrsCn = progrsCn;
	}
	public String getVas() {
		return vas;
	}
	public void setVas(String vas) {
		this.vas = vas;
	}
	public String getCgiS() {
		return cgiS;
	}
	public void setCgiS(String cgiS) {
		this.cgiS = cgiS;
	}
	public String getProgrsGroupType() {
		return progrsGroupType;
	}
	public void setProgrsGroupType(String progrsGroupType) {
		this.progrsGroupType = progrsGroupType;
	}
	public String getClosingType() {
		return closingType;
	}
	public void setClosingType(String closingType) {
		this.closingType = closingType;
	}
	public String getClosingTypeDetail() {
		return closingTypeDetail;
	}
	public void setClosingTypeDetail(String closingTypeDetail) {
		this.closingTypeDetail = closingTypeDetail;
	}
	public String getCntcAgency() {
		return cntcAgency;
	}
	public void setCntcAgency(String cntcAgency) {
		this.cntcAgency = cntcAgency;
	}
	public String getCntcManager() {
		return cntcManager;
	}
	public void setCntcManager(String cntcManager) {
		this.cntcManager = cntcManager;
	}
	public String getMntrngAt() {
		return mntrngAt;
	}
	public void setMntrngAt(String mntrngAt) {
		this.mntrngAt = mntrngAt;
	}
	public String getMntrngDe() {
		return mntrngDe;
	}
	public void setMntrngDe(String mntrngDe) {
		this.mntrngDe = mntrngDe;
	}
	public String getProgrsCounType() {
		return progrsCounType;
	}
	public void setProgrsCounType(String progrsCounType) {
		this.progrsCounType = progrsCounType;
	}
	public String getInputTemplate() {
		return inputTemplate;
	}
	public void setInputTemplate(String inputTemplate) {
		this.inputTemplate = inputTemplate;
	}
	public String getTempYn() {
		return tempYn;
	}
	public void setTempYn(String tempYn) {
		this.tempYn = tempYn;
	}
	
}
