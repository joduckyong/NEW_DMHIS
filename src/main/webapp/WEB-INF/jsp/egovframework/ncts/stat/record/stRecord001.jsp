<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	
	/* caches.keys().then(function(keyList) {
		  return Promise.all(keyList.map(function(key) {
		    return caches.delete(key);
		  }));
		}); */
	
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/stat/record/stRecord001.do",
			pop01: "/ncts/distrauma/dist/common/distListPopup01.do",
			pop02: "/ncts/distrauma/risk2/common/recordRegisterListPopup.do"
	}
	
	$.searchAction = function(){
		if($.isNullStr($("#searchKeyword2").val())){
			alert("경험자를 검색하시기 바랍니다.");
			return false;
		}
		
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
			target='';
            submit();
        }
	}
		
	$.fn.distSearchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.popAction.width = 1200;
			$.popAction.height = 720;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			$.popAction.init();
			
		})
	}
	
	$.popDistSeqChange = function(obj){
		$("#distSeq").val(obj.distSeq);
		$("#searchCondition1").val(obj.distSeq);
		$("#searchKeyword1").val(obj.distNm);
		$("#distType").val(obj.distType);
		$("#infectious").val(obj.infectious);
		$("#searchKeyword2").val('');
		$("#registerSeq").val('');
		$("#registerNo").val('');
		
	}
	
	$.fn.registerSearchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			if($("#searchKeyword1").val()=="" ){
				alert("재난명을 먼저 검색해주세요.")
				return;
			}
			$.popAction.width = 1200;
			$.popAction.height = 720;
			$.popAction.target = "popup02";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.sForm;
			$.popAction.init();
			
		})
	}
	
	$.popRegisterSeqChange = function(obj){
		$("#registerSeq").val(obj.registerSeq);
		$("#registerNo").val(obj.registerNo);
		$("#searchKeyword2").val(obj.registerNm);
		$.searchAction();
	}
	
	//리포트 출력(초기, 심리)
	$.fn.ubiFormBtnOnClickEvt01 = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			var jrf = "";
			
			var registerSeq = $("#registerSeq").val();
			var distType = $this.data("distType");
			var distTypeFrm = $this.data("distFrm");
			var recordDetailType = $this.data("recordDetailType");
			
			if(recordDetailType == "N"){		//초기 기록지
				if(distType == "4" && distTypeFrm != "1") jrf = "DMHIS_DISTRAUMA_R002_2.jrf"; //감염병(감염병)
				else if(distType == "5" && distTypeFrm == "2") jrf = "DMHIS_DISTRAUMA_R002_3.jrf"; //방사능
				else if(distType == "6" && distTypeFrm == "2") jrf = "DMHIS_DISTRAUMA_R002_3.jrf"; //유해화학
				else jrf = "DMHIS_DISTRAUMA_R002_1.jrf"; //표준
			}else if(recordDetailType == "P"){	//경과기록지
				if(distType == "4" && distTypeFrm == "2") jrf = "DMHIS_DISTRAUMA_R003_2.jrf"; //감염병(감염병)
				else if(distType == "5" && distTypeFrm == "2") jrf = "DMHIS_DISTRAUMA_R003_3.jrf";
				else if(distType == "6" && distTypeFrm == "2") jrf = "DMHIS_DISTRAUMA_R003_3.jrf";
				else jrf = "DMHIS_DISTRAUMA_R003_1.jrf";
			}else if(recordDetailType == "M"){	//모니터링기록지
				if(distType == "4" && distTypeFrm == "2") jrf = "DMHIS_DISTRAUMA_R004_2.jrf"; //감염병(감염병)
				else if(distType == "5" && distTypeFrm == "2") jrf = "DMHIS_DISTRAUMA_R004_3.jrf";
				else if(distType == "6" && distTypeFrm == "2") jrf = "DMHIS_DISTRAUMA_R004_3.jrf";
				else jrf = "DMHIS_DISTRAUMA_R004_1.jrf";
			}
			
			document.ubiForm.registerSeq.value = registerSeq;
			document.ubiForm.cstiSeq.value = $this.data("cstiSeq");
			document.ubiForm.distSeq.value = $this.data("distSeq");
			document.ubiForm.distType.value = $this.data("distType");
			document.ubiForm.familySeq.value = $this.data("familySeq");
			document.ubiForm.distTypeFrm.value = distTypeFrm;
			document.ubiForm.jrf.value = jrf;
			
			popUbiReport();
		})
	}
	
	//리포트 출력(회복)
	$.fn.ubiFormBtnOnClickEvt02 = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			var recordDetailType = $this.data("recordDetailType");
			var progrmType = $this.data("progrmType");
			var obj = $.hiddenObj($this.closest("tr").find(".index"));
			
			if(recordDetailType == "01"){	//프로그램진행
				document.ubiForm.jrf.value = "DISTRAUMA_PROGRS02_"+ progrmType +".jrf";
			}else{	//모니터링진행
				if(progrmType == 1){
					document.ubiForm.jrf.value = "DISTRAUMA_PROGRS02_1.jrf";
				}else if(progrmType == 2){
					document.ubiForm.jrf.value = "DISTRAUMA_PROGRS02_2.jrf";
				}
			}
			document.ubiForm.progrsSeq.value = $this.data("progrsSeq");
			popUbiReport();
		})
	}
	
	//전체리포트 다운로드
	$.fn.ubiFormBtnOnClickEvtAll = function(){
		var _this = $(this);
		_this.on("click", function(){
			var jrfs = "";
			var registerSeqs = ""; 
			var cstiSeqs = "";
			var distSeqs = "";
			var distTypes = "";
			var familySeqs = "";
			var distTypeFrms = "";
			var progrsSeqs = "";
			
			if($("input.index:checked").size() <= 0) {
				alert("항목을 선택하시기 바랍니다.");
				return false;
			}else{
				
				$($("input.index:checked").get().reverse()).each(function() {
					var $ubiReport01 = $(this).parent().parent().parent().find(".ubiReport01");
					var $ubiReport02 = $(this).parent().parent().parent().find(".ubiReport02");
					
					var registerSeq = $("#registerSeq").val();
					var cstiSeq = $ubiReport01.data("cstiSeq");
					var distSeq = $ubiReport01.data("distSeq");
					var distType = $ubiReport01.data("distType");
					var familySeq = $ubiReport01.data("familySeq");
					var distTypeFrm = $ubiReport01.data("distFrm");
					var recordDetailType01 = $ubiReport01.data("recordDetailType");
					var recordDetailType02 = $ubiReport02.data("recordDetailType");
					var progrmType = $ubiReport02.data("progrmType");
					var progrsSeq = $ubiReport02.data("progrsSeq");
					
					registerSeqs += ","+registerSeq;
					cstiSeqs += ","+cstiSeq;
					distSeqs += ","+distSeq;
					distTypes += ","+distType;
					familySeqs += ","+familySeq;
					distTypeFrms += ","+distTypeFrm;
					progrsSeqs += ","+progrsSeq;
					
					if(recordDetailType01 == "N"){		//초기 기록지
						if(distType == "4" && distTypeFrm != "1") jrfs += ",DMHIS_DISTRAUMA_R002_2.jrf"; //감염병(감염병)
						else if(distType == "5" && distTypeFrm == "2") jrfs += ",DMHIS_DISTRAUMA_R002_3.jrf"; //방사능
						else if(distType == "6" && distTypeFrm == "2") jrfs += ",DMHIS_DISTRAUMA_R002_3.jrf"; //유해화학
						else jrfs = ",DMHIS_DISTRAUMA_R002_1.jrf"; //표준
					}else if(recordDetailType01 == "P"){	// 심리 경과기록지
						if(distType == "4" && distTypeFrm == "2") jrfs += ",DMHIS_DISTRAUMA_R003_2.jrf"; //감염병(감염병)
						else if(distType == "5" && distTypeFrm == "2") jrfs += ",DMHIS_DISTRAUMA_R003_3.jrf";
						else if(distType == "6" && distTypeFrm == "2") jrfs += ",DMHIS_DISTRAUMA_R003_3.jrf";
						else jrfs += ",DMHIS_DISTRAUMA_R003_1.jrf";
					}else if(recordDetailType01 == "M"){	// 심리 모니터링기록지
						if(distType == "4" && distTypeFrm == "2") jrfs += ",DMHIS_DISTRAUMA_R004_2.jrf"; //감염병(감염병)
						else if(distType == "5" && distTypeFrm == "2") jrfs += ",DMHIS_DISTRAUMA_R004_3.jrf";
						else if(distType == "6" && distTypeFrm == "2") jrfs += ",DMHIS_DISTRAUMA_R004_3.jrf";
						else jrfs += ",DMHIS_DISTRAUMA_R004_1.jrf";
					}
					
					if(recordDetailType02 == "01"){	// 회복 프로그램진행
						jrfs += ",DISTRAUMA_PROGRS02_"+ progrmType +".jrf";
					}else{	// 회복 모니터링진행
						if(progrmType == 1){
							jrfs += ",DISTRAUMA_PROGRS02_1.jrf";
						}else if(progrmType == 2){
							jrfs += ",DISTRAUMA_PROGRS02_2.jrf";
						}
					}
				});
				
				
				registerSeqs = registerSeqs.substring(1);
				cstiSeqs = cstiSeqs.substring(1);
				distSeqs = distSeqs.substring(1);
				distTypes = distTypes.substring(1);
				familySeqs = familySeqs.substring(1);
				distTypeFrms = distTypeFrms.substring(1);
				progrsSeqs = progrsSeqs.substring(1);
				jrfs = jrfs.substring(1);
			} 
			
			document.ubiForm.registerSeq.value = registerSeqs;
			document.ubiForm.cstiSeq.value = cstiSeqs;
			document.ubiForm.distSeq.value = distSeqs;
			document.ubiForm.distType.value = distTypes;
			document.ubiForm.familySeq.value = familySeqs;
			document.ubiForm.distTypeFrm.value = distTypeFrms;
			document.ubiForm.progrsSeq.value = progrsSeqs;
			document.ubiForm.jrf.value = jrfs;
			
			popUbiReportMerge();
		})
	}
	
	
	$.initView = function(){
        $(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$("#registerSearchBtn").registerSearchBtnOnClickEvt();
		
		$(".ubiReport01").ubiFormBtnOnClickEvt01();	//리포트 출력(심리)
		$(".ubiReport02").ubiFormBtnOnClickEvt02();	//리포트 출력(회복)
		$(".allReportDown").ubiFormBtnOnClickEvtAll();	//전체리포트 다운로드
	}
	
	$.initView();
})
</script>

		
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />

