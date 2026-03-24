<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/JavaScript" src="<c:url value='/html/com/cmm/utl/ckeditor/ckeditor.js' />?<c:out value='${currentTimeMillis}'/>"></script>
<script type="text/JavaScript" src="<c:url value='/js/egovframework/ckeditFun.js' />"></script>
<script type="text/javascript">

$(function(){
	// ckEditor Height 설정
	CKEDITOR.replace('cnsltCn',{height : 200});
	
	var baseInfo = {
			lUrl : "${pageInfo.READ_AT eq 'Y' ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
	}	
	
	$.setValidation = function(){
		validator = $("#iForm").validate({
			ignore : "",
			rules: {
				cnsltDe                 : {required       : ['상담시작일시(시작)']},
				cnsltBeginTimeHour      : {required       : ['상담시작일시(시)']},
				cnsltBeginTimeMin       : {required       : ['상담시작일시(분)']},
				cnsltEndDe              : {required       : ['상담시작일시(종료)']},
				cnsltEndTimeHour        : {required       : ['상담시작일시(시)']},
				cnsltEndTimeMin         : {required       : ['상담시작일시(분)']},
                cnsltKind    			: {required       : ['상담종류']},
                cnsltType    			: {required       : ['상담유형']},
                cnsltHist    			: {required       : ['상담이력']},
                experType    			: {required       : ['경험자구분']},
                cnsltCn    				: {required       : ['상담내용']},
                vas    					: {required       : ['주관적 고통정도']},
                cnsltResult    			: {required       : ['상담결과']},
                centerCd    			: {required       : ['담당센터']},
			}
		});
	}
	
	$.saveProc = function(){
		if(!confirm("저장하시겠습니까?")) return;
		
		makeSnapshot(document.iForm, "cnsltCn");
		
		$("#iForm").ajaxForm({
			type: 'POST',
			url: "/ncts/rcept/cnslt/cnsltProcess.do",
			dataType: "json",
			success: function(result) {
				alert(result.msg);
				if(result.success == "success") $.searchAction();
			}
        });

        $("#iForm").submit();
		
	}
	
	$.searchAction = function(){
		with(document.sForm){
			action = baseInfo.lUrl;
			submit();
		}
	}
	
	$.fn.saveBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			if(!$("#iForm").valid()) {
				validator.focusInvalid();
				return false;
			}
			$.saveProc();	
		})
	}
	
	$.childRaioOnClickEvt = function(){
		
		$(".ncts15").on("change", function(){
			var $this = $(this);
			$(".offerTypeDetail01 option:eq(0)").prop("selected", "selected");
			$(".offerTypeDetail02 option:eq(0)").prop("selected", "selected");
			if($this.val()=='01'){
				//본인 선택시 정보제공자 대상자 동일
				$("#trgterNm").val($("#offerNm").val());
				$("#trgterAge").val($("#offerAge").val());
				$("input[name=trgterAge]").val($("input[name=offerAge]").val());
				$("#trgterAddr").val($("#offerAddr").val());
				$("#trgterTel").val($("#offerTel").val());
				$("#trgterHp").val($("#offerHp").val());
				
				$("#trgterGender").val($("#offerGender").val());
				$(".offerTypeDetail01").hide();
				$(".offerTypeDetail02").hide();
			}else if($this.val()=='02'){
				$(".offerTypeDetail01").show();
				$(".offerTypeDetail02").hide();
			}else if($this.val()=='04'){
				$(".offerTypeDetail01").hide();
				$(".offerTypeDetail02").show();
			}else{
				$(".offerTypeDetail01").hide();
				$(".offerTypeDetail02").hide();
			}
		})
		
		$(".ncts16").on("change", function(){
			var $this = $(this);
			var parentVal = $(".ncts15").val();
			if(parentVal != "02") {
				alert("가족 선택 시 사용가능합니다.");
				$(".ncts16 option:eq(0)").prop("selected", "selected");
			}
				
		})
		
		$(".ncts17").on("change", function(){
			var $this = $(this);
			var parentVal = $(".ncts15").val();
			if(parentVal != "04"){
				alert("기관종사자 선택 시 사용가능합니다.");
				$(".ncts17 option:eq(0)").prop("selected", "selected");
			} 
		})
		
		$(".ncts18").on("change", function(){
			var $this = $(this);
			$(".ncts19 option:eq(0)").prop("selected", "selected");
		})
		
		$(".ncts19").on("change", function(){
			var $this = $(this);
			var parentVal = $(".ncts18").val();
			if(parentVal != "01") {
				alert("대중매체 선택 시 사용가능합니다.");
				$(".ncts19 option:eq(0)").prop("selected", "selected");
			}
				
		})
		
		
		/* $(".ncts21").on("change", function(){
			$(".ncts24 option:eq(0)").prop("selected", "selected");
			$(".ncts25 option:eq(0)").prop("selected", "selected");
		}) */
		
		/* $(".ncts24").on("change", function(){
			var $this = $(this);
			var parentVal= $(".ncts21").val();
			if(parentVal != '02' && parentVal != '01'){
				alert("[상담종류] 트라우마 상담,트라우마 연구 참여 문의 선택 시 사용가능합니다.");
				$(".ncts24 option:eq(0)").prop("selected", "selected");
			}
			
			 if($(this).val() == "01"){
				$(".ncts25").parent().show();
				$(".ncts25 option:eq(0)").prop("selected", "selected");	
			}else{
				$(".ncts25").parent().hide();
			} 
			
		}) */
		
		/* $(".ncts25").on("change", function(){
			var $this = $(this);
			var parentVal = $(".ncts24").val();
			if(parentVal != "01") {
				alert("재난/사고트라우마 선택 시 사용가능합니다.");
				$(".ncts25 option:eq(0)").prop("selected", "selected");
			}
				
		}) */
	}
	
	$.fn.getBlurGapTime = function(){
		var _this = $(this);
		_this.on("blur",function(){
			
			var form = document.iForm;
			
			
			var oldYear = form.cnsltDe.value.substr(0,4);
			var oldMonth = form.cnsltDe.value.substr(4,2);
			var oldDay = form.cnsltDe.value.substr(6,2);
			var oldHour = leadingZeros(form.cnsltBeginTimeHour.value,2);
			var oldMinute = leadingZeros(form.cnsltBeginTimeMin.value);
			
			
			var newYear = form.cnsltEndDe.value.substr(0,4);
			var newMonth = form.cnsltEndDe.value.substr(4,2);
			var newDay = form.cnsltEndDe.value.substr(6,2);
			var newHour = leadingZeros(form.cnsltEndTimeHour.value);
			var newMinute = leadingZeros(form.cnsltEndTimeMin.value);
			
			
			if($.isNullStr(oldYear)) return ;
			if($.isNullStr(oldMonth)) return ;
			if($.isNullStr(oldDay)) return ;
			if($.isNullStr(oldHour)) return ;
			if($.isNullStr(oldMinute)) return ;
			
			if($.isNullStr(newYear)) return ;
			if($.isNullStr(newMonth)) return ;
			if($.isNullStr(newDay)) return ;
			if($.isNullStr(newHour)) return ;
			if($.isNullStr(newMinute)) return ;
			
			
			var oldDate = new Date(oldYear, oldMonth, oldDay, oldHour, oldMinute, "00");
			var newDate = new Date(newYear, newMonth, newDay, newHour, newMinute, "00");
			
			
			var gap = (newDate.getTime() - oldDate.getTime()) / 1000 / 60;
			
			if(gap < 0){
				alert("상담 일시 입력을 잘못하셨습니다.");
			}else{
				$("#gap").html(gap);	
			}
		})
	}
	
	
	$.initView = function(){
		$(".ncts25").parent().hide();
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#listBtn").goBackList($.searchAction);
		$.setValidation();
		$("#saveBtn").saveBtnOnClickEvt();
		$.childRaioOnClickEvt();
		$(".onlyNum").onlyNumber(2);
		$("[name=cnsltEndTimeMin]").getBlurGapTime();
		
		$(".addr").addrOpenPopup();
		
		$(".telChk").telChk();
		
		var offerType = "<c:out value='${result.OFFER_TYPE}'/>";
		$(".offerTypeDetail01").hide();
		$(".offerTypeDetail02").hide();
		if(offerType=='02') $(".offerTypeDetail01").show();
		if(offerType=='04') $(".offerTypeDetail02").show();
		$("#offerType").change(function(){$("#rqstdocPath").val($("#offerType").val());});
		$("#infoPath").change(function(){
			var $this = $(this);
			if($this.val()=='01') $(".infoPathDetail").show();
			else $(".infoPathDetail").hide();
		});
		
		$("[name=cnsltEndTimeMin]").blur();
		
	}
	
	$.initView(); 
	
})

