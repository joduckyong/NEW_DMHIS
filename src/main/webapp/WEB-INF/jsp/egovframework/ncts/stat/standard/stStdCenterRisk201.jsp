<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
			pop01: "/ncts/dist/common/distListPopup08.do",
			excel : "/ncts/stat/risk2/stStdRisk2Download.do"
	}
	
	$.searchAction = function(){
		$.loadingBarStart();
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
			$.popAction.height = 700;
			$.popAction.target = "stStdCenterRisk201";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			$.popAction.init();
			
		})
	}
	
	$.popDistSeqChange = function(obj){
		$("#searchCondition1").val(obj.distSeq);
		$("#distSeq").val(obj.distSeq);
		$("#searchKeyword1").val(obj.distNm);	
		$("#centerCd").val(obj.centerCd);	
		$.searchAction();
	}
	
	$.initView = function(){
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$(".excelDown").on("click", function(){
			$("[name='excelFileNm']").val($("#searchKeyword1").val()+"_전체통계_"+$.toDay());
			$("[name='excelPageNm']").val("stStdRisk201");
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

<!-- MAIN CONTENT -->
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="distType" value="B">
				<input type="hidden" name="excelFileNm">
				<input type="hidden" name="excelPageNm">
				<input type="hidden" name="distSeq" id="distSeq" value="<c:out value='${param.searchCondition1}'/>">
				<!-- 추가 -->
				<input type="hidden" name="distGubun" id="distGubun" value="STANDARD">	
				<input type="hidden" name="pageType" id="pageType" value="ALL">	
				
				<div class="fL wp75">
					<ul class="searchAreaBox">

						<li class="smart-form">
						    <label class="label">센터명</label>
						</li>
						<li class="w150 mr5">
							<select name="centerCd" id="centerCd" class="form-control">
								<option value="">전체</option>
								<c:forEach var="center" items="${centerList }" varStatus="idx">
									<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
								</c:forEach>
							</select> <i></i>
						</li>					
					
						<li class="smart-form">
						    <label class="label">재난명</label>
						</li>
						<li class="w200">
							<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>" readonly class="form-control">
							<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>" class="form-control">
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="distSearchBtn">
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>
						<li class="ml5 smart-form">
						    <label class="label">구분</label>
						</li>
						<li class="w100">
							<select id="sGubun" name="sGubun" class="form-control">
								<option value="">선택</option>
								<option value="01" <c:out value="${param.sGubun eq '01' ?'selected=selected':'' }"/>>최초저장 기준</option>
								<option value="02" <c:out value="${param.sGubun eq '02' ?'selected=selected':'' }"/>>행위시간 기준</option>
							</select> <i></i>
						</li>
                        <div class="selectDate">
	                        <li class="smart-form ml5">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal" name="sDate01" value="<c:out value='${param.sDate01 }'/>"/>
	                            </label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" id="sHour01" name="sHour01" value="<c:out value='${param.sHour01 }'/>"/>
	                            </label>
							</li>
							<li class="ml5 mt7">
	                            <label>:</label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" id="sMin01" name="sMin01" value="<c:out value='${param.sMin01 }'/>"/>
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
	                                <input type="text" id="sHour02" name="sHour02" value="<c:out value='${param.sHour02 }'/>"/>
	                            </label>
							</li>
							<li class="ml5 mt7">
	                            <label>:</label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" id="sMin02" name="sMin02" value="<c:out value='${param.sMin02 }'/>"/>
	                            </label>
							</li>
                        </div>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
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
					<table class="table table-bordered tb_type01">
						<colgroup>
                            <col width="7.69%">
							<col width="7.69%">
							<col width="7.69%">
                            <col width="7.69%">
                            <col width="7.69%">
                            <col width="7.69%">
							<col width="7.69%">
							<col width="7.69%">
							<col width="7.69%">
                            <col width="7.69%">
                            <col width="7.69%">
                            <col width="7.69%">
							<col width="7.69%">
						</colgroup>
						<thead>
							<tr>
								<th colspan="2">구분/연인원</th>
								<th colspan="3">상담</th>
								<th colspan="4">연계</th>
								<th colspan="4">상담인력/실인원</th>
							</tr>
							<tr>
								<th>지역</th>
								<th>대상자</th>
								<th>소계</th>
								<th>비대면</th>
								<th>대면</th>
								<th>소계</th>
								<th>정신의료기관</th>
								<th>국가트라우마센터</th>
								<th>정신건강복지센터(타지역)</th>
								<th>소계</th>
								<th>전문의</th>
								<th>전문요원</th>
								<th>기타</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty stat01}">
								<tr><td colspan="13">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${stat01 }" varStatus="idx">
								<tr>
									<td><c:out value="${list.AREA }"/></td>
									<td><c:out value="${list.TEXT }"/></td>
									<td><c:out value="${list.COUNSULTING_TYPE_TOTAL }"/></td>
									<td><c:out value="${list.COUNSULTING_TYPE_1 }"/></td>
									<td><c:out value="${list.COUNSULTING_TYPE_2 }"/></td>
									<td><c:out value="${list.SUPPORT_AGENCY_TOTAL }"/></td>
									<td><c:out value="${list.SUPPORT_AGENCY_1 }"/></td>
									<td><c:out value="${list.SUPPORT_AGENCY_2 }"/></td>
									<td><c:out value="${list.SUPPORT_AGENCY_3 }"/></td>
									<td><c:out value="${list.CNSLTNT_TYPE_1 }"/></td>
									<td><c:out value="${list.CNSLTNT_TYPE_2 }"/></td>
									<td><c:out value="${list.CNSLTNT_TYPE_3 }"/></td>
									<td><c:out value="${list.CNSLTNT_TYPE_4 }"/></td>
								</tr>
							</c:forEach>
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
