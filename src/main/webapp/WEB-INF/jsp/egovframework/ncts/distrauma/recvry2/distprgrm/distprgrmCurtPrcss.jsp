<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">
$(function(){
	var baseInfo = {
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			pop01: "/ncts/distrauma/dist/common/distListPopup01.do",
			excel : "/ncts/distrauma/recvry2/distprgrm/distprgrmCurtPrcssDownload.do"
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
			$.popAction.height = 720;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			$.popAction.init();
		})
	}
	
	$.popDistSeqChange = function(obj){
		$("#distSeq").val(obj.distSeq);
		$("#distType").val(obj.distType);
		$("#searchCondition1").val(obj.distSeq);
		$("#searchKeyword1").val(obj.distNm);
		$("#infectious").val(obj.infectious);
		$("#searchKeyword2").val('');
		$("#registerSeq").val('');
		$("#oneDayReprt").val(obj.oneDayReprt);
		$("#searchCondition5").prop("checked", false);
		
		 $.getJSON('/ncts/distrauma/risk2/common/disasterSeList.do', { distSeq : obj.distSeq  }, function(data) {
			 var $combo = $("#searchCondition2");
			 $combo.empty();
			 $combo.append('<option value="">전체</option>');
			 
			 $.each(data, function(i, v){
				 var $option = $("<option></option>");
				 $option.val(v.SE_SEQ);
				 $option.text(v.SE);
				 
				 if(!$.isNullStr(obj.seSeq) && obj.seSeq == v.SE_SEQ){
					 $option.prop("selected", true);	 
				 }
				 $combo.append($option);
			 })
			  $.searchAction(); 
		 });
	}
	
	$.searchCondition5OnSettings = function(){
		var searchCondition5 = $("#searchCondition5:checked");
		
		if(searchCondition5.length > 0) {
			$("#searchKeyword1").val("");
			$("#searchCondition1").val("");
		}
	}
	
	$.fn.ubiFormBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			var centerCd = $this.data("centerCd");
			var jrf = "RECRV2_CERTIFICATE_1.jrf";
			
			if(centerCd == "10000000"){
				jrf = "RECRV2_CERTIFICATE_1.jrf";
			}else if(centerCd == "30000000"){
				jrf = "RECRV2_CERTIFICATE_2.jrf";
			}else if(centerCd == "50000000"){
				jrf = "RECRV2_CERTIFICATE_3.jrf";
			}else if(centerCd == "60000000"){
				jrf = "RECRV2_CERTIFICATE_4.jrf";
			}else if(centerCd == "70000000"){
				jrf = "RECRV2_CERTIFICATE_5.jrf";
			}
			
			document.ubiForm.registerSeq.value = $this.data("registerSeq");
			document.ubiForm.progrsSeq.value = $this.data("progrsSeq");
			document.ubiForm.jrf.value = jrf;
			
			popUbiReport();
		})
	}

	$.initView = function(){
		$.onClickTableTr();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$(".ubiReport").ubiFormBtnOnClickEvt();
		$.searchCondition5OnSettings();
		$("#searchCondition5").on("change", function(){$.searchCondition5OnSettings();})
		$(".excelDown").on("click", function(){
			$("[name='excelFileNm']").val($("#searchKeyword1").val()+"_회복지원_진행현황_"+$.toDay());
			$("[name='excelPageNm']").val("distprgrmCurtPrcss");
			with(document.sForm){
				target = "";
				action = baseInfo.excel;
				submit();
			}
		});
	}
	
	$.initView();
})
</script>
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />

<form id="ubiForm" name="ubiForm" method="post">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	<input type="hidden" id="ubi_jrt" name="jrf" value="RECRV2_CERTIFICATE.jrf" />
	<input type="hidden"  name="registerSeq" value="" />
	<input type="hidden"  name="progrsSeq" value="" />
</form>