function jusoCallBack(addrInfo){
	var $target = $("."+addrClass).closest("td").find("input[type='text']");
	$target.val(addrInfo.roadAddrPart1+" "+addrInfo.roadAddrPart2+" "+addrInfo.addrDetail+" "+addrInfo.zipNo);
}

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
				<input type="hidden" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1 }'/>" >
				<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>">
				<div class="fL wp50">
					<ul class="searchAreaBox">
					</ul>
				</div>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="form"     name="formType"/>
					<jsp:param value="1,2"     name="buttonYn"/>
				</jsp:include>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
                 
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content" style="border-top: 1.5px solid #243655;overflow: hidden;">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<form name="iForm" id="iForm" method="post" class="smart-form" enctype="multipart/form-data">
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
						<input type="hidden" id="cnsltCnSnapshot" name="cnsltCnSnapshot">
						<input type="hidden" id="cnsltSeq" name="cnsltSeq" value="<c:out value='${result.CNSLT_SEQ }'/>">
						<input type="hidden" id="registerNo" name="registerNo" value="<c:out value='${param.searchCondition1}'/>">
						<input type="hidden" id="cnsltManager" name="cnsltManager" value="<sec:authentication property="principal.userNm"/>">
						<input type="hidden" name="newGrre" id="newGrre"  value="<c:out value='${common2.newGrre }'/>">
						
						<table class="table table-bordered tb_type03"  style="margin-top: -16px;">
							<colgroup>
								<col width="160">  
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
								<col width="82">
							</colgroup>
							<tbody>
								<tr>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<th scope="row">담당센터 </th>
									<td colspan="18">
										<c:choose>
											<c:when test="${common.baseType[1].key() eq common.procType }">
												<input type="hidden" id="centerCd" name="centerCd" value="<c:out value='${result.CENTER_CD }'/>" >
												<c:out value="${result.CENTER_NM }" />
											</c:when>
											<c:otherwise>
												<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
													<label class="select col w150 mr5">
														<select id="centerCd" name="centerCd" tabindex="1">
															<option value="">선택</option>
															<c:forEach var="center" items="${centerList }" varStatus="idx">
																<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq result.CENTER_CD ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
															</c:forEach>
														</select> <i></i>
													</label>
												</sec:authorize>
												<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
													<input type="hidden" name="centerCd" value="<sec:authentication property="principal.centerId"/>" >
													<sec:authentication property="principal.centerNm"/>
												</sec:authorize>	
											</c:otherwise>
										</c:choose>
									</td>
								</tr>
								
								
								<tr>
									<th>접수번호</th>
									<td colspan="3">
										<label class="input w150 col">
											<input type="text" value="<c:out value='${result.REGISTER_NO }'/>" readonly="">
										</label>
									</td>
									<th colspan="2">상담일시*</th>
									<td colspan="10">
										<label class="checkbox ml5 mr0">
											<input type="checkbox" name="cnsltAbsence" value="Y" <c:out value="${result.CNSLT_ABSENCE eq 'Y' ? 'checked':''}"/>><i></i>대상자 부재
										</label>
										<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
											<input type="text" name="cnsltDe" value="<c:out value='${result.CNSLT_DE}'/>" class="date inputcal tt">
										</label>
										<label class="input w40 col">
											<input type="text" class="onlyNum hh"  class="part_time" maxlength="2" name="cnsltBeginTimeHour" value="<c:out value='${result.CNSLT_BEGIN_TIME_HOUR}'/>">
										</label>
										<label class="col ml5 mr5 mt7">:</label>
										<label class="input w40 col">
											<input type="text" class="onlyNum mm"  class="part_time" maxlength="2" name="cnsltBeginTimeMin" value="<c:out value='${result.CNSLT_BEGIN_TIME_MIN}'/>">
										</label>
										<span class="col ml5 mr5 mt7">~</span>
										
										<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
											<input type="text" name="cnsltEndDe" value="<c:out value='${result.CNSLT_END_DE}'/>" class="date inputcal tt">
										</label>
										<label class="input w40 col">
											<input type="text" class="onlyNum hh"  class="part_time" maxlength="2" name="cnsltEndTimeHour" value="<c:out value='${result.CNSLT_END_TIME_HOUR}'/>">
										</label> 
										<span class="col ml5 mr5 mt7">:</span>
										<label class="input w40 col">
											<input type="text" class="onlyNum mm"  class="part_time" maxlength="2" name="cnsltEndTimeMin" value="<c:out value='${result.CNSLT_END_TIME_MIN}'/>">
										</label>
										<span class="col mt7 mr5 ml6">(<span id="gap">00</span>)분 소요</span>
									</td>
									<th>상담자</th>
									<td><sec:authentication property="principal.userId"/></td>
									<td><sec:authentication property="principal.userNm"/></td>
								</tr>
								<%--
								<tr>
									<th>정보제공자/<br>본인여부*</th>
									<td colspan="18">
										<label class="select w150 col">
											
											<select id="offerType" name="offerType" disabled>
												<c:forEach var="cd" items="${codeMap.NCTS15 }">
													<option value="${cd.CODE }" ${registerDetail.OFFER_TYPE eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
												</c:forEach>
											</select><i></i>
										</label>
										<label class="select w150 col ml6">
											<select id="offerTypeDetail01" name="offerTypeDetail01" disabled>
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS16 }">
													<option value="${cd.CODE }" ${registerDetail.OFFER_TYPE_DETAIL_01 eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<th rowspan="4">정보제공자*</th>
									<th>성명</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" name="offerNm" value="${registerDetail.OFFER_NM}" readonly>
										</label>
									</td>
									<th>성별*</th>
									<td colspan="2">
										<label class="select w100 col">
											<select id="offerGender" name="offerGender" class="" disabled>
												<c:forEach var="cd" items="${codeMap.SYS02 }">
													<option value="${cd.CODE }" ${registerDetail.OFFER_GENDER eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<th rowspan="4" colspan="2">
										대상자*
									</th>
									<th>성명</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="trgterNm" class="form-control w100 fL" value="${registerDetail.TRGTER_NM}" readonly>
										</label>
									</td>
									<th>성별*</th>
									<td colspan="2">
										<label class="select w100 col">
											<select id="trgterGender" name="trgterGender" class="" disabled>
												<c:forEach var="cd" items="${codeMap.SYS02 }">
													<option value="${cd.CODE }" ${registerDetail.TRGTER_GENDER eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<th>전화</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="offerTel" value="${registerDetail.OFFER_TEL}" readonly>
										</label>
									</td>
									<th>연령*</th>
									<td colspan="2">
										<label class="input w60 col">
											<input type="text" name="offerAge" class=""  value="${registerDetail.OFFER_AGE}" maxlength="3" readonly>
										</label>
										<span class="col ml5 mr5 mt7">세</span>
									</td>
									<th>전화</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="trgterTel" value="${registerDetail.TRGTER_TEL}" readonly>
										</label>
									</td>
									<th>연령*</th>
									<td colspan="2">
										<label class="input w60 col">
											<input type="text" name="targetAge" class="" value="${registerDetail.TRGTER_AGE}" maxlength="3" readonly>
										</label>
										<span class="col ml5 mr5 mt7">세</span>
									</td>
								</tr>
								<tr>
									<th>HP</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="offerHp" value="${registerDetail.OFFER_HP}" readonly>
										</label>
									</td>
									<td colspan="3"></td>
									<th>HP</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="trgterHp" value="${registerDetail.TRGTER_HP}" readonly>
										</label>
									</td>
									<th>내/외국인</th>
									<td colspan="2">
										<label class="select w100 col">
											<select name="foreignerAt" class="">
												<c:forEach var="cd" items="${codeMap.NCTS76 }">
													<option value="${cd.CODE }" ${registerDetail.FOREIGNER_AT eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<th>주소</th>
									<td colspan="7">
										<label class="input col wp100">
											<input type="text" id="offerAddr" name="offerAddr" value="${registerDetail.OFFER_ADDR}" readonly>
										</label>
									</td>
									<th>주소</th>
									<td colspan="7">
										<label class="input col wp100">
											<input type="text" id="trgterAddr" name="trgterAddr" value="${registerDetail.TRGTER_ADDR}" readonly>
										</label>
									</td>
								</tr>
								<tr>
									<th>정보취득경로*</th>
									<td colspan="8">
										<label class="select w200 col">
											<select name="" class="" disabled>
												<c:forEach var="cd" items="${codeMap.NCTS18 }">
													<option value="${cd.CODE }" ${registerDetail.INFO_PATH eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
												</c:forEach>
											</select><i></i>
										</label>
										<c:if test="${registerDetail.INFO_PATH eq '01'}">
											<label class="select w200 col ml6">
												<select name="" class=""disabled>
													<c:forEach var="cd" items="${codeMap.NCTS19 }">
														<option value="${cd.CODE }" ${registerDetail.INFO_PATH_DETAIL eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
													</c:forEach>
												</select><i></i>
											</label>
										</c:if>
									</td>
									<th colspan="2">의뢰경로*</th>
									<td colspan="8">
										<label class="select w150 col">
											<select name="" class="" disabled>
												<c:forEach var="cd" items="${codeMap.NCTS20 }">
													<option value="${cd.CODE }" ${registerDetail.RQSTDOC_PATH eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								
								 --%>
								
								
								
								<tr>
									<th>정보제공자/<br>본인여부*</th>
									<td colspan="18">
										<label class="select w150 col">
											
											<select id="offerType" name="offerType" class="ncts15" tabindex="2">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS15 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.OFFER_TYPE eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
										<label class="select w150 col ml6">
											<select id="offerTypeDetail01" name="offerTypeDetail01" class="offerTypeDetail01" tabindex="2">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS16 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.OFFER_TYPE_DETAIL_01 eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i class="offerTypeDetail01"></i>
											
											<select id="offerTypeDetail02" name="offerTypeDetail02" class="offerTypeDetail02" tabindex="2">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS17 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.OFFER_TYPE_DETAIL_02 eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i class="offerTypeDetail02"></i>
										</label>
									</td>
								</tr>
								<tr>
									<th rowspan="4">정보제공자*</th>
									<th>성명</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" name="offerNm" id="offerNm" value="<c:out value='${result.OFFER_NM}'/>" tabindex="3">
										</label>
									</td>
									<th>성별*</th>
									<td colspan="2">
										<label class="select w100 col">
											<select id="offerGender" id="offerGender" name="offerGender" class="" tabindex="4">
												<c:forEach var="cd" items="${codeMap.SYS02 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.OFFER_GENDER eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<th rowspan="4" colspan="2">
										대상자*
									</th>
									<th>성명</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="trgterNm" name="trgterNm" class="form-control w100 fL" value="<c:out value='${result.TRGTER_NM}'/>" tabindex="10">
										</label>
									</td>
									<th>성별*</th>
									<td colspan="2">
										<label class="select w100 col">
											<select id="trgterGender" name="trgterGender" class="" tabindex="11">
												<c:forEach var="cd" items="${codeMap.SYS02 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.TRGTER_GENDER eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<th>전화</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="offerTel" name="offerTel" value="<c:out value='${result.OFFER_TEL}'/>" tabindex="5">
										</label>
									</td>
									<th>연령*</th>
									<td colspan="2">
										<label class="input w60 col">
											<input type="text" name="offerAge" id="offerAge" class="onlyNum"  value="<c:out value='${result.OFFER_AGE}'/>" maxlength="3" tabindex="6">
										</label>
										<span class="col ml5 mr5 mt7">세</span>
									</td>
									<th>전화</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="trgterTel" name="trgterTel" value="<c:out value='${result.TRGTER_TEL}'/>" tabindex="12">
										</label>
									</td>
									<th>연령*</th>
									<td colspan="2">
										<label class="input w60 col">
											<input type="text" id="trgterAge" name="trgterAge" class="onlyNum" value="<c:out value='${result.TRGTER_AGE}'/>" maxlength="3" tabindex="13">
										</label>
										<span class="col ml5 mr5 mt7">세</span>
									</td>
								</tr>
								<tr>
									<th>HP</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="offerHp" name="offerHp" value="<c:out value='${result.OFFER_HP}'/>" tabindex="7">
										</label>
									</td>
									<td colspan="3"></td>
									<th>HP</th>
									<td colspan="4">
										<label class="input wp100 col">
											<input type="text" id="trgterHp" name="trgterHp" value="<c:out value='${result.TRGTER_HP}'/>" tabindex="14">
										</label>
									</td>
									<th>내/외국인</th>
									<td colspan="2">
										<label class="select w100 col">
											<select id="foreignerAt" name="foreignerAt" class="" tabindex="15">
												<c:forEach var="cd" items="${codeMap.NCTS76 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.FOREIGNER_AT eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<th>주소</th>
									<td colspan="7">
										<label class="input col" style="width: calc(100% - 200px);">
											<input type="text" id="offerAddr" name="offerAddr" id="offerAddr" value="<c:out value='${result.OFFER_ADDR}'/>" tabindex="8">
										</label>
										<label class="input col ml5">
											<button class="btn btn-primary addr addr1" type="button" tabindex="9"><i class="fa fa-search"></i> 주소검색</button>
										</label>
									</td>
									<th>주소</th>
									<td colspan="7">
										<label class="input col" style="width: calc(100% - 200px);">
											<input type="text" id="trgterAddr" name="trgterAddr" id="trgterAddr" value="<c:out value='${result.TRGTER_ADDR}'/>" tabindex="16">
										</label>
										<label class="input col ml5">
											<button class="btn btn-primary addr addr2" type="button" tabindex="17"><i class="fa fa-search"></i> 주소검색</button>
										</label>
									</td>
								</tr>
								<tr>
									<th>정보취득경로*</th>
									<td colspan="8">
										<label class="select w200 col">
											<select name="infoPath" id="infoPath" class="ncts18" tabindex="18">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS18 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.INFO_PATH eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
										<label class="select w200 col ml6 infoPathDetail" style="display:none;">
											<select id="infoPathDetail" name="infoPathDetail" class="ncts19" tabindex="19">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS19 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.INFO_PATH_DETAIL eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<th colspan="2">의뢰경로*</th>
									<td colspan="8">
										<label class="select w150 col">
											<select id="rqstdocPath" name="rqstdocPath" class="ncts20" tabindex="20">
												<c:forEach var="cd" items="${codeMap.NCTS20 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.RQSTDOC_PATH eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								
								
								<tr>
									<th>상담 종류*</th>
									<td colspan="8">
										<label class="select w200 col">
											<select id="cnsltKind" name="cnsltKind" class="ncts21">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS21 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.CNSLT_KIND eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<th colspan="2">상담유형*</th>
									<td colspan="3">
										<label class="select w150 col">
											<select name="cnsltType" class="">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS22 }">
	           										<c:if test="${cd.CODE ne '06' and cd.CODE ne '07' }">
														<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.CNSLT_TYPE eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
													</c:if>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<th colspan="2">상담이력*</th>
									<td colspan="3">
										<label class="select w200 col">
											<select name="cnsltHist" class="">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS23 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.CNSLT_HIST eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<th>트라우마 종류</th>
									<td colspan="8">
										<label class="select w200 col">
											<select name="trmaType" class="ncts24">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS24 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.TRMA_TYPE eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
										<%-- <label class="select w200 col ml6">
											<select name="trmaTypeDetail" class="ncts25">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS25 }">
													<option value="${cd.CODE }" ${result.TRMA_TYPE_DETAIL eq cd.CODE ? 'selected="selected"':''}>${cd.CODE_NM }</option>
												</c:forEach>
											</select><i></i>
										</label> --%>
									</td>
									<th colspan="2">경험자 구분*</th>
									<td colspan="8">
										<label class="select w150 col mr10">
											<select name="experType" class="">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS26 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.EXPER_TYPE eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
										<%-- <div class="inline-group col">
											<label class="checkbox">
												<input type="checkbox" id="experTypeDetail" name="experTypeDetail" value="Y" ${result.EXPER_TYPE_DETAIL eq 'Y' ? 'checked="checked"':''}><i></i>유가족
											</label>
										</div> --%>
									</td>
								</tr>
								<tr>
									<th>상담내용*</th>
									<td colspan="18">
										<textarea id="cnsltCn" class="part_long board_contents" style="width: 100%; min-width: 100%;"><c:out value="${result.CNSLT_CN }"/></textarea>
									</td>
								</tr>
								<tr>
									<th>주관적 고통정도*</th>
									<td colspan="8">
										<label class="input w60 col">
											<input type="text" id="vas" name="vas" class="onlyNum" value="<c:out value='${result.VAS}'/>" maxlength="2">
										</label>
										<span class="col ml5 mr5 mt7">점</span>
										<span class="col ml6 mr5 mt7">(0~10점)</span>
									</td>
									<th colspan="2">상담 결과*</th>
									<td colspan="8">
										<label class="select w200 col ml6">
											<select name="cnsltResult" class="">
												<option value="">선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS27 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.CNSLT_RESULT eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
							</tbody>
						</table>
					</form>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->
</div>
<!-- END MAIN CONTENT -->
