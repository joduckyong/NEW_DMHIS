package egovframework.ncts.recvry2.onlinesojin.vo;

import java.util.List;

import egovframework.com.vo.CommonVO;

public class Recvry2OnlineSojinRecordApplcntVO extends CommonVO{
	
	private String applcntSeq				;
	private String recordApplcntSeq			;
	private String recordSeq				;
	private String recordAtndncStat			;
	private String recordAtndncStatDetail	;
	private String recordMedicalEquipment	;
	private String recordVas				;
	private String recordCgis				;
	private String recordDmhisStat			;
	private String recordIndvdEval			;
	
	private List<Recvry2OnlineSojinRecordApplcntVO> recordApplcntList;
	
	
	public String getApplcntSeq() {
		return applcntSeq;
	}
	public void setApplcntSeq(String applcntSeq) {
		this.applcntSeq = applcntSeq;
	}
	public String getRecordApplcntSeq() {
		return recordApplcntSeq;
	}
	public void setRecordApplcntSeq(String recordApplcntSeq) {
		this.recordApplcntSeq = recordApplcntSeq;
	}
	public String getRecordSeq() {
		return recordSeq;
	}
	public void setRecordSeq(String recordSeq) {
		this.recordSeq = recordSeq;
	}
	public String getRecordAtndncStat() {
		return recordAtndncStat;
	}
	public void setRecordAtndncStat(String recordAtndncStat) {
		this.recordAtndncStat = recordAtndncStat;
	}
	public String getRecordAtndncStatDetail() {
		return recordAtndncStatDetail;
	}
	public void setRecordAtndncStatDetail(String recordAtndncStatDetail) {
		this.recordAtndncStatDetail = recordAtndncStatDetail;
	}
	public String getRecordMedicalEquipment() {
		return recordMedicalEquipment;
	}
	public void setRecordMedicalEquipment(String recordMedicalEquipment) {
		this.recordMedicalEquipment = recordMedicalEquipment;
	}
	public String getRecordVas() {
		return recordVas;
	}
	public void setRecordVas(String recordVas) {
		this.recordVas = recordVas;
	}
	public String getRecordCgis() {
		return recordCgis;
	}
	public void setRecordCgis(String recordCgis) {
		this.recordCgis = recordCgis;
	}
	public String getRecordDmhisStat() {
		return recordDmhisStat;
	}
	public void setRecordDmhisStat(String recordDmhisStat) {
		this.recordDmhisStat = recordDmhisStat;
	}
	public String getRecordIndvdEval() {
		return recordIndvdEval;
	}
	public void setRecordIndvdEval(String recordIndvdEval) {
		this.recordIndvdEval = recordIndvdEval;
	}
	public List<Recvry2OnlineSojinRecordApplcntVO> getRecordApplcntList() {
		return recordApplcntList;
	}
	public void setRecordApplcntList(List<Recvry2OnlineSojinRecordApplcntVO> recordApplcntList) {
		this.recordApplcntList = recordApplcntList;
	}
	
}