<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
          		<input type="hidden" id="distSeq" name="distSeq" value="<c:out value='${param.distSeq}'/>">
          		<input type="hidden" name="excelFileNm">
				<input type="hidden" name="excelPageNm">
          		<div class="fL wp70">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">재난명</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>" readonly class="form-control">
							<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>" class="form-control">
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="distSearchBtn">
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>
						<li class="smart-form ml5">
							<label class="checkbox checkboxCenter col"><input type="checkbox" id="searchCondition5" name="searchCondition5" value="Y" <c:out value="${param.searchCondition5 eq 'Y' ? 'checked':'' }"/>><i></i></label>
							<span class="col mt5 mr5" style="padding-left:0px;">전체재난</span>
						</li>
						<li class="smart-form ml5">
						    <label class="label">경험자명</label>
						</li>
						<li class="w80">
							<input type="text" id="registerNm" name="registerNm" value="<c:out value='${param.registerNm}'/>" class="form-control">
						</li>
						<li class="ml10">
							<button class="btn btn-primary searchReset" id="searchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				<c:if test="${fn:length(rslist) eq '1' }">
					<c:forEach var="list" items="${rslist }">
						<input type="hidden" id="registerSeq" name="registerSeq" value="<c:out value='${list.REGISTER_SEQ}'/>">
					</c:forEach>
				</c:if>
				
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
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
							<col width="4.76%">
						</colgroup>
						<thead>
							<tr>
								<th>진행</th>
								<th>식별코드</th>
								<th>성명</th>
								<th>생년월일</th>
								<th>등록일자</th>
								<th>재난명</th>
								<th>경험자구분</th>
								<th>프로그램종류</th>
								<th>대분류</th>
								<th>중분류</th>
								<th>프로그램명</th>
								<th>회기</th>
								<th>모니터링-1개월</th>
								<th>모니터링-3개월</th>
								<th>모니터링-6개월</th>
								<th>CGI-S 사전</th>
								<th>CGI-S 최근</th>
								<th>담당삼담자</th>
								<th>참여확인증</th>
							</tr>
						</thead>
						<tbody>
						   <c:if test="${empty rslist }">
								<tr><td colspan="21">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="idx">
								<tr>
									<td><c:out value="${list.CLOSE_SEQ}"/></td>
									<td><c:out value="${list.REGISTER_NO }"/></td>
									<td><c:out value="${list.REGISTER_NM }"/></td>
									<td><c:out value="${list.REGISTER_BIRTHDAY }"/></td>
									<td><c:out value="${list.REGISTER_DE }"/></td>
									<td><c:out value="${list.DIST_NM}"/></td>
									<td><c:out value="${list.REGISTER_REL}"/></td>
									<td><c:out value="${list.PROGRM_TYPE_TXT}"/></td>
									<td><c:out value="${list.PROGRM_SE_01_TXT}"/></td>
									<td><c:out value="${list.PROGRM_SE_02_TXT}"/></td>
									<td><c:out value="${list.GRUP_NM}"/></td>
									<td><c:out value="${list.PROGRS_CNT}"/></td>
									<td><c:out value="${list.MNTRNG1_SEQ}"/></td>
									<td><c:out value="${list.MNTRNG3_SEQ}"/></td>
									<td><c:out value="${list.MNTRNG6_SEQ}"/></td>
									<td><c:out value="${list.CGI_S1}"/></td>
									<td><c:out value="${list.CGI_S2}"/></td>
									<td><c:out value="${list.FRST_USER_NM}"/>(<c:out value="${list.FRST_REGISTER_ID}"/>)</td>
									<td>
										<button class="btn btn-primary col ubiReport" type="button" style="padding: 7px 13px;" data-register-seq="<c:out value='${list.REGISTER_SEQ }'/>" data-progrs-seq="<c:out value='${list.PROGRS_SEQ }'/>" data-center-cd="<c:out value='${list.CENTER_CD }'/>">
											확인증
										</button>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
			</div>
		<!-- row 메뉴조회 끝 -->
		</div>
	</section>
</div>
<!-- END MAIN CONTENT -->