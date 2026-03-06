package egovframework.ncts.research.vo;

import egovframework.com.vo.CommonVO;

public class ResearchRespondVO extends CommonVO{
	private String respondSeq             ;
	private String researchRegistSeq      ;
	private String researchRegistSet      ;
	private String coronaAt               ;
	private String privacyAgreeAt         ;
	private String snstvInfoAgreeAt       ;
	private String infoProvdAgreeAt       ;
	private String coronaStress1          ;
	private String coronaStress2          ;
	private String coronaStress3          ;
	private String coronaStress4          ;
	private String coronaStress5          ;
	private String coronaStress6          ;
	private String coronaStress7          ;
	private String coronaStress8          ;
	private String coronaStress9          ;
	private String coronaStress10         ;
	private String coronaStress11         ;
	private String coronaStress12         ;
	private String coronaStress13         ;
	private String coronaStress13Detail   ;
	private String psychSprt1             ;
	private String psychSprt2             ;
	private String psychSprt3             ;
	private String psychSprt4             ;
	private String psychSprt5             ;
	private String psychSprt6             ;
	private String psychSprt7             ;
	private String psychSprt8             ;
	private String psychSprt9S1             ;
	private String psychSprt9S2             ;
	private String psychSprt9S3             ;
	private String psychSprt9S4             ;
	private String psychSprt9S5             ;
	private String psychSprt9S6             ;
	private String psychSprt9S7             ;
	private String psychSprt9S8             ;
	private String psychSprt9S9             ;
	private String psychSprt9S9Detail       ;
	private String respondName            ;
	private String respondHp              ;
	private String respondEmail           ;
	private String respondYmd 		      ;
	private String respondGender 		  ;
	private String respondResidence 	  ;
	private String respondResidenceDetail 	  ;
	private String coronaInfo1            ;
	private String coronaInfo2            ;
	private String coronaInfo3            ;
	private String coronaInfo4            ;
	private String coronaInfo5            ;
	private String respondMailAt           ;
	private String respondMailEmail        ;
	private String respondMarriageAt;
	private String respondSalary;
	private String respondRgllbrAt;
	private String respondPracticeCareerY;
	private String respondPracticeCareerM;
	private String respondPsitn;
	private String respondPsitnArea;

	private String respondAt1                  ;
	private String respondAt2                  ;
	private String respondAt3                  ;
	private String respondAt4                  ;
	private String respondNowResidence         ;
	private String respondConfirmedDe           ;

	private String dssrsPrsnlAt                ;
	private String respondNo 	               ;
	private String respondYm 	               ;
	
	private String dsstrRsAt					;			
	private String dsstrRsY                     ;
	private String dsstrRsM                     ;
	private String dsstrRsType                  ;
	private String dsstrRsTypeDetail            ;
	private String dsstrRsTypeNm                ;
	private String dsstrRsTerm                  ;
	private String dsstrRsTask                  ;
	
	private String mbiGsFactor1  				;
	private String mbiGsFactor2                 ;
	private String mbiGsFactor3                 ;
	private String mbiGsFactor4                 ;
	private String mbiGsFactor5                 ;
	private String mbiGsFactor6                 ;
	private String mbiGsFactor7                 ;
	private String mbiGsFactor8                 ;
	private String mbiGsFactor9                 ;
	private String mbiGsFactor10                ;
	private String mbiGsFactor11                ;
	private String mbiGsFactor12                ;
	
	private String mbiGsIndvd1					;
	private String mbiGsIndvd2                  ;
	private String mbiGsIndvd3                  ;
	private String mbiGsIndvd4                  ;
	private String mbiGsIndvd5                  ;
	private String mbiGsIndvd6                  ;
	private String mbiGsIndvd7                  ;
	
	private String mbiGsOrgnzt1				;
	private String mbiGsOrgnzt2               ;
	private String mbiGsOrgnzt3               ;
	private String mbiGsOrgnzt4               ;
	private String mbiGsOrgnzt5               ;
	private String mbiGsOrgnzt6               ;
	private String mbiGsOrgnzt7               ;
	private String mbiGsOrgnzt8               ;
	
	private String ntrlDsstr1                  ;
	private String ntrlDsstr2                  ;
	private String ntrlDsstr3                  ;
	private String ntrlDsstr4                  ;
	private String ntrlDsstr5                  ;
	private String ntrlDsstr5Detail            ;
	private String sclDsstr1                   ;
	private String sclDsstr2                   ;
	private String sclDsstr3                   ;
	private String sclDsstr4                   ;
	private String sclDsstr5                   ;
	private String sclDsstr6                   ;
	private String sclDsstr7                   ;
	private String sclDsstr7Detail             ;
	private String respondAgrde                ;
	private String respondJob                  ;
	private String respondJobDetail            ;
	private String respondMntlHlthQualf        ;
	private String respondMntlHlthQualfEtc     ;
	private String respondMntlHlthQualfPstinst ;
	private String respondMntlHlthQualfArea    ;
	private String respondMntlHlthQualfAreaDetail    ;
	private String practiceCareer              ;
	private String disasterActiveCareer        ;
	private String disasterActiveCount         ;
	private String pbsvntAt                    ;
	private String privacyHpAgreeAt            ;
	
