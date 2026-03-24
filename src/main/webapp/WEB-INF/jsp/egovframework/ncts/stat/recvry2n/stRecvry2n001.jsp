<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
			pop01: "/ncts/recvry2/onlinesojin/progrmListPopup.do",
			pop02 : "/ncts/stat/recvry2n/risk2RegistListPopup2.do",
			excel : "/ncts/stat/common/statExcelDownload.do",
	}
	
	
	$.searchAction = function(){
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
            submit();
        }
	}
	
	$.getMiddleCodeList = function(obj){
		$.ajax({
			type			: "POST",
			url				: "/ncts/recvry2/onlinesojin/recordSelSojinMiddleCode.do",
			data			: {
								recordLargeCd : $(obj).find("option:selected").val(),
								"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType		: 'json',
			success			: function(data) {
				var $combo = $("#recordMiddleCd");
				$combo.empty();
				$combo.append('<option value="">선택</option>');
				 
				$.each(data, function(i, v){
					var $option = $("<option></option>");
					$option.val(v.CODE);
					$option.text(v.CODE_NM);
					 
					$combo.append($option);
					
				})
			}
		});	
	}
	
	$.vaildationCheck = function(){
		if($("input[name=sDate01]").val() == ""){
			alert("검색 시작일자를 선택해 주세요.")
			return false;
		}
		if($("input[name=sDate02]").val() == ""){
			alert("검색 종료일자를 선택해 주세요.")
			return false;
		}
		
		return true;
	}
	
	$.searchAction = function(){
		if(!$.vaildationCheck()){
			return false;
		}
		
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            searchGubun.value = 'Y';
            target = '';
            action = baseInfo.lUrl;
            submit();
        }
	}
	
	function getToday(){
	    var date = new Date();
	    var year = date.getFullYear();
	    var month = ("0" + (1 + date.getMonth())).slice(-2);
	    var day = ("0" + date.getDate()).slice(-2);

	    return year + month + day;
	}
	
	$.fn.progrmSearchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			$.popAction.init();
			
		})
	}
	
	$.popProgrmSeqChange = function(obj){
		$("#searchKeyword1").val(obj.progrmNm);
		$("#progrmNm").val(obj.progrmNm);
		$("#progrmSeq").val(obj.progrmSeq);
		
	}
	
	$.fn.registerSearchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.popAction.width = 1200;
			$.popAction.height = 400;
			$.popAction.target = "popup02";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.sForm;
			$.popAction.init();
			
		})
	}
	
	$.popRegisterNoChange = function(obj){
		$("#searchKeyword2").val(obj.applcntNm);
		$("#applcntNm").val(obj.applcntNm);
		$("#applcntSeq").val(obj.applcntSeq);
	}
	
	$.initView = function(){
		var today = getToday();
		if($("input[name=sDate02]").val() == ""){
			$("input[name=sDate02]").val(today);
		}
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#progrmSearchBtn").progrmSearchBtnOnClickEvt();
		$("#registerSearch").registerSearchBtnOnClickEvt();
		
		$(".excelDown").on("click", function(){
			$("[name='excelFileNm']").val("회복지원(신) "+$.toDay());
			$("[name='excelPageNm']").val("statRecvry2n01");
			with(document.sForm){
				target = "";
				action = baseInfo.excel;
				submit();
			}
		});
		
		$(document).on("change", "#recordLargeCd", function(){
			$.getMiddleCodeList($(this));
		});
	}
	
	$.initView();
})
</script>

		
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />

