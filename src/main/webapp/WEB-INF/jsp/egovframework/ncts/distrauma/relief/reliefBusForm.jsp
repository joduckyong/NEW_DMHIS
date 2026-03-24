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
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
			pop01: "/ncts/distrauma/dist/common/distListPopup01.do",
	}
	
	$.saveProc = function(){
		var isTrue = true;
		$(".essntl").each(function(){
			var $this = $(this);
			var title = $this.data("title");
			var maxlength = $this.attr("maxlength");
			
			if($this.hasClass("inputcal")) $this = $this.next();
			
			
			if($this.val().replaceAll(" ", "") == '') {
				alert(title + "을(를) 입력해주세요.");
				$this.focus();
				isTrue = false;
				return false;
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
				url: "/ncts/distrauma/relief/reliefBusProcess.do",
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

	$.fn.distSearchBtnOnClickEvt = function(){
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
	
	$.popDistSeqChange = function(obj){
		$("#distNm").val(obj.distNm);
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
	
	$.getMinorClassCodeList = function(obj){
		$.ajax({
			type			: "POST",
			url				: "/ncts/distrauma/relief/reliefSelMinorClassCode.do",
			data			: {
								majorClassCd : $(obj).find("option:selected").val(),
								"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType		: 'json',
			success			: function(data) {
				var $combo = $("#minorClassCd");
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
	
// 	$.fn.textInputKeyup = function(){
// 		var _this = $(this);
// 		_this.on("input", function(){
// 			var $this = $(this);
// 			var type=$(this).data('type');
// 			var regexp = /^[0-9]*$/
// 			if( !regexp.test($this.val()) ) {
// 				alert("숫자만 입력해주세요.")
// 				$this.val("");
// 				return false;
// 			}
// 		})
// 	}
	
	$.initView = function(){
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#listBtn").goBackList($.searchAction);
// 		$("#recordEmc1, #recordEmc2").selectEmcOnChangeEvt();
// 		$("input[name=recordContinuAt]").mntrngBtnOnClickEvt();
// 		$("#progrmSearchBtn").progrmSearchBtnOnClickEvt();
		$("#saveBtn").saveBtnOnClickEvt();
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$(".onlyNum").onlyNumber(2);
		$(".onlyNum10").onlyNumber(10);
		
		$(document).on("change", "#majorClassCd", function(){
			var code = $(this).val();
			$.getMinorClassCodeList($(this));
			
			if(code == '01'){
				$("#distNm").addClass("essntl");
				$("#distNm, #distSearchBtn").removeAttr("disabled");
			}else{
				$("#distNm").removeClass("essntl");
				$("#distNm").val("");
				$("#distNm, #distSearchBtn").attr("disabled", true);
			}
		});
		
		$(document).on("propertychange change keyup paste input", "#servCoun, #servStress, #servEtc", function(){
			var servCoun = Number($("#servCoun").val());
			var servStress = Number($("#servStress").val());
			var servEtc = Number($("#servEtc").val());
			var servTotalPrtcpnt = servCoun + servStress + servEtc;
			$("#servTotalPrtcpnt").val(servTotalPrtcpnt);
			
			var infoSubtotal = Number($("#infoSubtotal").val());
			var total = servTotalPrtcpnt + infoSubtotal
			$("#total").val(total);
			
		});
		
		$(document).on("propertychange change keyup paste input", "#infoPrint, #infoPromotion", function(){
			var infoPrint = Number($("#infoPrint").val());
			var infoPromotion = Number($("#infoPromotion").val());
			var infoSubtotal = infoPrint + infoPromotion;
			$("#infoSubtotal").val(infoSubtotal);
			
			var servTotalPrtcpnt = Number($("#servTotalPrtcpnt").val());
			var total = servTotalPrtcpnt + infoSubtotal
			$("#total").val(total);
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
			<input type="hidden" id="reliefSeq" name="reliefSeq" value="<c:out value='${result.RELIEF_SEQ}'/>">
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
								<th>대분류</th>
								<td>
									<label class="select col w150 mr5">
										<select id="majorClassCd" name="majorClassCd" class="firstGubun essntl" data-title="대분류">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.NCTS133 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.MAJOR_CLASS_CD ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
								</td>
								<th>재난명</th>
								<td>
									<label class="input w150 col">
										<input type="text" id="distNm" name="distNm" value="<c:out value='${result.DIST_NM }'/>" data-title="재난명" <c:out value="${'01' eq result.MAJOR_CLASS_CD ? '' : 'disabled'}"/> >
									</label>
									<button class="btn btn-default" type="button" id="distSearchBtn" <c:out value="${'01' eq result.MAJOR_CLASS_CD ? '' : 'disabled'}"/>>
										<i class="fa fa-search" title="조회"></i>
									</button>
								</td>
								<th>소분류</th>
								<td>
									<label class="select col w150 mr5">
										<select id="minorClassCd" name="minorClassCd" class="firstGubun essntl" data-title="소분류">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.NCTS134 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.MINOR_CLASS_CD ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
								</td>
							</tr>
							<tr>
								<th>일시(직접입력)</th>
								<td>
									<span class="smart-form dInblock">
			                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
			                                <input type="text" class="date inputcal essntl" name="reliefStartDe" value="<c:out value='${result.RELIEF_START_DE }'/>" data-title="시작일시(일)"/>
			                            </label>
			                        </span>
			                        <span class="smart-form dInblock">
									    <label class="input w50">
			                                <input type="text" name="reliefStartHh" value="<c:out value='${result.RELIEF_START_HH }'/>" class="onlyNum hh essntl" maxlength="2"  data-title="시작일시(시)"/>
			                            </label>
									</span>
									<span class="dInblock mt7">
			                            <label>:</label>
			                        </span>
			                        <span class="smart-form dInblock">
									    <label class="input w50">
			                                <input type="text" name="reliefStartMm" value="<c:out value='${result.RELIEF_START_MM }'/>" class="onlyNum mm essntl" maxlength="2"  data-title="시작일시(분)"/>
			                            </label>
									</span>
			                        <span class="mt7">
			                            <label class="label" style="text-align: center;">~</label>
			                        </span>
			                        <span class="smart-form dInblock">
			                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
			                                <input type="text" class="date inputcal essntl" name="reliefEndDe" value="<c:out value='${result.RELIEF_END_DE }'/>" data-title="종료일시(일)"/>
			                            </label>
			                        </span>
			                        <span class="smart-form dInblock">
									    <label class="input w50">
			                                <input type="text" name="reliefEndHh" value="<c:out value='${result.RELIEF_END_HH }'/>" class="onlyNum hh essntl" maxlength="2" data-title="종료일시(시)"/>
			                            </label>
									</span>
									<span class="dInblock mt7">
			                            <label>:</label>
			                        </span>
			                        <span class="smart-form dInblock">
									    <label class="input w50">
			                                <input type="text" name="reliefEndMm" value="<c:out value='${result.RELIEF_END_MM }'/>" class="onlyNum mm essntl" maxlength="2" data-title="종료일시(분)"/>
			                            </label>
									</span>
								</td>
								<th>운행지역</th>
								<td>
									<label class="select col w150 mr5">
										<select id="servicePlaceCd" name="servicePlaceCd" class="firstGubun essntl" data-title="운행지역">
											<option value="">선택</option>
											<c:forEach var="list" items="${codeMap.DMH25 }" varStatus="idx">
												<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq result.SERVICE_PLACE_CD ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
											</c:forEach>
										</select> <i></i>
									</label>
								</td>
								<th>센터명</th>
								<td>
									<c:out value="${paginationInfo.centerNm }"/>
								</td>
							</tr>
							<tr>
								<th>지원요청기관</th>
								<td>
									<label class="input w200">
										<input type="text" id="requestOrgNm" name="requestOrgNm" class="essntl" value="<c:out value='${result.REQUEST_ORG_NM }'/>" data-title="지원요청기관">
									</label>
								</td>
								<th>장소</th>
								<td>
									<label class="input w200">
										<input type="text" id="reliefPlace" name="reliefPlace" value="<c:out value='${result.RELIEF_PLACE }'/>" data-title="장소">
									</label>
								</td>
								<th>작성자</th>
								<td>
									<label class="input w200">
										<input type="text" id="realFrstUserNm" name="realFrstUserNm" class="essntl" readonly="readonly" value="<c:out value='${paginationInfo.userNm }'/>" data-title="작성자">
										<input type="hidden" id="frstRegisterId" name="frstRegisterId" value="<c:out value='${paginationInfo.userId }'/>" />
									</label>
								</td>
							</tr>
							<tr>
								<th>실인원</th>
								<td colspan="5">
									<label class="input w200">
										<input type="text" id="realPrtcpnt" name="realPrtcpnt" class="onlyNum10 essntl" value="<c:out value='${result.REAL_PRTCPNT }'/>" maxlength="10" data-title="실인원">
									</label>
								</td>
							</tr>
						</tbody>
					</table>
				</article>
			</div>
			<div class="fs15 ml10 mt10">
				- 총합 정보 (서비스내용 + 정보제공)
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
								<th>총계(A+a)</th>
								<td colspan="5">
									<label class="input w200">
										<input type="text" id="total" name="total" readonly="readonly" class="onlyNum10 essntl" value="<c:out value='${result.TOTAL }'/>" maxlength="10" data-title="총계(A+a)">
									</label>
								</td>
							</tr>
						</tbody>
					</table>
				</article>
			</div>
			<div class="fs15 ml10 mt10">
				- 서비스내용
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
								<th>연인원(A=B+C+D)</th>
								<td colspan="5">
									<label class="input w200">
										<input type="text" id="servTotalPrtcpnt" name="servTotalPrtcpnt" class="onlyNum10 essntl" readonly="readonly" maxlength="10" value="<c:out value='${result.SERV_TOTAL_PRTCPNT }'/>" data-title="연인원(A=B+C+D)">
									</label>
								</td>
							</tr>
							<tr>
								<th>상담(B)</th>
								<td>
									<label class="input w200">
										<input type="text" id="servCoun" name="servCoun" class="onlyNum10 essntl" value="<c:out value='${result.SERV_COUN }'/>" maxlength="10" data-title="상담(B)">
									</label>
								</td>
								<th>스트레스(C)</th>
								<td>
									<label class="input w200">
										<input type="text" id="servStress" name="servStress" class="onlyNum10 essntl" value="<c:out value='${result.SERV_STRESS }'/>" maxlength="10" data-title="스트레스(C)">
									</label>
								</td>
								<th>기타(D)</th>
								<td>
									<label class="input w200">
										<input type="text" id="servEtc" name="servEtc" class="onlyNum10 essntl" value="<c:out value='${result.SERV_ETC }'/>" maxlength="10" data-title="기타(D)">
									</label>
								</td>
							</tr>
						</tbody>
					</table>
				</article>
			</div>
			<div class="fs15 ml10 mt10">
				- 정보제공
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
								<th>소계(a=b+c)</th>
								<td colspan="5">
									<label class="input w200">
										<input type="text" id="infoSubtotal" name="infoSubtotal" class="onlyNum10 essntl" readonly="readonly" value="<c:out value='${result.INFO_SUBTOTAL }'/>" maxlength="10" data-title="소계(a=b+c)">
									</label>
								</td>
							</tr>
							<tr>
								<th>인쇄물(b)</th>
								<td>
									<label class="input w200">
										<input type="text" id="infoPrint" name="infoPrint" class="onlyNum10 essntl" value="<c:out value='${result.INFO_PRINT }'/>" maxlength="10" data-title="인쇄물(b)">
									</label>
								</td>
								<th>홍보물품(c)</th>
								<td colspan="3">
									<label class="input w200">
										<input type="text" id="infoPromotion" name="infoPromotion" class="onlyNum10 essntl" value="<c:out value='${result.INFO_PROMOTION }'/>" maxlength="10" data-title="홍보물품(c)">
									</label>
								</td>
							</tr>
						</tbody>
					</table>
				</article>
			</div>
			<div class="fs15 ml10 mt10">
				- 투입인력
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
								<th>의사</th>
								<td>
									<label class="input w200">
										<input type="text" id="nmprDoctor" name="nmprDoctor" class="onlyNum10 essntl" value="<c:out value='${result.NMPR_DOCTOR }'/>" maxlength="10" data-title="의사">
									</label>
								</td>
								<th>정신건강전문요원</th>
								<td colspan="3">
									<label class="input w200">
										<input type="text" id="nmprMentalPrfsnl" name="nmprMentalPrfsnl" class="onlyNum10 essntl" value="<c:out value='${result.NMPR_MENTAL_PRFSNL }'/>" maxlength="10" data-title="정신건강전문요원">
									</label>
								</td>
							</tr>
							<tr>
								<th>운전원</th>
								<td>
									<label class="input w200">
										<input type="text" id="nmprDriver" name="nmprDriver" class="onlyNum10 essntl" value="<c:out value='${result.NMPR_DRIVER }'/>" maxlength="10" data-title="운전원">
									</label>
								</td>
								<th>그 외</th>
								<td colspan="3">
									<label class="input w200">
										<input type="text" id="nmprOthers" name="nmprOthers" class="onlyNum10 essntl" value="<c:out value='${result.NMPR_OTHERS }'/>" maxlength="10" data-title="그 외">
									</label>
								</td>
							</tr>
							<tr>
								<th>투입인력명단</th>
								<td colspan="5">
									<textarea cols="29" rows="5" id="nmprListCn" name="nmprListCn" class="part_long board_contents essntl" style="width: 100%; min-width: 100%; border:1px solid #BDBDBD;" data-title="투입인력명단"><c:out value="${result.NMPR_LIST_CN }"/></textarea>
								</td>
							</tr>
							<tr>
								<th>비고</th>
								<td colspan="5">
									<textarea cols="29" rows="5" id="nmprComment" name="nmprComment" class="part_long board_contents" style="width: 100%; min-width: 100%; border:1px solid #BDBDBD;" data-title="비고"><c:out value="${result.NMPR_COMMENT }"/></textarea>
								</td>
							</tr>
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