	private String respondCoronaFinalMdlrtInstt            ;
	private String respondCoronaFinalMdlrtInsttDetail            ;
	
	private String coronaRsAt   	;   
	private String coronaRsIslAt    ;
	private String coronaRsIslPd    ;
	private String coronaRsCnfrmAt  ;
	private String coronaRs1       ;
	private String coronaRs2       ;
	private String coronaRs3       ;
	private String coronaRs4       ;
	private String coronaRs5       ;
	private String coronaRs6       ;
	private String coronaRs7       ;
	private String coronaRs8       ;
	private String coronaRs9       ;
	
	private String registerSeq;
	private String pdfFileNm;
	private String respondCheckVal;
	
	private String searchType;
	private String evalGubun;
	private String sGubun;
	
	private String cstiSeq;
	private String cstiType;
	private String importSn;
	private String progrmSeq;
	
	private String requestId;
	private String sendStatus;
	private String requestDate;
	private String sendDate;
	private String progrmGubun;
	private String centerCd;
	
	private String snstiveProvdAgreeAt;
	
	public String getRespondSeq() {
		return respondSeq;
	}
	public void setRespondSeq(String respondSeq) {
		this.respondSeq = respondSeq;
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
	public String getCoronaAt() {
		return coronaAt;
	}
	public void setCoronaAt(String coronaAt) {
		this.coronaAt = coronaAt;
	}
	public String getPrivacyAgreeAt() {
		return privacyAgreeAt;
	}
	public void setPrivacyAgreeAt(String privacyAgreeAt) {
		this.privacyAgreeAt = privacyAgreeAt;
	}
	public String getSnstvInfoAgreeAt() {
		return snstvInfoAgreeAt;
	}
	public void setSnstvInfoAgreeAt(String snstvInfoAgreeAt) {
		this.snstvInfoAgreeAt = snstvInfoAgreeAt;
	}
	public String getInfoProvdAgreeAt() {
		return infoProvdAgreeAt;
	}
	public void setInfoProvdAgreeAt(String infoProvdAgreeAt) {
		this.infoProvdAgreeAt = infoProvdAgreeAt;
	}
	public String getCoronaStress1() {
		return coronaStress1;
	}
	public void setCoronaStress1(String coronaStress1) {
		this.coronaStress1 = coronaStress1;
	}
	public String getCoronaStress2() {
		return coronaStress2;
	}
	public void setCoronaStress2(String coronaStress2) {
		this.coronaStress2 = coronaStress2;
	}
	public String getCoronaStress3() {
		return coronaStress3;
	}
	public void setCoronaStress3(String coronaStress3) {
		this.coronaStress3 = coronaStress3;
	}
	public String getCoronaStress4() {
		return coronaStress4;
	}
	public void setCoronaStress4(String coronaStress4) {
		this.coronaStress4 = coronaStress4;
	}
	public String getCoronaStress5() {
		return coronaStress5;
	}
	public void setCoronaStress5(String coronaStress5) {
		this.coronaStress5 = coronaStress5;
	}
	public String getCoronaStress6() {
		return coronaStress6;
	}
	public void setCoronaStress6(String coronaStress6) {
		this.coronaStress6 = coronaStress6;
	}
	public String getCoronaStress7() {
		return coronaStress7;
	}
	public void setCoronaStress7(String coronaStress7) {
		this.coronaStress7 = coronaStress7;
	}
	public String getCoronaStress8() {
		return coronaStress8;
	}
	public void setCoronaStress8(String coronaStress8) {
		this.coronaStress8 = coronaStress8;
	}
	public String getCoronaStress9() {
		return coronaStress9;
	}
	public void setCoronaStress9(String coronaStress9) {
		this.coronaStress9 = coronaStress9;
	}
	public String getCoronaStress10() {
		return coronaStress10;
	}
	public void setCoronaStress10(String coronaStress10) {
		this.coronaStress10 = coronaStress10;
	}
	public String getCoronaStress11() {
		return coronaStress11;
	}
	public void setCoronaStress11(String coronaStress11) {
		this.coronaStress11 = coronaStress11;
	}
	public String getCoronaStress12() {
		return coronaStress12;
	}
	public void setCoronaStress12(String coronaStress12) {
		this.coronaStress12 = coronaStress12;
	}
	public String getCoronaStress13() {
		return coronaStress13;
	}
	public void setCoronaStress13(String coronaStress13) {
		this.coronaStress13 = coronaStress13;
	}
	public String getCoronaStress13Detail() {
		return coronaStress13Detail;
	}
	public void setCoronaStress13Detail(String coronaStress13Detail) {
		this.coronaStress13Detail = coronaStress13Detail;
	}
	public String getPsychSprt1() {
		return psychSprt1;
	}
	public void setPsychSprt1(String psychSprt1) {
		this.psychSprt1 = psychSprt1;
	}
	public String getPsychSprt2() {
		return psychSprt2;
	}
	public void setPsychSprt2(String psychSprt2) {
		this.psychSprt2 = psychSprt2;
	}
	public String getPsychSprt3() {
		return psychSprt3;
	}
	public void setPsychSprt3(String psychSprt3) {
		this.psychSprt3 = psychSprt3;
	}
	public String getPsychSprt4() {
		return psychSprt4;
	}
	public void setPsychSprt4(String psychSprt4) {
		this.psychSprt4 = psychSprt4;
	}
	public String getPsychSprt5() {
		return psychSprt5;
	}
	public void setPsychSprt5(String psychSprt5) {
		this.psychSprt5 = psychSprt5;
	}
	public String getPsychSprt6() {
		return psychSprt6;
	}
	public void setPsychSprt6(String psychSprt6) {
		this.psychSprt6 = psychSprt6;
	}
	public String getPsychSprt7() {
		return psychSprt7;
	}
	public void setPsychSprt7(String psychSprt7) {
		this.psychSprt7 = psychSprt7;
	}
	public String getPsychSprt8() {
		return psychSprt8;
	}
	public void setPsychSprt8(String psychSprt8) {
		this.psychSprt8 = psychSprt8;
	}
	public String getPsychSprt9S1() {
		return psychSprt9S1;
	}
	public void setPsychSprt9S1(String psychSprt9S1) {
		this.psychSprt9S1 = psychSprt9S1;
	}
	public String getPsychSprt9S2() {
		return psychSprt9S2;
	}
	public void setPsychSprt9S2(String psychSprt9S2) {
		this.psychSprt9S2 = psychSprt9S2;
	}
	public String getPsychSprt9S3() {
		return psychSprt9S3;
	}
	public void setPsychSprt9S3(String psychSprt9S3) {
		this.psychSprt9S3 = psychSprt9S3;
	}
	public String getPsychSprt9S4() {
		return psychSprt9S4;
	}
	public void setPsychSprt9S4(String psychSprt9S4) {
		this.psychSprt9S4 = psychSprt9S4;
	}
	public String getPsychSprt9S5() {
		return psychSprt9S5;
	}
	public void setPsychSprt9S5(String psychSprt9S5) {
		this.psychSprt9S5 = psychSprt9S5;
	}
	public String getPsychSprt9S6() {
		return psychSprt9S6;
	}
	public void setPsychSprt9S6(String psychSprt9S6) {
		this.psychSprt9S6 = psychSprt9S6;
	}
	public String getPsychSprt9S7() {
		return psychSprt9S7;
	}
	public void setPsychSprt9S7(String psychSprt9S7) {
		this.psychSprt9S7 = psychSprt9S7;
	}
	public String getPsychSprt9S8() {
		return psychSprt9S8;
	}
	public void setPsychSprt9S8(String psychSprt9S8) {
		this.psychSprt9S8 = psychSprt9S8;
	}
	public String getPsychSprt9S9() {
		return psychSprt9S9;
	}
	public void setPsychSprt9S9(String psychSprt9S9) {
		this.psychSprt9S9 = psychSprt9S9;
	}
	public String getPsychSprt9S9Detail() {
		return psychSprt9S9Detail;
	}
	public void setPsychSprt9S9Detail(String psychSprt9S9Detail) {
		this.psychSprt9S9Detail = psychSprt9S9Detail;
	}
	public String getRespondName() {
		return respondName;
	}
	public void setRespondName(String respondName) {
		this.respondName = respondName;
	}
	public String getRespondHp() {
		return respondHp;
	}
	public void setRespondHp(String respondHp) {
		this.respondHp = respondHp;
	}
	public String getRespondEmail() {
		return respondEmail;
	}
	public void setRespondEmail(String respondEmail) {
		this.respondEmail = respondEmail;
	}
	public String getRespondYmd() {
		return respondYmd;
	}
	public void setRespondYmd(String respondYmd) {
		this.respondYmd = respondYmd;
	}
	public String getRespondGender() {
		return respondGender;
	}
	public void setRespondGender(String respondGender) {
		this.respondGender = respondGender;
	}
	public String getRespondResidence() {
		return respondResidence;
	}
	public void setRespondResidence(String respondResidence) {
		this.respondResidence = respondResidence;
	}
	public String getRespondResidenceDetail() {
		return respondResidenceDetail;
	}
	public void setRespondResidenceDetail(String respondResidenceDetail) {
		this.respondResidenceDetail = respondResidenceDetail;
	}
	public String getCoronaInfo1() {
		return coronaInfo1;
	}
	public void setCoronaInfo1(String coronaInfo1) {
		this.coronaInfo1 = coronaInfo1;
	}
	public String getCoronaInfo2() {
		return coronaInfo2;
	}
	public void setCoronaInfo2(String coronaInfo2) {
		this.coronaInfo2 = coronaInfo2;
	}
	public String getCoronaInfo3() {
		return coronaInfo3;
	}
	public void setCoronaInfo3(String coronaInfo3) {
		this.coronaInfo3 = coronaInfo3;
	}
	public String getCoronaInfo4() {
		return coronaInfo4;
	}
	public void setCoronaInfo4(String coronaInfo4) {
		this.coronaInfo4 = coronaInfo4;
	}
	public String getCoronaInfo5() {
		return coronaInfo5;
	}
	public void setCoronaInfo5(String coronaInfo5) {
		this.coronaInfo5 = coronaInfo5;
	}
	public String getRespondMailAt() {
		return respondMailAt;
	}
	public void setRespondMailAt(String respondMailAt) {
		this.respondMailAt = respondMailAt;
	}
	public String getRespondMailEmail() {
		return respondMailEmail;
	}
	public void setRespondMailEmail(String respondMailEmail) {
		this.respondMailEmail = respondMailEmail;
	}
	public String getRespondMarriageAt() {
		return respondMarriageAt;
	}
	public void setRespondMarriageAt(String respondMarriageAt) {
		this.respondMarriageAt = respondMarriageAt;
	}
	public String getRespondSalary() {
		return respondSalary;
	}
	public void setRespondSalary(String respondSalary) {
		this.respondSalary = respondSalary;
	}
	public String getRespondRgllbrAt() {
		return respondRgllbrAt;
	}
	public void setRespondRgllbrAt(String respondRgllbrAt) {
		this.respondRgllbrAt = respondRgllbrAt;
	}
	public String getRespondPracticeCareerY() {
		return respondPracticeCareerY;
	}
	public void setRespondPracticeCareerY(String respondPracticeCareerY) {
		this.respondPracticeCareerY = respondPracticeCareerY;
	}
	public String getRespondPracticeCareerM() {
		return respondPracticeCareerM;
	}
	public void setRespondPracticeCareerM(String respondPracticeCareerM) {
		this.respondPracticeCareerM = respondPracticeCareerM;
	}
	public String getRespondPsitn() {
		return respondPsitn;
	}
	public void setRespondPsitn(String respondPsitn) {
		this.respondPsitn = respondPsitn;
	}
	public String getRespondPsitnArea() {
		return respondPsitnArea;
	}
	public void setRespondPsitnArea(String respondPsitnArea) {
		this.respondPsitnArea = respondPsitnArea;
	}
	public String getRespondAt1() {
		return respondAt1;
	}
	public void setRespondAt1(String respondAt1) {
		this.respondAt1 = respondAt1;
	}
	public String getRespondAt2() {
		return respondAt2;
	}
	public void setRespondAt2(String respondAt2) {
		this.respondAt2 = respondAt2;
	}
	public String getRespondAt3() {
		return respondAt3;
	}
	public void setRespondAt3(String respondAt3) {
		this.respondAt3 = respondAt3;
	}
	public String getRespondAt4() {
		return respondAt4;
	}
	public void setRespondAt4(String respondAt4) {
		this.respondAt4 = respondAt4;
	}
	public String getRespondNowResidence() {
		return respondNowResidence;
	}
	public void setRespondNowResidence(String respondNowResidence) {
		this.respondNowResidence = respondNowResidence;
	}
	public String getRespondConfirmedDe() {
		return respondConfirmedDe;
	}
	public void setRespondConfirmedDe(String respondConfirmedDe) {
		this.respondConfirmedDe = respondConfirmedDe;
	}
	public String getDssrsPrsnlAt() {
		return dssrsPrsnlAt;
	}
	public void setDssrsPrsnlAt(String dssrsPrsnlAt) {
		this.dssrsPrsnlAt = dssrsPrsnlAt;
	}
	public String getRespondNo() {
		return respondNo;
	}
	public void setRespondNo(String respondNo) {
		this.respondNo = respondNo;
	}
	public String getRespondYm() {
		return respondYm;
	}
	public void setRespondYm(String respondYm) {
		this.respondYm = respondYm;
	}
	public String getDsstrRsAt() {
		return dsstrRsAt;
	}
	public void setDsstrRsAt(String dsstrRsAt) {
		this.dsstrRsAt = dsstrRsAt;
	}
	public String getDsstrRsY() {
		return dsstrRsY;
	}
	public void setDsstrRsY(String dsstrRsY) {
		this.dsstrRsY = dsstrRsY;
	}
	public String getDsstrRsM() {
		return dsstrRsM;
	}
	public void setDsstrRsM(String dsstrRsM) {
		this.dsstrRsM = dsstrRsM;
	}
	public String getDsstrRsType() {
		return dsstrRsType;
	}
	public void setDsstrRsType(String dsstrRsType) {
		this.dsstrRsType = dsstrRsType;
	}
	public String getDsstrRsTypeDetail() {
		return dsstrRsTypeDetail;
	}
	public void setDsstrRsTypeDetail(String dsstrRsTypeDetail) {
		this.dsstrRsTypeDetail = dsstrRsTypeDetail;
	}
	public String getDsstrRsTypeNm() {
		return dsstrRsTypeNm;
	}
	public void setDsstrRsTypeNm(String dsstrRsTypeNm) {
		this.dsstrRsTypeNm = dsstrRsTypeNm;
	}
	public String getDsstrRsTerm() {
		return dsstrRsTerm;
	}
	public void setDsstrRsTerm(String dsstrRsTerm) {
		this.dsstrRsTerm = dsstrRsTerm;
	}
	public String getDsstrRsTask() {
		return dsstrRsTask;
	}
	public void setDsstrRsTask(String dsstrRsTask) {
		this.dsstrRsTask = dsstrRsTask;
	}
	public String getMbiGsFactor1() {
		return mbiGsFactor1;
	}
	public void setMbiGsFactor1(String mbiGsFactor1) {
		this.mbiGsFactor1 = mbiGsFactor1;
	}
	public String getMbiGsFactor2() {
		return mbiGsFactor2;
	}
	public void setMbiGsFactor2(String mbiGsFactor2) {
		this.mbiGsFactor2 = mbiGsFactor2;
	}
	public String getMbiGsFactor3() {
		return mbiGsFactor3;
	}
	public void setMbiGsFactor3(String mbiGsFactor3) {
		this.mbiGsFactor3 = mbiGsFactor3;
	}
	public String getMbiGsFactor4() {
		return mbiGsFactor4;
	}
	public void setMbiGsFactor4(String mbiGsFactor4) {
		this.mbiGsFactor4 = mbiGsFactor4;
	}
	public String getMbiGsFactor5() {
		return mbiGsFactor5;
	}
	public void setMbiGsFactor5(String mbiGsFactor5) {
		this.mbiGsFactor5 = mbiGsFactor5;
	}
	public String getMbiGsFactor6() {
		return mbiGsFactor6;
	}
	public void setMbiGsFactor6(String mbiGsFactor6) {
		this.mbiGsFactor6 = mbiGsFactor6;
	}
	public String getMbiGsFactor7() {
		return mbiGsFactor7;
	}
	public void setMbiGsFactor7(String mbiGsFactor7) {
		this.mbiGsFactor7 = mbiGsFactor7;
	}
	public String getMbiGsFactor8() {
		return mbiGsFactor8;
	}
	public void setMbiGsFactor8(String mbiGsFactor8) {
		this.mbiGsFactor8 = mbiGsFactor8;
	}
	public String getMbiGsFactor9() {
		return mbiGsFactor9;
	}
	public void setMbiGsFactor9(String mbiGsFactor9) {
		this.mbiGsFactor9 = mbiGsFactor9;
	}
	public String getMbiGsFactor10() {
		return mbiGsFactor10;
	}
	public void setMbiGsFactor10(String mbiGsFactor10) {
		this.mbiGsFactor10 = mbiGsFactor10;
	}
	public String getMbiGsFactor11() {
		return mbiGsFactor11;
	}
	public void setMbiGsFactor11(String mbiGsFactor11) {
		this.mbiGsFactor11 = mbiGsFactor11;
	}
	public String getMbiGsFactor12() {
		return mbiGsFactor12;
	}
	public void setMbiGsFactor12(String mbiGsFactor12) {
		this.mbiGsFactor12 = mbiGsFactor12;
	}
	public String getMbiGsIndvd1() {
		return mbiGsIndvd1;
	}
	public void setMbiGsIndvd1(String mbiGsIndvd1) {
		this.mbiGsIndvd1 = mbiGsIndvd1;
	}
	public String getMbiGsIndvd2() {
		return mbiGsIndvd2;
	}
	public void setMbiGsIndvd2(String mbiGsIndvd2) {
		this.mbiGsIndvd2 = mbiGsIndvd2;
	}
	public String getMbiGsIndvd3() {
		return mbiGsIndvd3;
	}
	public void setMbiGsIndvd3(String mbiGsIndvd3) {
		this.mbiGsIndvd3 = mbiGsIndvd3;
	}
	public String getMbiGsIndvd4() {
		return mbiGsIndvd4;
	}
	public void setMbiGsIndvd4(String mbiGsIndvd4) {
		this.mbiGsIndvd4 = mbiGsIndvd4;
	}
	public String getMbiGsIndvd5() {
		return mbiGsIndvd5;
	}
	public void setMbiGsIndvd5(String mbiGsIndvd5) {
		this.mbiGsIndvd5 = mbiGsIndvd5;
	}
	public String getMbiGsIndvd6() {
		return mbiGsIndvd6;
	}
	public void setMbiGsIndvd6(String mbiGsIndvd6) {
		this.mbiGsIndvd6 = mbiGsIndvd6;
	}
	public String getMbiGsIndvd7() {
		return mbiGsIndvd7;
	}
	public void setMbiGsIndvd7(String mbiGsIndvd7) {
		this.mbiGsIndvd7 = mbiGsIndvd7;
	}
	public String getMbiGsOrgnzt1() {
		return mbiGsOrgnzt1;
	}
	public void setMbiGsOrgnzt1(String mbiGsOrgnzt1) {
		this.mbiGsOrgnzt1 = mbiGsOrgnzt1;
	}
	public String getMbiGsOrgnzt2() {
		return mbiGsOrgnzt2;
	}
	public void setMbiGsOrgnzt2(String mbiGsOrgnzt2) {
		this.mbiGsOrgnzt2 = mbiGsOrgnzt2;
	}
	public String getMbiGsOrgnzt3() {
		return mbiGsOrgnzt3;
	}
	public void setMbiGsOrgnzt3(String mbiGsOrgnzt3) {
		this.mbiGsOrgnzt3 = mbiGsOrgnzt3;
	}
	public String getMbiGsOrgnzt4() {
		return mbiGsOrgnzt4;
	}
	public void setMbiGsOrgnzt4(String mbiGsOrgnzt4) {
		this.mbiGsOrgnzt4 = mbiGsOrgnzt4;
	}
	public String getMbiGsOrgnzt5() {
		return mbiGsOrgnzt5;
	}
	public void setMbiGsOrgnzt5(String mbiGsOrgnzt5) {
		this.mbiGsOrgnzt5 = mbiGsOrgnzt5;
	}
	public String getMbiGsOrgnzt6() {
		return mbiGsOrgnzt6;
	}
	public void setMbiGsOrgnzt6(String mbiGsOrgnzt6) {
		this.mbiGsOrgnzt6 = mbiGsOrgnzt6;
	}
	public String getMbiGsOrgnzt7() {
		return mbiGsOrgnzt7;
	}
	public void setMbiGsOrgnzt7(String mbiGsOrgnzt7) {
		this.mbiGsOrgnzt7 = mbiGsOrgnzt7;
	}
	public String getMbiGsOrgnzt8() {
		return mbiGsOrgnzt8;
	}
	public void setMbiGsOrgnzt8(String mbiGsOrgnzt8) {
		this.mbiGsOrgnzt8 = mbiGsOrgnzt8;
	}
	public String getNtrlDsstr1() {
		return ntrlDsstr1;
	}
	public void setNtrlDsstr1(String ntrlDsstr1) {
		this.ntrlDsstr1 = ntrlDsstr1;
	}
	public String getNtrlDsstr2() {
		return ntrlDsstr2;
	}
	public void setNtrlDsstr2(String ntrlDsstr2) {
		this.ntrlDsstr2 = ntrlDsstr2;
	}
	public String getNtrlDsstr3() {
		return ntrlDsstr3;
	}
	public void setNtrlDsstr3(String ntrlDsstr3) {
		this.ntrlDsstr3 = ntrlDsstr3;
	}
	public String getNtrlDsstr4() {
		return ntrlDsstr4;
	}
	public void setNtrlDsstr4(String ntrlDsstr4) {
		this.ntrlDsstr4 = ntrlDsstr4;
	}
	public String getNtrlDsstr5() {
		return ntrlDsstr5;
	}
	public void setNtrlDsstr5(String ntrlDsstr5) {
		this.ntrlDsstr5 = ntrlDsstr5;
	}
	public String getNtrlDsstr5Detail() {
		return ntrlDsstr5Detail;
	}
	public void setNtrlDsstr5Detail(String ntrlDsstr5Detail) {
		this.ntrlDsstr5Detail = ntrlDsstr5Detail;
	}
	public String getSclDsstr1() {
		return sclDsstr1;
	}
	public void setSclDsstr1(String sclDsstr1) {
		this.sclDsstr1 = sclDsstr1;
	}
	public String getSclDsstr2() {
		return sclDsstr2;
	}
	public void setSclDsstr2(String sclDsstr2) {
		this.sclDsstr2 = sclDsstr2;
	}
	public String getSclDsstr3() {
		return sclDsstr3;
	}
	public void setSclDsstr3(String sclDsstr3) {
		this.sclDsstr3 = sclDsstr3;
	}
	public String getSclDsstr4() {
		return sclDsstr4;
	}
	public void setSclDsstr4(String sclDsstr4) {
		this.sclDsstr4 = sclDsstr4;
	}
	public String getSclDsstr5() {
		return sclDsstr5;
	}
	public void setSclDsstr5(String sclDsstr5) {
		this.sclDsstr5 = sclDsstr5;
	}
	public String getSclDsstr6() {
		return sclDsstr6;
	}
	public void setSclDsstr6(String sclDsstr6) {
		this.sclDsstr6 = sclDsstr6;
	}
	public String getSclDsstr7() {
		return sclDsstr7;
	}
	public void setSclDsstr7(String sclDsstr7) {
		this.sclDsstr7 = sclDsstr7;
	}
	public String getSclDsstr7Detail() {
		return sclDsstr7Detail;
	}
	public void setSclDsstr7Detail(String sclDsstr7Detail) {
		this.sclDsstr7Detail = sclDsstr7Detail;
	}
	public String getRespondAgrde() {
		return respondAgrde;
	}
	public void setRespondAgrde(String respondAgrde) {
		this.respondAgrde = respondAgrde;
	}
	public String getRespondJob() {
		return respondJob;
	}
	public void setRespondJob(String respondJob) {
		this.respondJob = respondJob;
	}
	public String getRespondJobDetail() {
		return respondJobDetail;
	}
	public void setRespondJobDetail(String respondJobDetail) {
		this.respondJobDetail = respondJobDetail;
	}
	public String getRespondMntlHlthQualf() {
		return respondMntlHlthQualf;
	}
	public void setRespondMntlHlthQualf(String respondMntlHlthQualf) {
		this.respondMntlHlthQualf = respondMntlHlthQualf;
	}
	public String getRespondMntlHlthQualfEtc() {
		return respondMntlHlthQualfEtc;
	}
	public void setRespondMntlHlthQualfEtc(String respondMntlHlthQualfEtc) {
		this.respondMntlHlthQualfEtc = respondMntlHlthQualfEtc;
	}
	public String getRespondMntlHlthQualfPstinst() {
		return respondMntlHlthQualfPstinst;
	}
	public void setRespondMntlHlthQualfPstinst(String respondMntlHlthQualfPstinst) {
		this.respondMntlHlthQualfPstinst = respondMntlHlthQualfPstinst;
	}
	public String getRespondMntlHlthQualfArea() {
		return respondMntlHlthQualfArea;
	}
	public void setRespondMntlHlthQualfArea(String respondMntlHlthQualfArea) {
		this.respondMntlHlthQualfArea = respondMntlHlthQualfArea;
	}
	public String getRespondMntlHlthQualfAreaDetail() {
		return respondMntlHlthQualfAreaDetail;
	}
	public void setRespondMntlHlthQualfAreaDetail(String respondMntlHlthQualfAreaDetail) {
		this.respondMntlHlthQualfAreaDetail = respondMntlHlthQualfAreaDetail;
	}
	public String getPracticeCareer() {
		return practiceCareer;
	}
	public void setPracticeCareer(String practiceCareer) {
		this.practiceCareer = practiceCareer;
	}
	public String getDisasterActiveCareer() {
		return disasterActiveCareer;
	}
	public void setDisasterActiveCareer(String disasterActiveCareer) {
		this.disasterActiveCareer = disasterActiveCareer;
	}
	public String getDisasterActiveCount() {
		return disasterActiveCount;
	}
	public void setDisasterActiveCount(String disasterActiveCount) {
		this.disasterActiveCount = disasterActiveCount;
	}
	public String getPbsvntAt() {
		return pbsvntAt;
	}
	public void setPbsvntAt(String pbsvntAt) {
		this.pbsvntAt = pbsvntAt;
	}
	public String getPrivacyHpAgreeAt() {
		return privacyHpAgreeAt;
	}
	public void setPrivacyHpAgreeAt(String privacyHpAgreeAt) {
		this.privacyHpAgreeAt = privacyHpAgreeAt;
	}
	public String getRespondCoronaFinalMdlrtInstt() {
		return respondCoronaFinalMdlrtInstt;
	}
	public void setRespondCoronaFinalMdlrtInstt(String respondCoronaFinalMdlrtInstt) {
		this.respondCoronaFinalMdlrtInstt = respondCoronaFinalMdlrtInstt;
	}
	public String getRespondCoronaFinalMdlrtInsttDetail() {
		return respondCoronaFinalMdlrtInsttDetail;
	}
	public void setRespondCoronaFinalMdlrtInsttDetail(String respondCoronaFinalMdlrtInsttDetail) {
		this.respondCoronaFinalMdlrtInsttDetail = respondCoronaFinalMdlrtInsttDetail;
	}
	public String getCoronaRsAt() {
		return coronaRsAt;
	}
	public void setCoronaRsAt(String coronaRsAt) {
		this.coronaRsAt = coronaRsAt;
	}
	public String getCoronaRsIslAt() {
		return coronaRsIslAt;
	}
	public void setCoronaRsIslAt(String coronaRsIslAt) {
		this.coronaRsIslAt = coronaRsIslAt;
	}
	public String getCoronaRsIslPd() {
		return coronaRsIslPd;
	}
	public void setCoronaRsIslPd(String coronaRsIslPd) {
		this.coronaRsIslPd = coronaRsIslPd;
	}
	public String getCoronaRsCnfrmAt() {
		return coronaRsCnfrmAt;
	}
	public void setCoronaRsCnfrmAt(String coronaRsCnfrmAt) {
		this.coronaRsCnfrmAt = coronaRsCnfrmAt;
	}
	public String getCoronaRs1() {
		return coronaRs1;
	}
	public void setCoronaRs1(String coronaRs1) {
		this.coronaRs1 = coronaRs1;
	}
	public String getCoronaRs2() {
		return coronaRs2;
	}
	public void setCoronaRs2(String coronaRs2) {
		this.coronaRs2 = coronaRs2;
	}
	public String getCoronaRs3() {
		return coronaRs3;
	}
	public void setCoronaRs3(String coronaRs3) {
		this.coronaRs3 = coronaRs3;
	}
	public String getCoronaRs4() {
		return coronaRs4;
	}
	public void setCoronaRs4(String coronaRs4) {
		this.coronaRs4 = coronaRs4;
	}
	public String getCoronaRs5() {
		return coronaRs5;
	}
	public void setCoronaRs5(String coronaRs5) {
		this.coronaRs5 = coronaRs5;
	}
	public String getCoronaRs6() {
		return coronaRs6;
	}
	public void setCoronaRs6(String coronaRs6) {
		this.coronaRs6 = coronaRs6;
	}
	public String getCoronaRs7() {
		return coronaRs7;
	}
	public void setCoronaRs7(String coronaRs7) {
		this.coronaRs7 = coronaRs7;
	}
	public String getCoronaRs8() {
		return coronaRs8;
	}
	public void setCoronaRs8(String coronaRs8) {
		this.coronaRs8 = coronaRs8;
	}
	public String getCoronaRs9() {
		return coronaRs9;
	}
	public void setCoronaRs9(String coronaRs9) {
		this.coronaRs9 = coronaRs9;
	}
	public String getRegisterSeq() {
		return registerSeq;
	}
	public void setRegisterSeq(String registerSeq) {
		this.registerSeq = registerSeq;
	}
	public String getPdfFileNm() {
		return pdfFileNm;
	}
	public void setPdfFileNm(String pdfFileNm) {
		this.pdfFileNm = pdfFileNm;
	}
	public String getRespondCheckVal() {
		return respondCheckVal;
	}
	public void setRespondCheckVal(String respondCheckVal) {
		this.respondCheckVal = respondCheckVal;
	}
	public String getSearchType() {
		return searchType;
	}
	public void setSearchType(String searchType) {
		this.searchType = searchType;
	}
	public String getEvalGubun() {
		return evalGubun;
	}
	public void setEvalGubun(String evalGubun) {
		this.evalGubun = evalGubun;
	}
	public String getsGubun() {
		return sGubun;
	}
	public void setsGubun(String sGubun) {
		this.sGubun = sGubun;
	}
	public String getCstiSeq() {
		return cstiSeq;
	}
	public void setCstiSeq(String cstiSeq) {
		this.cstiSeq = cstiSeq;
	}
	public String getCstiType() {
		return cstiType;
	}
	public void setCstiType(String cstiType) {
		this.cstiType = cstiType;
	}
	public String getImportSn() {
		return importSn;
	}
	public void setImportSn(String importSn) {
		this.importSn = importSn;
	}
	public String getProgrmSeq() {
		return progrmSeq;
	}
	public void setProgrmSeq(String progrmSeq) {
		this.progrmSeq = progrmSeq;
	}
	public String getRequestId() {
		return requestId;
	}
	public void setRequestId(String requestId) {
		this.requestId = requestId;
	}
	public String getSendStatus() {
		return sendStatus;
	}
	public void setSendStatus(String sendStatus) {
		this.sendStatus = sendStatus;
	}
	public String getRequestDate() {
		return requestDate;
	}
	public void setRequestDate(String requestDate) {
		this.requestDate = requestDate;
	}
	public String getSendDate() {
		return sendDate;
	}
	public void setSendDate(String sendDate) {
		this.sendDate = sendDate;
	}
	public String getProgrmGubun() {
		return progrmGubun;
	}
	public void setProgrmGubun(String progrmGubun) {
		this.progrmGubun = progrmGubun;
	}
	public String getCenterCd() {
		return centerCd;
	}
	public void setCenterCd(String centerCd) {
		this.centerCd = centerCd;
	}
	public String getSnstiveProvdAgreeAt() {
		return snstiveProvdAgreeAt;
	}
	public void setSnstiveProvdAgreeAt(String snstiveProvdAgreeAt) {
		this.snstiveProvdAgreeAt = snstiveProvdAgreeAt;
	}
	
}