<!-- MAIN CONTENT -->
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="excelFileNm">
				<input type="hidden" name="excelPageNm">
				<input type="hidden" name="eduSeq" id="eduSeq"  value="">
				<input type="hidden" id="searchGubun" name="searchGubun">
				<div class="fL wp70">			
					<ul class="searchAreaBox">
						<div style="display: flex; flex-wrap: wrap;">
							<li class="smart-form">
							    <label class="label">센터명</label>   
							</li>
							<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
								<li class="w150 mr5">
									<select name="centerCd" class="form-control">
										<option value="">전체</option>
										<c:forEach var="center" items="${centerList }" varStatus="idx">
											<c:if test="${center.DEPT_CD ne '20000000' and center.DEPT_CD ne '40000000' }">
												<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
											</c:if>
										</c:forEach>
									</select> <i></i>
								</li>
							</sec:authorize>
							<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
								<li class="smart-form mr5">
									<input type="hidden" name="centerCd" value="<sec:authentication property="principal.centerId"/>" >
									<label class="label"><sec:authentication property="principal.centerNm"/></label>
								</li>
							</sec:authorize>
							<li class="smart-form ml5">
							    <label class="label">재난명</label>   
							</li>
							<li class="w150">
								<select id="distCd" name="distCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="list" items="${codeMap.NCTS124 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.distCd ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							<li class="smart-form ml5">
							    <label class="label">대분류</label>   
							</li>
							<li class="w100">
								<select id="recordLargeCd" name="recordLargeCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="list" items="${codeMap.NCTS119 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.recordLargeCd ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							<li class="smart-form ml5">
							    <label class="label">중분류</label>   
							</li>
							<li class="w100">
								<select id="recordMiddleCd" name="recordMiddleCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="list" items="${codeMap.NCTS120 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.recordMiddleCd ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							<li class="smart-form ml5">
							    <label class="label">기간 선택</label>
							</li>
	                        <li class="smart-form ml5">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate01" value="<c:out value='${paginationInfo.sDate01 }'/>"/>
	                            </label>
	                        </li>
	                        <li class="ml5 mr5 mt7">
	                            <label class="label">~</label>
	                        </li>
	                        <li class="smart-form">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate02" value="<c:out value='${paginationInfo.sDate02 }'/>"/>
	                            </label>
	                        </li>
                        </div>
                        <div style="display: flex; flex-wrap: wrap;">
	                        <li class="smart-form ml5">
							    <label class="label">프로그램</label>   
							</li>
							<li class="w150">
								<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${paginationInfo.progrmNm }'/>" readonly="" class="form-control">
								<input type="hidden" id="progrmNm" name="progrmNm" value="<c:out value='${paginationInfo.progrmNm }'/>" class="form-control">
								<input type="hidden" id="progrmSeq" name="progrmSeq" value="<c:out value='${paginationInfo.progrmSeq }'/>" class="form-control">
							</li>
							<li class="ml-1">
								<button class="btn btn-default" type="button" id="progrmSearchBtn">
							        <i class="fa fa-search" title="조회"></i>
							    </button>
							</li>
							<li class="smart-form ml5">
							    <label class="label">진행여부</label>   
							</li>
							<li class="w150">
								<select id="recordClosingTypeCd" name="recordClosingTypeCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="list" items="${codeMap.NCTS123 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.recordClosingTypeCd ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							<li class="smart-form ml5">
							    <label class="label">구분</label>   
							</li>
							<li class="w150">
								<select id="recordTypeCd" name="recordTypeCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="list" items="${codeMap.NCTS121 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.recordTypeCd ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							<li class="smart-form ml5">
							    <label class="label">기간구분</label>   
							</li>
							<li class="w150">
								<select id="rangeTypeCd" name="rangeTypeCd" class="form-control">
									<option value="all">전체</option>
									<c:forEach var="list" items="${codeMap.NCTS131 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.rangeTypeCd ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
						</div>
						<div style="display: flex; flex-wrap: wrap;">
	                        <li class="smart-form ml5">
							    <label class="label">직종</label>   
							</li>
							<li class="w150">
								<select id="applcntJobCd" name="applcntJobCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="list" items="${codeMap.DMH24 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.applcntJobCd ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							<li class="smart-form ml5">
							    <label class="label">담당자</label>   
							</li>
							<li class="w150">
								<select id="emcTypeCd" name="emcTypeCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="list" items="${codeMap.NCTS130 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.emcTypeCd ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							<li class="w150 ml5">
								<input type="text" id="emcNm" name="emcNm" value="<c:out value='${paginationInfo.emcNm }'/>" class="form-control">
							</li>
							<li class="smart-form ml5">
							    <label class="label">내담자</label>   
							</li>
							<li class="w150">
								<input type="text" id="searchKeyword2" name="searchKeyword2" value="<c:out value='${paginationInfo.applcntNm }'/>" readonly="" class="form-control">
								<input type="hidden" id="applcntNm" name="applcntNm" value="<c:out value='${paginationInfo.applcntNm }'/>" class="form-control">
								<input type="hidden" id="applcntSeq" name="applcntSeq" value="<c:out value='${paginationInfo.applcntSeq }'/>" class="form-control">
							</li>
							<li class="ml-1">
								<button class="btn btn-default" type="button" id="registerSearch">
							        <i class="fa fa-search" title="조회"></i>
							    </button>
							</li>
							<li class="smart-form ml5">
							    <label class="label">회차구분</label>   
							</li>
							<li class="w150">
								<select id="progrsSnType" name="progrsSnType" class="form-control">
									<c:forEach var="list" items="${codeMap.NCTS132 }" varStatus="idx">
										<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq paginationInfo.progrsSnType ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							<li class="smart-form ml10">
								<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
							</li>
						</div>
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
	<%-- ${sessionScope.userinfo.userNm } --%>
	<%-- <sec:authentication property="userNm"/> --%>
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type01">
						<colgroup>
							<col width="2%">
							<col width="8%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
							<col width="2.647%">
						</colgroup>
						<thead>
							<tr>
								<th colspan="2" rowspan="3">분류</th>
								<th colspan="3">프로그램 운영현황</th>
								<th colspan="21">프로그램 실적</th>
								<th colspan="10">프로그램 진행현황</th>
							</tr>
							<tr>
								<th colspan="3">소진관리 프로그램 D-MHIS 프로그램 등록한 기준</th>
								<th colspan="3">소진상담</th>
								<th colspan="3">소진관리교육</th>
								<th colspan="3">소진프로그램</th>
								<th colspan="5">소진상담 모니터링</th>
								<th colspan="5">의료기기</th>
								<th colspan="2">심리평가</th>
								<th colspan="6">진행여부별(각프로그램기록지기준)</th>
								<th colspan="4">상담투입인력(실인원)</th>
							</tr>
							<tr>
								<th>계</th>
								<th>개별</th>
								<th>집단</th>
								<th>계</th>
								<th>소진개인상담(개별)</th>
								<th>소진딥단상담(집단)</th>
								<th>계</th>
								<th>소진관리교육(개별)</th>
								<th>소진관리교육(집단)</th>
								<th>계</th>
								<th>소진프로그램(개별)</th>
								<th>소진프로그램(집단)</th>
								<th>계</th>
								<th>1개월</th>
								<th>3개월</th>
								<th>6개월</th>
								<th>상시</th>
								<th>계</th>
								<th>HRV</th>
								<th>tDCS</th>
								<th>TMS</th>
								<th>기타</th>
								<th>계</th>
								<th>마음건강검사(D-MHIS)</th>
								<th>계</th>
								<th>지속진행</th>
								<th>안정종결</th>
								<th>연계종결</th>
								<th>거부종결</th>
								<th>정보제공종결</th>
								<th>계</th>
								<th>전문의</th>
								<th>전문요원</th>
								<th>기타</th>
							</tr>
						</thead>
						<tbody>
							<c:choose>
								<c:when test="${empty result}">
									<tr><td colspan="36">데이터가 없습니다.</td></tr>
								</c:when>
								<c:otherwise>
									<tr>
										<th rowspan="12">전체재난</th>
										<th>계</th>
										<td><c:out value="${not empty resultAllTotal.PROGRM_REGIST_ALL ? resultAllTotal.PROGRM_REGIST_ALL : 0}"/></td>
										<td><c:out value="${not empty resultAllTotal.PROGRM_REGIST1 ? resultAllTotal.PROGRM_REGIST1 : 0}"/></td>
										<td><c:out value="${not empty resultAllTotal.PROGRM_REGIST2 ? resultAllTotal.PROGRM_REGIST2 : 0}"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_CNSL_ALL ? resultAllTotal.SOJIN_CNSL_ALL : 0}"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_CNSL1 ? resultAllTotal.SOJIN_CNSL1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_CNSL2 ? resultAllTotal.SOJIN_CNSL2 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_EDU_ALL ? resultAllTotal.SOJIN_EDU_ALL : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_EDU1 ? resultAllTotal.SOJIN_EDU1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_EDU2 ? resultAllTotal.SOJIN_EDU2 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_PROGRM_ALL ? resultAllTotal.SOJIN_PROGRM_ALL : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_PROGRM1 ? resultAllTotal.SOJIN_PROGRM1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_PROGRM2 ? resultAllTotal.SOJIN_PROGRM2 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_CNSL_MNTRNG_ALL ? resultAllTotal.SOJIN_CNSL_MNTRNG_ALL : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_CNSL_MNTRNG1 ? resultAllTotal.SOJIN_CNSL_MNTRNG1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_CNSL_MNTRNG2 ? resultAllTotal.SOJIN_CNSL_MNTRNG2 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_CNSL_MNTRNG3 ? resultAllTotal.SOJIN_CNSL_MNTRNG3 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.SOJIN_CNSL_MNTRNG4 ? resultAllTotal.SOJIN_CNSL_MNTRNG4 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.MEDICAL_EQUIPMENT_ALL ? resultAllTotal.MEDICAL_EQUIPMENT_ALL : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.MEDICAL_EQUIPMENT1 ? resultAllTotal.MEDICAL_EQUIPMENT1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.MEDICAL_EQUIPMENT2 ? resultAllTotal.MEDICAL_EQUIPMENT2 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.MEDICAL_EQUIPMENT3 ? resultAllTotal.MEDICAL_EQUIPMENT3 : 0 }"/></td>
										<td>0</td>
										<td><c:out value="${not empty resultAllTotal.DMHIS_STAT1_ALL ? resultAllTotal.DMHIS_STAT1_ALL : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.DMHIS_STAT1 ? resultAllTotal.DMHIS_STAT1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.CLOSING_TYPE_ALL ? resultAllTotal.CLOSING_TYPE_ALL : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.CONTINUE1 ? resultAllTotal.CONTINUE1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.CLOSING_TYPE3 ? resultAllTotal.CLOSING_TYPE3 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.CLOSING_TYPE1 ? resultAllTotal.CLOSING_TYPE1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.CLOSING_TYPE2 ? resultAllTotal.CLOSING_TYPE2 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.CLOSING_AGREE1 ? resultAllTotal.CLOSING_AGREE1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.EMC_ALL ? resultAllTotal.EMC_ALL : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.EMC1 ? resultAllTotal.EMC1 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.EMC2 ? resultAllTotal.EMC2 : 0 }"/></td>
										<td><c:out value="${not empty resultAllTotal.EMC3 ? resultAllTotal.EMC3 : 0 }"/></td>
									</tr>
									<c:forEach var="job" items="${codeMap.DMH24 }" varStatus="idx">
										<c:set var="dataAt" value="N" />
										<tr>
											<th><c:out value="${job.CODE_NM }"/></th>
											<c:forEach var="resultAllJob" items="${resultAll }">
												<c:if test="${resultAllJob.APPLCNT_JOB eq job.CODE }">
													<c:set var="dataAt" value="Y" />
													<td><c:out value="${resultAllJob.PROGRM_REGIST_ALL }"/></td>
													<td><c:out value="${resultAllJob.PROGRM_REGIST1 }"/></td>
													<td><c:out value="${resultAllJob.PROGRM_REGIST2 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_CNSL_ALL }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_CNSL1 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_CNSL2 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_EDU_ALL }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_EDU1 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_EDU2 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_PROGRM_ALL }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_PROGRM1 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_PROGRM2 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_CNSL_MNTRNG_ALL }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_CNSL_MNTRNG1 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_CNSL_MNTRNG2 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_CNSL_MNTRNG3 }"/></td>
													<td><c:out value="${resultAllJob.SOJIN_CNSL_MNTRNG4 }"/></td>
													<td><c:out value="${resultAllJob.MEDICAL_EQUIPMENT_ALL }"/></td>
													<td><c:out value="${resultAllJob.MEDICAL_EQUIPMENT1 }"/></td>
													<td><c:out value="${resultAllJob.MEDICAL_EQUIPMENT2 }"/></td>
													<td><c:out value="${resultAllJob.MEDICAL_EQUIPMENT3 }"/></td>
													<td>0</td>
													<td><c:out value="${resultAllJob.DMHIS_STAT1_ALL }"/></td>
													<td><c:out value="${resultAllJob.DMHIS_STAT1 }"/></td>
													<td><c:out value="${resultAllJob.CLOSING_TYPE_ALL }"/></td>
													<td><c:out value="${resultAllJob.CONTINUE1 }"/></td>
													<td><c:out value="${resultAllJob.CLOSING_TYPE3 }"/></td>
													<td><c:out value="${resultAllJob.CLOSING_TYPE1 }"/></td>
													<td><c:out value="${resultAllJob.CLOSING_TYPE2 }"/></td>
													<td><c:out value="${resultAllJob.CLOSING_AGREE1 }"/></td>
													<td><c:out value="${resultAllJob.EMC_ALL }"/></td>
													<td><c:out value="${resultAllJob.EMC1 }"/></td>
													<td><c:out value="${resultAllJob.EMC2 }"/></td>
													<td><c:out value="${resultAllJob.EMC3 }"/></td>
												</c:if>
											</c:forEach>
											<c:if test="${dataAt eq 'N' }">
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
												<td>0</td>
											</c:if>
										</tr>
									</c:forEach>
									<c:forEach var="dist" items="${codeMap.NCTS124 }" varStatus="idx1">
										<c:set var="statTotal" value="${resultTotal[dist.CODE] }" />
										<c:set var="stat" value="${result[dist.CODE] }" />
										<tr>
											<th rowspan="12"><c:out value="${dist.CODE_NM }"/></th>
											<th>계</th>
											<td><c:out value="${not empty statTotal.PROGRM_REGIST_ALL ? statTotal.PROGRM_REGIST_ALL : 0}"/></td>
											<td><c:out value="${not empty statTotal.PROGRM_REGIST1 ? statTotal.PROGRM_REGIST1 : 0}"/></td>
											<td><c:out value="${not empty statTotal.PROGRM_REGIST2 ? statTotal.PROGRM_REGIST2 : 0}"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_CNSL_ALL ? statTotal.SOJIN_CNSL_ALL : 0}"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_CNSL1 ? statTotal.SOJIN_CNSL1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_CNSL2 ? statTotal.SOJIN_CNSL2 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_EDU_ALL ? statTotal.SOJIN_EDU_ALL : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_EDU1 ? statTotal.SOJIN_EDU1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_EDU2 ? statTotal.SOJIN_EDU2 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_PROGRM_ALL ? statTotal.SOJIN_PROGRM_ALL : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_PROGRM1 ? statTotal.SOJIN_PROGRM1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_PROGRM2 ? statTotal.SOJIN_PROGRM2 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_CNSL_MNTRNG_ALL ? statTotal.SOJIN_CNSL_MNTRNG_ALL : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_CNSL_MNTRNG1 ? statTotal.SOJIN_CNSL_MNTRNG1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_CNSL_MNTRNG2 ? statTotal.SOJIN_CNSL_MNTRNG2 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_CNSL_MNTRNG3 ? statTotal.SOJIN_CNSL_MNTRNG3 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.SOJIN_CNSL_MNTRNG4 ? statTotal.SOJIN_CNSL_MNTRNG4 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.MEDICAL_EQUIPMENT_ALL ? statTotal.MEDICAL_EQUIPMENT_ALL : 0 }"/></td>
											<td><c:out value="${not empty statTotal.MEDICAL_EQUIPMENT1 ? statTotal.MEDICAL_EQUIPMENT1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.MEDICAL_EQUIPMENT2 ? statTotal.MEDICAL_EQUIPMENT2 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.MEDICAL_EQUIPMENT3 ? statTotal.MEDICAL_EQUIPMENT3 : 0 }"/></td>
											<td>0</td>
											<td><c:out value="${not empty statTotal.DMHIS_STAT1_ALL ? statTotal.DMHIS_STAT1_ALL : 0 }"/></td>
											<td><c:out value="${not empty statTotal.DMHIS_STAT1 ? statTotal.DMHIS_STAT1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.CLOSING_TYPE_ALL ? statTotal.CLOSING_TYPE_ALL : 0 }"/></td>
											<td><c:out value="${not empty statTotal.CONTINUE1 ? statTotal.CONTINUE1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.CLOSING_TYPE3 ? statTotal.CLOSING_TYPE3 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.CLOSING_TYPE1 ? statTotal.CLOSING_TYPE1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.CLOSING_TYPE2 ? statTotal.CLOSING_TYPE2 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.CLOSING_AGREE1 ? statTotal.CLOSING_AGREE1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.EMC_ALL ? statTotal.EMC_ALL : 0 }"/></td>
											<td><c:out value="${not empty statTotal.EMC1 ? statTotal.EMC1 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.EMC2 ? statTotal.EMC2 : 0 }"/></td>
											<td><c:out value="${not empty statTotal.EMC3 ? statTotal.EMC3 : 0 }"/></td>
										</tr>
										<c:forEach var="job" items="${codeMap.DMH24 }" varStatus="idx2">
											<c:set var="dataAt" value="N" />
											<tr>
												<th>${job.CODE_NM }</th>
												<c:forEach var="statJob" items="${stat }">
													<c:if test="${statJob.APPLCNT_JOB eq job.CODE }">
														<c:set var="dataAt" value="Y" />
														<td><c:out value="${statJob.PROGRM_REGIST_ALL }"/></td>
														<td><c:out value="${statJob.PROGRM_REGIST1 }"/></td>
														<td><c:out value="${statJob.PROGRM_REGIST2 }"/></td>
														<td><c:out value="${statJob.SOJIN_CNSL_ALL }"/></td>
														<td><c:out value="${statJob.SOJIN_CNSL1 }"/></td>
														<td><c:out value="${statJob.SOJIN_CNSL2 }"/></td>
														<td><c:out value="${statJob.SOJIN_EDU_ALL }"/></td>
														<td><c:out value="${statJob.SOJIN_EDU1 }"/></td>
														<td><c:out value="${statJob.SOJIN_EDU2 }"/></td>
														<td><c:out value="${statJob.SOJIN_PROGRM_ALL }"/></td>
														<td><c:out value="${statJob.SOJIN_PROGRM1 }"/></td>
														<td><c:out value="${statJob.SOJIN_PROGRM2 }"/></td>
														<td><c:out value="${statJob.SOJIN_CNSL_MNTRNG_ALL }"/></td>
														<td><c:out value="${statJob.SOJIN_CNSL_MNTRNG1 }"/></td>
														<td><c:out value="${statJob.SOJIN_CNSL_MNTRNG2 }"/></td>
														<td><c:out value="${statJob.SOJIN_CNSL_MNTRNG3 }"/></td>
														<td><c:out value="${statJob.SOJIN_CNSL_MNTRNG4 }"/></td>
														<td><c:out value="${statJob.MEDICAL_EQUIPMENT_ALL }"/></td>
														<td><c:out value="${statJob.MEDICAL_EQUIPMENT1 }"/></td>
														<td><c:out value="${statJob.MEDICAL_EQUIPMENT2 }"/></td>
														<td><c:out value="${statJob.MEDICAL_EQUIPMENT3 }"/></td>
														<td>0</td>
														<td><c:out value="${statJob.DMHIS_STAT1_ALL }"/></td>
														<td><c:out value="${statJob.DMHIS_STAT1 }"/></td>
														<td><c:out value="${statJob.CLOSING_TYPE_ALL }"/></td>
														<td><c:out value="${statJob.CONTINUE1 }"/></td>
														<td><c:out value="${statJob.CLOSING_TYPE3 }"/></td>
														<td><c:out value="${statJob.CLOSING_TYPE1 }"/></td>
														<td><c:out value="${statJob.CLOSING_TYPE2 }"/></td>
														<td><c:out value="${statJob.CLOSING_AGREE1 }"/></td>
														<td><c:out value="${statJob.EMC_ALL }"/></td>
														<td><c:out value="${statJob.EMC1 }"/></td>
														<td><c:out value="${statJob.EMC2 }"/></td>
														<td><c:out value="${statJob.EMC3 }"/></td>
													</c:if>
												</c:forEach>
												<c:if test="${dataAt eq 'N' }">
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
													<td>0</td>
												</c:if>
											</tr>
										</c:forEach>
									</c:forEach>
								</c:otherwise>
							</c:choose>
						</tbody>	
					</table>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->