<form id="ubiForm" name="ubiForm" method="post">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	<input type="hidden" id="ubi_jrt" name="jrf" value="DMHIS_R003.jrf" />
	<input type="hidden"  name="cstiSeq" value="" />
	<input type="hidden"  name="familySeq" value="" />
	<input type="hidden"  name="distSeq" value="" />
	<input type="hidden" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>">
	<input type="hidden" name="distType" value="<c:out value='${param.distType}'/>">
	<input type="hidden" name="infectious" value="<c:out value='${param.infectious}'/>">
	<input type="hidden" name="distTypeFrm" value="<c:out value='${param.distTypeFrm}'/>">
	<input type="hidden"  name="progrsSeq" value="" />
	<input type="hidden"  name="registerSeq" value="" />
</form>

<!-- MAIN CONTENT -->
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" class="smart-form" method="post">
          		<input type="hidden" name="distPageType" value="B">
				<input type="hidden" id="distSeq" name="distSeq" value="<c:out value='${param.distSeq}'/>">
				<input type="hidden" id="cstiSeq" name="cstiSeq" value="">
				<input type="hidden" id="distType" name="distType" value="<c:out value='${param.distType}'/>">
				<input type="hidden" id="registerSeq" name="registerSeq" value="<c:out value='${param.registerSeq}'/>">
				<input type="hidden" id="registerNo" name="registerNo" value="<c:out value='${param.registerNo}'/>">
				<div class="fL wp85">
					<ul class="searchAreaBox">
						<li class="smart-form ml5">
						    <label class="label">유형선택</label>
						</li>
						<li class="w200">
							<div class="inline-group col">
								<label class="radio">
									<input type="radio" id="recordType01" name="recordType" value="" <c:out value="${param.recordType eq '' or param.recordType eq null?'checked':'' }"/>><i></i>전체
								</label>
								<label class="radio">
									<input type="radio" id="recordType02" name="recordType" value="01" <c:out value="${param.recordType eq '01'?'checked':'' }"/>><i></i>심리
								</label>
								<label class="radio">
									<input type="radio" id="recordType03" name="recordType" value="02" <c:out value="${param.recordType eq '02'?'checked':'' }"/>><i></i>회복
								</label>
							</div>
						</li>
						<li class="smart-form ml5">
						    <label class="label">재난명</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>" readonly="" class="form-control">
							<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>" class="form-control">
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="distSearchBtn">
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>
						<li class="smart-form ml5">
						    <label class="label">경험자</label>
						</li>
						<li class="w80">
							<input type="text" id="searchKeyword2" name="searchKeyword2" value="<c:out value='${param.searchKeyword2}'/>" readonly="" class="form-control">
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="registerSearchBtn">
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>
						<li class="smart-form ml5">
						    <label class="label">상담일자</label>
						</li>
						<div class="selectDate">
	                        <li class="smart-form ml5">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate01" value="<c:out value='${param.sDate01 }'/>"/>
	                            </label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" name="sHour01" value="<c:out value='${param.sHour01 }'/>" class="onlyNum hh" maxlength="2"/>
	                            </label>
							</li>
							<li class="ml5 mt7">
	                            <label>:</label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" name="sMin01" value="<c:out value='${param.sMin01 }'/>" class="onlyNum mm" maxlength="2"/>
	                            </label>
							</li>
	                        <li class="ml5 mr5 mt7">
	                            <label class="label">~</label>
	                        </li>
	                        <li class="smart-form">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate02" value="<c:out value='${param.sDate02 }'/>"/>
	                            </label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" name="sHour02" value="<c:out value='${param.sHour02 }'/>" class="onlyNum hh" maxlength="2"/>
	                            </label>
							</li>
							<li class="ml5 mt7">
	                            <label>:</label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" name="sMin02" value="<c:out value='${param.sMin02 }'/>" class="onlyNum mm" maxlength="2"/>
	                            </label>
							</li>
                        </div>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				<div class="fR wp26">
					<ul class="searchAreaBox fR">
						<li><button class="btn btn-default ml2 allReportDown" type="button"><i class="fa fa-print" title="엑셀다운로드"></i> 전체리포트 다운로드</button></li>
					</ul>
				</div>

				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="list"     name="formType"/>
					<jsp:param value="1"     name="buttonYn"/>
				</jsp:include>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
                 
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<form name="iForm" id="iForm" method="post" class="smart-form">
						<table class="table table-bordered tb_type01 listtable2">
							<colgroup>
								<col width="3%">
								<col width="5%">
								<col width="10%">
								<col width="10%">
								<col width="10%">
								<col width="10%">
								<col width="5%">
								<col width="20%">
								<col width="10%">
								<col width="10%">
								<col width="7%">
							</colgroup>
							<thead>
								<tr>
									<th></th>
									<th>회기</th>
									<th>상담일자</th>
									<th>시작시간</th>
									<th>종료시간</th>
									<th>경험자분류</th>
									<th>지원유형</th>
									<th>재난명</th>
									<th>개입현황</th>
									<th>작성자</th>
									<th>리포트</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist }">
									<tr><td colspan="11">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist }" varStatus="status">
									<tr>
										<td><label class="checkbox checkboxCenter col"><input type="checkbox" class="index" name=""><i></i> </label></td>
