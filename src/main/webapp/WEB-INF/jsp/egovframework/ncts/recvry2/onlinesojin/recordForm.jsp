<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
	.border_none { border: none !important; }
	.mr50 {margin-right: 50px;}
</style>
<script type="text/javascript">

$(function(){
	
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y"? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
			pop01: "/ncts/recvry2/onlinesojin/progrmListPopup.do",
	}
	
	$.saveProc = function(){
		var isTrue = true;
		$(".essntl").each(function(){
			var $this = $(this);
			var title = $this.data("title");
			var maxlength = $this.attr("maxlength");
			
			if($this.hasClass("inputcal")) $this = $this.next();
			
			
			if($this.val().replaceAll(" ", "") == '') {
				if($this.attr("disabled") != "disabled"){
					alert(title + "을(를) 입력해주세요.");
					$this.focus();
					isTrue = false;
					return false;
				}
			}
			else if(($this.hasClass("hh") || $this.hasClass("mm")) && maxlength != $this.val().length) {
				alert(title + "은 " + maxlength + "자리로 구성되어야 합니다.");
				$this.focus();
				isTrue = false;
				return false;
			}
		})
		
		if(isTrue) {
			if(!confirm("저장하시겠습니까?")) return;
			
			$("#iForm").ajaxForm({
				type: 'POST',
				url: "/ncts/recvry2/onlinesojin/recordProcess.do",
				dataType: "json",
				success: function(result) {
					alert(result.msg);
					if(result.success == "success") location.replace(baseInfo.lUrl);	
				}
	        });
	
	        $("#iForm").submit();
		}
	}
	
	$.searchAction = function(){
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
			target = "";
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
		$("#progrmNm").val(obj.progrmNm);
		$("#progrmSeq").val(obj.progrmSeq);
		$("#realFrstUserNm").val(obj.realFrstUserNm);
		$("#frstRegistPnttm").val(obj.frstRegistPnttm);
		$("#lastUpdtPnttm").val(obj.lastUpdtPnttm);
		
		$.getProgrmApplcntList(baseInfo.insertKey);
		
	}
	
	$.getProgrmApplcntList = function(procType){
		$.ajax({
			type			: "POST",
			url				: "/ncts/recvry2/onlinesojin/selectRecvry2OnlineSojinRecordApplcntList.do",
			data			: {
								currentProgrmSeq : $("#currentProgrmSeq").val(),
								progrmSeq : $("#progrmSeq").val(),
								recordSeq : $("#recordSeq").val(),
								"procType" : procType,
								"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType		: 'json',
			success			: function(data) {
				var rslist = data.rslist;
				var resultApplcnt = data.resultApplcnt;
				
				console.log(data);
				
				// id를 기준으로 객체 병합하기
				if(resultApplcnt.length > 0){	//수정화면
					const mergedList = rslist.map(function(item1) {
						const item2 = resultApplcnt.find(function(item) {return item.APPLCNT_SEQ === item1.APPLCNT_SEQ});
					  	if (item2) {
// 					    	return { ...item1, ...item2 };
							return Object.assign(item1, item2);
					  	}
					});
					data['mergedList'] = mergedList;
				}else{
					data['mergedList'] = rslist;
				}
				$("#applcntTable").handlerbarsCompile($("#applcnt-template"), data);
			}
		});	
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
	
	
	
	$.fn.selectEmcOnChangeEvt = function(){
		$(this).on("change", function(){
			var $this = $(this);
			var $recordEmcDetail = $this.parent().parent().find("input[type=text]");
			if($this.val() == "03"){
				$recordEmcDetail.prop("readonly", false);
			}else{
				$recordEmcDetail.val("");
				$recordEmcDetail.prop("readonly", true);
			}
		})
	}
	
	$.fn.mntrngBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			if($this.val() == "N"){
				$("input[name=recordMntrngAt]:first").prop("checked", true);
				$("input[name=recordMntrngAt]").prop("disabled", false);
				$("#recordCntcAgency").prop("readonly", false);
				$("#recordCntcManager").prop("readonly", false);
			}else{
				$("input[name=recordMntrngAt]").val("");
				$("#recordCntcAgency").val("");
				$("#recordCntcManager").val("");
				$("input[name=recordMntrngAt]").prop("checked", false);
				$("input[name=recordMntrngAt]").prop("disabled", true);
				$("#recordCntcAgency").prop("readonly", true);
				$("#recordCntcManager").prop("readonly", true);
			}
		})
	}
	
	$.initView = function(){
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#listBtn").goBackList($.searchAction);
		$("#recordEmc1, #recordEmc2").selectEmcOnChangeEvt();
		$("input[name=recordContinuAt]").mntrngBtnOnClickEvt();
		$("#progrmSearchBtn").progrmSearchBtnOnClickEvt();
		$("#saveBtn").saveBtnOnClickEvt();
		$(".onlyNum").onlyNumber(2);

		$(document).on("change", "#recordLargeCd", function(){
			$.getMiddleCodeList($(this));
		});
		
		var procType = "${common.procType}";
		if(procType == baseInfo.updateKey){
			$.getProgrmApplcntList(baseInfo.updateKey);
		}
		
		$(document).on("change", ".recordAtndncStat", function(){
			var idx = $(this).data("idx");
			var $recordAtndncStatDetail = $("input[name='recordApplcntList["+idx+"].recordAtndncStatDetail']");
			
			var code = $(this).val();
			if(code == '02'){
				$recordAtndncStatDetail.addClass("essntl");
				$recordAtndncStatDetail.removeAttr("disabled");
			}else{
				$recordAtndncStatDetail.removeClass("essntl");
				$recordAtndncStatDetail.val("");
				$recordAtndncStatDetail.attr("disabled", true);
			}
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
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<form name="iForm" id="iForm" method="post" class="smart-form" enctype="multipart/form-data">
			<input type="hidden" id="currentProgrmSeq" name="currentProgrmSeq" value="<c:out value='${progrmResult.PROGRM_SEQ}'/>" />
			<input type="hidden" id="recordSeq" name="recordSeq" value="<c:out value='${result.RECORD_SEQ}'/>" />
			<input type="hidden" name="atchFileId" value='<c:out value="${result.ATCH_FILE_ID }"/>'>
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
					<table class="table table-bordered tb_type03 registerList" data-num="0">
						<colgroup>
							<col width="16.66%">
							<col width="16.66%">
							<col width="16.66%">
							<col width="16.66%">
							<col width="16.66%">
							<col width="16.66%">
						</colgroup>
						<tbody>
							<tr>
								<th>프로그램방식</th>
								<td>
									<div class="inline-group col devProgressStat1">
										<label class="radio w50">
											<input type="radio" name="progrmType" value="1" <c:out value="${result.PROGRM_TYPE eq '1' ? 'checked=checked' : ''}"/> checked="checked"><i></i>개인
										</label>
										<label class="radio w50">
											<input type="radio" name="progrmType" value="2" <c:out value="${result.PROGRM_TYPE eq '2' ? 'checked=checked' : ''}"/>><i></i>집단
										</label>
									</div>
								</td>
								<th>프로그램명</th>
								<td>
									<label class="input w150 col">
										<input type="text" id="progrmNm" name="progrmNm" class="essntl" readonly="readonly" value="<c:out value='${progrmResult.PROGRM_NM }'/>" data-title="프로그램명">
									</label>
									<button class="btn btn-default" type="button" id="progrmSearchBtn">
										<i class="fa fa-search" title="조회"></i>
									</button>
								</td>
								<th>프로그램 코드</th>
								<td>
									<label class="input w200">
										<input type="text" id="progrmSeq" name="progrmSeq" readonly="readonly" value="<c:out value='${progrmResult.PROGRM_SEQ }'/>">
									</label>
								</td>
							</tr>
							<tr>
								<th>작성자</th>
								<td>
									<label class="input w200">
										<input type="text" id="realFrstUserNm" name="realFrstUserNm" readonly="readonly" value="<c:out value='${progrmResult.REAL_FRST_USER_NM }'/>">
									</label>
								</td>
								<th>최초기록일</th>
								<td>
									<label class="input w200">
										<input type="text" id="frstRegistPnttm" name="frstRegistPnttm" readonly="readonly" value="<c:out value='${progrmResult.FRST_REGIST_PNTTM }'/>">
									</label>
								</td>
								<th>최종기록일</th>
								<td>
									<label class="input w200">
										<input type="text" id="lastUpdtPnttm" name="lastUpdtPnttm" readonly="readonly" value="<c:out value='${progrmResult.LAST_UPDT_PNTTM }'/>">
									</label>
								</td>
							</tr>
							<tr>
								<th>일시(직접입력)</th>
								<td>
									<span class="smart-form dInblock">
			                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
			                                <input type="text" class="date inputcal essntl" name="recordStartDe" value="<c:out value='${result.RECORD_START_DE }'/>" data-title="시작일시(일)"/>
			                            </label>
			                        </span>
			                        <span class="smart-form dInblock">
									    <label class="input w50">
			                                <input type="text" name="recordStartHh" value="<c:out value='${result.RECORD_START_HH}'/>" class="onlyNum hh essntl" maxlength="2"  data-title="시작일시(시)"/>
			                            </label>
									</span>
									<span class="dInblock mt7">
			                            <label>:</label>
			                        </span>
			                        <span class="smart-form dInblock">
									    <label class="input w50">
			                                <input type="text" name="recordStartMm" value="<c:out value='${result.RECORD_START_MM }'/>" class="onlyNum mm essntl" maxlength="2"  data-title="시작일시(분)"/>
			                            </label>
									</span>
			                        <span class="mt7">
			                            <label class="label" style="text-align: center;">~</label>
			                        </span>
			                        <span class="smart-form dInblock">
			                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
			                                <input type="text" class="date inputcal essntl" name="recordEndDe" value="<c:out value='${result.RECORD_END_DE }'/>" data-title="종료일시(일)"/>
			                            </label>
			                        </span>
			                        <span class="smart-form dInblock">
									    <label class="input w50">
			                                <input type="text" name="recordEndHh" value="<c:out value='${result.RECORD_END_HH }'/>" class="onlyNum hh essntl" maxlength="2" data-title="종료일시(시)"/>
			                            </label>
									</span>
									<span class="dInblock mt7">
			                            <label>:</label>
			                        </span>
			                        <span class="smart-form dInblock">
									    <label class="input w50">
			                                <input type="text" name="recordEndMm" value="<c:out value='${result.RECORD_END_MM }'/>" class="onlyNum mm essntl" maxlength="2" data-title="종료일시(분)"/>
			                            </label>
									</span>
								</td>
								<th>대분류</th>
								<td>
									<label class="select col w150 mr5">
										<select id="recordLargeCd" name="recordLargeCd" class="firstGubun essntl" data-title="대분류">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.NCTS119 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.RECORD_LARGE_CD ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
								</td>
								<th>중분류</th>
								<td>
									<label class="select col w150 mr5">
										<select id="recordMiddleCd" name="recordMiddleCd" class="firstGubun essntl" data-title="중분류">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.NCTS120 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.RECORD_MIDDLE_CD ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
								</td>
							</tr>
							<tr>
								<th>유형</th>
								<td>
									<label class="select col w150 mr5">
										<select id="recordTypeCd" name="recordTypeCd" class="firstGubun essntl" data-title="유형">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.NCTS121 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.RECORD_TYPE_CD ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
								</td>
								<th>장소</th>
								<td colspan="3">
									<label class="input w400">
										<input type="text" id="recordPlace" name="recordPlace" class="firstGubun essntl" value="<c:out value='${result.RECORD_PLACE }'/>" data-title="장소">
									</label>
								</td>
							</tr>
							<tr>
								<th>1진행자 구분</th>
								<td>
									<label class="select col w120 mr5">
										<select id="recordEmc1" name="recordEmc1" class="firstGubun essntl" data-title="1진행자 구분">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.NCTS122 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.RECORD_EMC1 ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
									<label class="input dInblock  w120">
										<input type="text" id="recordEmcDetail1" name="recordEmcDetail1" value="<c:out value='${result.RECORD_EMC_DETAIL1 }'/>" <c:out value="${result.RECORD_EMC1 eq '03' ? '' : 'readonly=readonly'}"/> >
									</label>
								</td>
								<th>1진행자 성명</th>
								<td colspan="3">
									<label class="input w150">
										<input type="text" id="recordEmcNm1" name="recordEmcNm1" class="essntl" value="<c:out value='${result.RECORD_EMC_NM1 }'/>" data-title="1진행자 성명">
									</label>
								</td>
							</tr>
							<tr>
								<th>2진행자 구분</th>
								<td>
									<label class="select col w120 mr5">
										<select id="recordEmc2" name="recordEmc2" class="firstGubun essntl" data-title="2진행자 구분">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.NCTS122 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.RECORD_EMC2 ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
									<label class="input dInblock  w120">
										<input type="text" id="recordEmcDetail2" name="recordEmcDetail2" value="<c:out value='${result.RECORD_EMC_DETAIL2 }'/>" <c:out value="${result.RECORD_EMC2 eq '03' ? '' : 'readonly=readonly'}"/> >
									</label>
								</td>
								<th>2진행자 성명</th>
								<td colspan="3">
									<label class="input w150">
										<input type="text" id="recordEmcNm2" name="recordEmcNm2" class="essntl" value="<c:out value='${result.RECORD_EMC_NM2 }'/>" data-title="2진행자 성명">
									</label>
								</td>
							</tr>
							<tr>
								<th>주요내용</th>
								<td colspan="5">
									<textarea cols="29" rows="5" id="recordCn" name="recordCn" class="part_long board_contents essntl" style="width: 100%; min-width: 100%; border:1px solid #BDBDBD;" data-title="주요내용"><c:out value="${result.RECORD_CN }"/></textarea>
								</td>
							</tr>
						</tbody>
					</table>
				</article>
			</div>
			<div class="fs15 ml10 mt10">
				- 결과 및  추후내용
			</div>
			<div class="row" style="margin-top: 10px;">
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type03 registerList" data-num="0">
						<colgroup>
							<col width="16.66%">
							<col width="16.66%">
							<col width="16.66%">
							<col width="16.66%">
							<col width="16.66%">
							<col width="16.66%">
						</colgroup>
						<tbody>
							<tr>
								<th>지속여부</th>
								<td colspan="5">
									<div class="inline-group col devProgressStat1">
										<label class="radio w50">
											<input type="radio" name="recordContinuAt" value="Y" <c:out value="${result.RECORD_CONTINU_AT eq 'Y' ? 'checked=checked' : ''}"/> checked="checked"><i></i>예
										</label>
										<label class="radio w50">
											<input type="radio" name="recordContinuAt" value="N" <c:out value="${result.RECORD_CONTINU_AT eq 'N' ? 'checked=checked' : ''}"/>><i></i>아니오
										</label>
									</div>
								</td>
							</tr>
							<tr>
								<th>모니터링 동의 여부</th>
								<td>
									<div class="inline-group col devProgressStat1">
										<label class="radio w50">
											<input type="radio" name="recordMntrngAt" value="Y" <c:out value="${result.RECORD_MNTRNG_AT eq 'Y' ? 'checked=checked' : ''}"/> disabled="disabled"><i></i>예
										</label>
										<label class="radio w50">
											<input type="radio" name="recordMntrngAt" value="N" <c:out value="${result.RECORD_MNTRNG_AT eq 'N' ? 'checked=checked' : ''}"/> disabled="disabled"><i></i>아니오
										</label>
									</div>
								</td>
								<th>연계 기관명</th>
								<td>
									<label class="input w200">
										<input type="text" id="recordCntcAgency" name="recordCntcAgency" value="<c:out value='${result.RECORD_CNTC_AGENCY}'/>" <c:out value="${result.RECORD_MNTRNG_AT eq 'N' ? 'readonly=readonly' : ''}"/> readonly="readonly">
									</label>
								</td>
								<th>연계 담당자</th>
								<td>
									<label class="input w200">
										<input type="text" id="recordCntcManager" name="recordCntcManager" value="<c:out value='${result.RECORD_CNTC_MANAGER}'/>" <c:out value="${result.RECORD_MNTRNG_AT eq 'N' ? 'readonly=readonly' : ''}"/> readonly="readonly">
									</label>
								</td>
							</tr>
							<tr>
								<th>종결구분</th>
								<td colspan="5">
									<label class="select col w120 mr5">
										<select id="recordClosingType" name="recordClosingType" class="firstGubun">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.NCTS123 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.RECORD_CLOSING_TYPE ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
								</td>
							</tr>
							<tr>
								<th>별첨내용</th>
								<td colspan="5">
									<c:out value="${markup}" escapeXml="false"/>
								</td>
							</tr>
						</tbody>
					</table>
				</article>
			</div>
			<div class="fs15 ml10 mt10">
				- 프로그램 참여자
			</div>
			<div class="row" style="margin-top: 10px;">
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="5%">
							<col width="15%">
							<col width="5%">
							<col width="10%">
							<col width="15%">
							<col width="10%">
							<col width="10%">
							<col width="10%">
							<col width="10%">
							<col width="10%">
						</colgroup>
						<thead>
							<tr>
								<th>이름</th>
								<th>재난명</th>
								<th>직종분류</th>
								<th>참석 구분</th>
								<th>불참여부사유</th>
								<th>의료기기</th>
								<th>VAS</th>
								<th>CGI-S</th>
								<th>마음건강검사(D-Mhis)</th>
								<th>개별특성</th>
							</tr>
						</thead>
						<tbody id="applcntTable">							
							
						</tbody>
					</table>
				</article>
			</div>
			</form>
		</div>
	</section>
	<!-- widget grid end -->
</div>
<!-- END MAIN CONTENT -->
		<div>
	<div class="popLayer" id="registerRelPop">
		<div class="popWrap">
			<p>
		  		<img src="/images/대상자 구분 기준.png" alt="대상자구분기준" style="width:100%">
			</p>
			<div class="fR mt5 mb5">
				<button class="btn btn-primary ml2" id="cancelBtn" type="button">
				    <i class="fa fa-edit" title="닫기"></i>닫기
				</button>
			</div>
		</div>
	</div>
</div>	

<script id="applcnt-template" type="text/x-handlebars-template">
{{#each mergedList}}
	<tr>
		<td class="invisible"><input type="hidden" name="recordApplcntList[{{@index}}].recordApplcntSeq" value="{{RECORD_APPLCNT_SEQ}}"></td>
		<td class="invisible"><input type="hidden" name="recordApplcntList[{{@index}}].applcntSeq" value="{{APPLCNT_SEQ}}"></td>
		<td>
			<label class="input w100">
				<input type="text" name="applcntNm" readonly="readonly" value="{{APPLCNT_NM}}">
			</label>
		</td>
		<td>
			<label class="input w200">
				<input type="text" name="distNm" readonly="readonly" value="{{APPLCNT_CNTRMSR_MSFRTN}}">
			</label>
		</td>
		<td>
			<label class="input w100">
				<input type="text" name="applcntJob" readonly="readonly" value="{{APPLCNT_JOB}}">
			</label>
		</td>
		<td>
			<label class="select col w100 mr5">
				<select name="recordApplcntList[{{@index}}].recordAtndncStat" class="recordAtndncStat essntl" data-title="참석 구분" data-idx="{{@index}}">
					<option value="">선택</option>
					<c:forEach var="cd" items="${codeMap.NCTS125 }">
						<option value="<c:out value='${cd.CODE}'/>" {{#ifeq RECORD_ATNDNC_STAT "<c:out value='${cd.CODE}'/>"}}selected="selected"{{/ifeq}}><c:out value="${cd.CODE_NM }"/></option>
					</c:forEach>
				</select> <i></i>
			</label>
		</td>
		<td>
			<label class="input w200 recordAtndncStatDetail">
				<input type="text" name="recordApplcntList[{{@index}}].recordAtndncStatDetail" class="essntl" value="{{RECORD_ATNDNC_STAT_DETAIL}}" data-title="불참여부사유" {{#ifnoteq RECORD_ATNDNC_STAT "02"}}disabled{{/ifnoteq}}>
			</label>
		</td>
		<td>
			<label class="select col w100 mr5">
				<select name="recordApplcntList[{{@index}}].recordMedicalEquipment" class="firstGubun essntl" data-title="의료기기">
					<option value="">선택</option>
					<c:forEach var="cd" items="${codeMap.NCTS126 }">
						<option value="<c:out value='${cd.CODE}'/>" {{#ifeq RECORD_MEDICAL_EQUIPMENT "<c:out value='${cd.CODE}'/>"}}selected="selected"{{/ifeq}}><c:out value="${cd.CODE_NM }"/></option>
					</c:forEach>
				</select> <i></i>
			</label>
		</td>
		<td>
			<label class="select col w100 mr5">
				<select name="recordApplcntList[{{@index}}].recordVas" class="firstGubun essntl" data-title="VAS">
					<option value="">선택</option>
					<c:forEach var="cd" items="${codeMap.NCTS127 }">
						<option value="<c:out value='${cd.CODE}'/>" {{#ifeq RECORD_VAS "<c:out value='${cd.CODE}'/>"}}selected="selected"{{/ifeq}}><c:out value="${cd.CODE_NM }"/></option>
					</c:forEach>
				</select> <i></i>
			</label>
		</td>
		<td>
			<label class="select col w100 mr5">
				<select name="recordApplcntList[{{@index}}].recordCgis" class="firstGubun essntl" data-title="CGI-S">
					<option value="">선택</option>
					<c:forEach var="cd" items="${codeMap.NCTS128 }">
						<option value="<c:out value='${cd.CODE}'/>" {{#ifeq RECORD_CGIS "<c:out value='${cd.CODE}'/>"}}selected="selected"{{/ifeq}}><c:out value="${cd.CODE_NM }"/></option>
					</c:forEach>
				</select> <i></i>
			</label>
		</td>
		<td>
			<label class="select col w100 mr5">
				<select name="recordApplcntList[{{@index}}].recordDmhisStat" class="firstGubun essntl" data-title="마음건강검사(D-Mhis)">
					<option value="">선택</option>
					<c:forEach var="cd" items="${codeMap.NCTS129 }">
						<option value="<c:out value='${cd.CODE}'/>" {{#ifeq RECORD_DMHIS_STAT "<c:out value='${cd.CODE}'/>"}}selected="selected"{{/ifeq}}><c:out value="${cd.CODE_NM }"/></option>
					</c:forEach>
				</select> <i></i>
			</label>
		</td>
		<td>
			<label class="input w150">
				<input type="text" name="recordApplcntList[{{@index}}].recordIndvdEval" class="essntl" value="{{RECORD_INDVD_EVAL}}" data-title="개별특성">
			</label>
		</td>
	</tr>
{{/each}}
</script>
