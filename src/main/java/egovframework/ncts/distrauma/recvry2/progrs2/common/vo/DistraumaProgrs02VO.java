package egovframework.ncts.distrauma.recvry2.progrs2.common.vo;

import java.util.List;

import egovframework.com.vo.CommonVO;

public class DistraumaProgrs02VO extends CommonVO{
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
	private String progrsMntrngType;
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
	private String atndncStat      ;
	private String atdrnDetailSeq  ;
	private String unknownMedicalEquipment;
	private String atdrnCgiS;
	private String atdrnVas;
	private String atdrnMedicalEquipment01;
	private String atdrnMedicalEquipment02;
	private String atdrnMedicalEquipment03;
	private String atdrnMedicalEquipment04;
	private String atdrnMedicalEquipment04Detail;
	private String progrmSn;
	private String centerCd;
	private String registerSeq;
	private String emcId;
	private String emcJob;
	private String subEmcId;
	private String subEmcJob;
	private String inputTemplate;
	private String tempYn;
	private String mntrng1Seq;
	private String mntrng3Seq;
	private String mntrng6Seq;
	private String closeSeq;
	
	
	public String getCloseSeq() {
		return closeSeq;
	}
	public void setCloseSeq(String closeSeq) {
		this.closeSeq = closeSeq;
	}
	public String getMntrng1Seq() {
		return mntrng1Seq;
	}
	public void setMntrng1Seq(String mntrng1Seq) {
		this.mntrng1Seq = mntrng1Seq;
	}
	public String getMntrng3Seq() {
		return mntrng3Seq;
	}
	public void setMntrng3Seq(String mntrng3Seq) {
		this.mntrng3Seq = mntrng3Seq;
	}
	public String getMntrng6Seq() {
		return mntrng6Seq;
	}
	public void setMntrng6Seq(String mntrng6Seq) {
		this.mntrng6Seq = mntrng6Seq;
	}
	public String getProgrsMntrngType() {
		return progrsMntrngType;
	}
	public void setProgrsMntrngType(String progrsMntrngType) {
		this.progrsMntrngType = progrsMntrngType;
	}
	public String getAtdrnDetailSeq() {
		return atdrnDetailSeq;
	}
	public void setAtdrnDetailSeq(String atdrnDetailSeq) {
		this.atdrnDetailSeq = atdrnDetailSeq;
	}
	public String getAtndncStat() {
		return atndncStat;
	}
	public void setAtndncStat(String atndncStat) {
		this.atndncStat = atndncStat;
	}
	public String getUnknownMedicalEquipment() {
		return unknownMedicalEquipment;
	}
	public void setUnknownMedicalEquipment(String unknownMedicalEquipment) {
		this.unknownMedicalEquipment = unknownMedicalEquipment;
	}
	public String getAtdrnCgiS() {
		return atdrnCgiS;
	}
	public void setAtdrnCgiS(String atdrnCgiS) {
		this.atdrnCgiS = atdrnCgiS;
	}
	public String getAtdrnVas() {
		return atdrnVas;
	}
	public void setAtdrnVas(String atdrnVas) {
		this.atdrnVas = atdrnVas;
	}
	public String getAtdrnMedicalEquipment01() {
		return atdrnMedicalEquipment01;
	}
	public void setAtdrnMedicalEquipment01(String atdrnMedicalEquipment01) {
		this.atdrnMedicalEquipment01 = atdrnMedicalEquipment01;
	}
	public String getAtdrnMedicalEquipment02() {
		return atdrnMedicalEquipment02;
	}
	public void setAtdrnMedicalEquipment02(String atdrnMedicalEquipment02) {
		this.atdrnMedicalEquipment02 = atdrnMedicalEquipment02;
	}
	public String getAtdrnMedicalEquipment03() {
		return atdrnMedicalEquipment03;
	}
	public void setAtdrnMedicalEquipment03(String atdrnMedicalEquipment03) {
		this.atdrnMedicalEquipment03 = atdrnMedicalEquipment03;
	}
	public String getAtdrnMedicalEquipment04() {
		return atdrnMedicalEquipment04;
	}
	public void setAtdrnMedicalEquipment04(String atdrnMedicalEquipment04) {
		this.atdrnMedicalEquipment04 = atdrnMedicalEquipment04;
	}
	public String getAtdrnMedicalEquipment04Detail() {
		return atdrnMedicalEquipment04Detail;
	}
	public void setAtdrnMedicalEquipment04Detail(String atdrnMedicalEquipment04Detail) {
		this.atdrnMedicalEquipment04Detail = atdrnMedicalEquipment04Detail;
	}
	public String getEmcId() {
		return emcId;
	}
	public void setEmcId(String emcId) {
		this.emcId = emcId;
	}
	public String getEmcJob() {
		return emcJob;
	}
	public void setEmcJob(String emcJob) {
		this.emcJob = emcJob;
	}
	public String getSubEmcId() {
		return subEmcId;
	}
	public void setSubEmcId(String subEmcId) {
		this.subEmcId = subEmcId;
	}
	public String getSubEmcJob() {
		return subEmcJob;
	}
	public void setSubEmcJob(String subEmcJob) {
		this.subEmcJob = subEmcJob;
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
	public String getGrupNm() {
		return grupNm;
	}
	public void setGrupNm(String grupNm) {
		this.grupNm = grupNm;
	}
	private List<DistraumaProgrmAtdrnDetail02VO> atdrnDetailList;
	
	public List<DistraumaProgrmAtdrnDetail02VO> getAtdrnDetailList() {
		return atdrnDetailList;
	}
	public void setAtdrnDetailList(List<DistraumaProgrmAtdrnDetail02VO> atdrnDetailList) {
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
	public String getRegisterSeq() {
		return registerSeq;
	}
	public void setRegisterSeq(String registerSeq) {
		this.registerSeq = registerSeq;
	}
	
}