<%-- 										<fmt:parseNumber var="rownum" integerOnly="true" value="${list.ROWNUM }"/> --%>
<%-- 										<fmt:parseNumber var="rownum" integerOnly="true" value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage+ status.index)}"/> --%>
										<td>
											<c:choose>
												<c:when test="${list.RECORD_DETAIL_TYPE eq 'N' }">		<%--	초기 기록지 	--%>
													초기
												</c:when>
												<c:when test="${list.RECORD_DETAIL_TYPE eq 'P' }">		<%--	경과 기록지 	--%>
													<c:choose>
															<c:when test="${list.CSTI_ABSENCE eq 'Y' }">
																<c:out value="${list.CSTI_ROUND }"/>(부재)
															 </c:when>
															 <c:otherwise>
																 <c:out value="${list.CSTI_ROUND }"/>
															 </c:otherwise>
													</c:choose>
												</c:when>
												<c:when test="${list.RECORD_DETAIL_TYPE eq 'M' }">	<%--	모니터링 기록지 	--%>
													<c:if test="${list.MNTRNG_TYPE eq '01'}">6개월</c:if>
													<c:if test="${list.MNTRNG_TYPE eq '02'}">12개월</c:if>
													<c:if test="${list.MNTRNG_TYPE eq '03'}">상시</c:if>
												</c:when>
												<c:when test="${list.RECORD_DETAIL_TYPE eq '01' }">	<%--	프로그램 진행 	--%>
													<c:out value="${list.PROGRS_SN}"/>
												</c:when>
												<c:otherwise>		<%--	모니터링 진행 	--%>
													<c:if test="${list.PROGRS_MNTRNG_TYPE eq '01'}">모니터링-1개월</c:if>
													<c:if test="${list.PROGRS_MNTRNG_TYPE eq '02'}">모니터링-3개월</c:if>
													<c:if test="${list.PROGRS_MNTRNG_TYPE eq '03'}">모니터링-6개월</c:if>
													<c:if test="${list.PROGRS_MNTRNG_TYPE eq '04'}">모니터링-상시</c:if>
												</c:otherwise>
											</c:choose>
										</td>
										<td>${list.RECORD_DE } 
											<c:if test="${not empty list.RECORD_END_DE}">
												~ <c:out value="${list.RECORD_END_DE }"/>
											</c:if>
										</td>
										<td><c:out value="${list.BEGIN_TIME_HOUR }"/>:<c:out value="${list.BEGIN_TIME_MIN}"/></td>
										<td><c:out value="${list.END_TIME_HOUR }"/>:<c:out value="${list.END_TIME_MIN}"/></td>
										<td><c:out value="${list.REGISTER_REL_TXT }"/></td>
										<td>
											<c:choose>
												<c:when test="${list.RECORD_TYPE eq '00' }">
													초기
												</c:when>
												<c:when test="${list.RECORD_TYPE eq '01' }">
													심리
												</c:when>
												<c:when test="${list.RECORD_TYPE eq '02' }">
													회복
												</c:when>
											</c:choose>
										</td>
										<td>${list.DIST_NM }</td>
										<td>
											<c:choose>
												<c:when test="${list.PROGRS_MNTRNG_TYPE eq '01'}">		
													모니터링 
												</c:when>										
												<c:when test="${list.PROGRS_MNTRNG_TYPE eq '02'}">	
													모니터링 
												</c:when>										
												<c:when test="${list.PROGRS_MNTRNG_TYPE eq '03'}">		
													모니터링 
												</c:when>										
												<c:when test="${list.PROGRS_MNTRNG_TYPE eq '04'}">		
													모니터링 
												</c:when>			
												<c:otherwise>
													<c:out value="${list.RESULT_TXT }"/>
												</c:otherwise>
											</c:choose>								
										</td>
										<td>${list.FRST_USER_NM }</td>
										<td>
											<c:choose>
												<c:when test="${list.RECORD_TYPE eq '00' or list.RECORD_TYPE eq '01'}">
													<button class="btn btn-primary col ubiReport01" type="button" style="padding: 7px 13px;" data-csti-seq="<c:out value='${list.RECORD_SEQ }'/>" data-dist-seq="<c:out value='${list.DIST_SEQ }'/>" data-dist-type="<c:out value='${list.DIST_TYPE }'/>" data-dist-frm="<c:out value='${list.DIST_TYPE_FRM }'/>" data-family-seq="<c:out value='${list.FAMILY_SEQ }'/>" data-record-detail-type="<c:out value='${list.RECORD_DETAIL_TYPE }'/>">
														<i class="fa fa-search" title="리포트"></i>리포트
													</button>
												</c:when>
												<c:when test="${list.RECORD_TYPE eq '02' }">
													<button class="btn btn-primary col ubiReport02" type="button" style="padding: 7px 13px;" data-progrs-seq="<c:out value='${list.RECORD_SEQ }'/>" data-progrm-type="<c:out value='${list.PROGRM_TYPE}'/>" data-dist-type="<c:out value='${list.DIST_TYPE }'/>" data-dist-frm="<c:out value='${list.DIST_TYPE_FRM }'/>" data-family-seq="<c:out value='${list.FAMILY_SEQ }'/>" data-record-detail-type="<c:out value='${list.RECORD_DETAIL_TYPE }'/>">
														<i class="fa fa-search" title="리포트"></i>리포트
													</button>
												</c:when>
											</c:choose>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					 </form>
					 <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->