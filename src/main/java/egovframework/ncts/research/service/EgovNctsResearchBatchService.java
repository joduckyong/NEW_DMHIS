package egovframework.ncts.research.service;

import java.util.HashMap;

import egovframework.ncts.research.vo.ResearchRespondVO;

public interface EgovNctsResearchBatchService {
	void researchBatchProcess() throws Exception;
	void researchBatchProcess33() throws Exception;
	void researchBatchPdfDownload(ResearchRespondVO param) throws Exception;
	void researchBatchPdfDownload33(ResearchRespondVO param) throws Exception;
	boolean ubiPdfDownload(HashMap<String, Object> rs) throws Exception;
}

