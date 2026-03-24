<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/research/researchRespondRealTimePopup.do",
			pop02 : "/ncts/research/researchRespondResultPopup.do",
			pop03 : "/ncts/research/researchRespondRealTimePopupDetail.do"
	}
	
	$.searchAction = function(){
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
            target = '';
            submit();
        }
    }
	
	$.fn.pdfSendBtnOnClickEvt = function(e){
    	$(this).on("click", function(){
    		/* excelPg = 1;
    		$.setCookie("fileDownloadToken","false");
            $.loadingBarStart(e);
            $.checkDownloadCheck(); */
            
    		var $this = $(this);
    		document.sForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		document.ubiForm.jrf.value = "evalReport_"+ $("#pageType").val() + ".jrf";
    		document.ubiForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		document.ubiForm.researchRegistSeq.value = $("#researchRegistSeq").val(); 
    		document.ubiForm.researchRegistSet.value = $("#researchRegistSet").val(); 
    		document.ubiForm.pageType.value = $("#pageType").val(); 
    		
    		popUbiReport();
    	})
    }
	
	$.fn.searchDetailBtnOnClickEvt = function(){
    	$(this).on("click", function(){
    		var $this = $(this);
    		document.sForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		$.popAction.width = 1300;
			$.popAction.height = 650;
			$.popAction.target = "researchRespondResult1";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.sForm;
			$.popAction.init();
    	})
    }
	
	$.fn.searchDetailButtonOnClickEvt = function(){
    	$(this).on("click", function(){
    		var $this = $(this);
    		document.sForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		$.popAction.width = 1100;
			$.popAction.height = 550;
			$.popAction.target = "researchRespondRealTimePopupDetail";
			$.popAction.url = baseInfo.pop03;
			$.popAction.form = document.sForm;
			$.popAction.init();
    	})
    }
	
	$.initView = function(){
		$.onClickTableTr();
		$(".respondSearchBtn").searchBtnOnClickEvt($.searchAction);
		$(".pdfSendBtn").pdfSendBtnOnClickEvt();
		$(".searchDetailBtn").searchDetailBtnOnClickEvt();
		$(".searchDetailButton").searchDetailButtonOnClickEvt();
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
	}
	
	$.initView();
})
</script>

<form id="ubiForm" name="ubiForm" method="post">
    <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
    <input type="hidden" id="ubi_jrf" name="jrf" value="" />
	<input type="hidden" name="respondSeq" value="">
	<input type="hidden" name="researchRegistSeq" value="">
	<input type="hidden" name="researchRegistSet" value="">
	<input type="hidden" name="pageType" value="">
</form>

<!-- MAIN CONTENT -->
<div id="content" class="popPage">
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
          		<input type="hidden" name="researchRegistSeq" id="researchRegistSeq" value="<c:out value='${param.researchRegistSeq }'/>">
          		<input type="hidden" name="researchRegistSet" id="researchRegistSet" value="<c:out value='${param.researchRegistSet }'/>">
          		<input type="hidden" name="respondSeq" id="respondSeq" value="">
          		<input type="hidden" name="pageType" id="pageType" value="research">
				<div class="fL wp100">
					<%-- <c:if test="${param.researchRegistSet eq '1' or param.researchRegistSet eq '2' or param.researchRegistSet eq '4' }"> --%>
						<ul class="searchAreaBox">
							<c:choose>
								<c:when test="${param.researchRegistSet eq '7' or param.researchRegistSet eq '9' or param.researchRegistSet eq '18' or param.researchRegistSet eq '21' or param.researchRegistSet eq '29' or param.researchRegistSet eq '30'}">
									<li class="smart-form ml5">
									    <label class="label"><c:out value="${param.researchRegistSet eq '7' ? '일시' : '프로그램 참여일' or param.researchRegistSet eq '18' ? '일시' : '프로그램 참여일' or param.researchRegistSet eq '21' ? '일시' : '프로그램 참여일' or param.researchRegistSet eq '29' ? '일시' : '프로그램 참여일' or param.researchRegistSet eq '30' ? '일시' : '프로그램 참여일'}"/></label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword11" name="searchKeyword11" class="form-control inputcal" value='<c:out value="${param.searchKeyword11}"/>'>
									</li>
								</c:when>
								<c:when test="${param.researchRegistSet eq '15' }">
									<li class="smart-form ml5">
										<label class="label">보호자 이름</label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword8" name="searchKeyword8" class="form-control" value='<c:out value="${param.searchKeyword8}"/>'>
									</li>
									<li class="smart-form ml5">
										<label class="label">아동∙청소년 이름</label>
									</li>	
									<li class="w150">
										<input type="text" id="searchKeyword9" name="searchKeyword9" class="form-control" value='<c:out value="${param.searchKeyword9}"/>'>
									</li>
						            <li class="smart-form ml5">
									    <label class="label">보호자 연락처</label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword10" name="searchKeyword10" class="form-control" value='<c:out value="${param.searchKeyword10}"/>'>
									</li>
						            <li class="smart-form ml5">
									    <label class="label">설문지 수령 연락처</label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword11" name="searchKeyword11" class="form-control" value='<c:out value="${param.searchKeyword11}"/>'>
									</li>
								</c:when>
								<c:when test="${param.researchRegistSet eq '20'}">
									<li class="smart-form ml5">
									    <label class="label">이름</label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword8" name="searchKeyword8" class="form-control" value='<c:out value="${param.searchKeyword8}"/>'>
									</li>
									 <li class="smart-form ml5">
									    <label class="label">생년월일</label>
									</li>
									<li class="w100">
										<input type="text" id="searchKeyword9" name="searchKeyword9" class="form-control" value='<c:out value="${param.searchKeyword9}"/>'>
									</li>
						            <li class="smart-form ml5">
									    <label class="label">연락처</label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword10" name="searchKeyword10" class="form-control" value='<c:out value="${param.searchKeyword10}"/>'>
									</li>
								</c:when>
								<c:otherwise>
									<li class="smart-form ml5">
									    <label class="label">이름</label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword8" name="searchKeyword8" class="form-control" value='<c:out value="${param.searchKeyword8}"/>'>
									</li>
						            <li class="smart-form ml5">
									    <label class="label">생년월일</label>
									</li>
									<li class="w100">
										<input type="text" id="searchKeyword9" name="searchKeyword9" class="form-control" value='<c:out value="${param.searchKeyword9}"/>'>
									</li>
						            <li class="smart-form ml5">
									    <label class="label">연락처</label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword10" name="searchKeyword10" class="form-control" value='<c:out value="${param.searchKeyword10}"/>'>
									</li>
								</c:otherwise>
							</c:choose>
							<li class="ml10">
								<button class="btn btn-primary searchReset respondSearchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
							</li>
						</ul>
				</div>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			</form>
		</div>
		<!-- Search 영역 끝 -->	
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<span class="fR">총 <c:out value="${paginationInfo.totalRecordCount }"/>건</span>
					<div class="article_medical" id="pList">
						<table class="table table-bordered table-hover tb_type01">
							<colgroup>
								<c:choose>
									<c:when test="${param.researchRegistSet eq '7' or param.researchRegistSet eq '9' or param.researchRegistSet eq '18'}">
										<col width="33%">
										<col width="33%">
										<col width="33%">
									</c:when>
									<c:when test="${param.researchRegistSet eq '20'}">
										<col width="25%">
										<col width="50%">
										<col width="25%">	
									</c:when>
									<c:when test="${param.researchRegistSet eq '21'}">
										<col width="50%">
										<col width="50%">
										<col width="50%">
									</c:when>
									<c:when test="${param.researchRegistSet eq '29' or param.researchRegistSet eq '30'}">
										<col width="100%">
									</c:when>
									<c:when test="${param.researchRegistSet eq '15' or param.researchRegistSet eq '37' }">
										<col width="18%">
										<col width="18%">
										<col width="15%">
										<col width="18%">
										<col width="18%">
										<col width="13%">
									</c:when>
									<c:otherwise>
										<col width="15%">
										<col width="15%">
										<col width="10%">
										<col width="20%">
										<col width="10%">
										<col width="10%">
										<col width="10%">
										<col width="10%">
									</c:otherwise>
								</c:choose>
							</colgroup>
							
							<tbody id="targetTable">	
								<c:choose>
									<c:when test="${param.researchRegistSet eq '7' or param.researchRegistSet eq '9' or param.researchRegistSet eq '18'}">
										<tr>
											<th><c:out value="${param.researchRegistSet eq '7' ? '일시' : '프로그램 참여일' or param.researchRegistSet eq '18' ? '일시' : '프로그램 참여일'}"/></th>
											<th>성별</th>
											<th>평가참여일</th>
										</tr>
										<c:if test="${empty rslist }">
											<tr class="noData">                           
												<td colspan="3">응답자가 없습니다.</td>             
											</tr>
										</c:if>
										<c:forEach var="rslist" items="${rslist }">
											<tr>
												<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${rslist.RESPOND_SEQ }'/>" ></td>
												<td><c:out value="${rslist.RESPOND_PROGRM_DE}"/></td>
												<td><c:out value="${rslist.RESPOND_GENDER}"/></td>
												<td><c:out value="${rslist.FRST_REGIST_PNTTM_FORMAT}"/></td>
											</tr>
										</c:forEach>
									</c:when>
									<c:when test="${param.researchRegistSet eq '20'}">
										<tr>
											<th>이름</th>
											<th>연락처</th>
											<th>결과조회</th>
										</tr>
										<c:if test="${empty rslist }">
											<tr class="noData">                           
												<td colspan="3">응답자가 없습니다.</td>             
											</tr>
										</c:if>
										<c:forEach var="rslist" items="${rslist }">
											<tr>
												<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${rslist.RESPOND_SEQ }'/>" ></td>
												<td><c:out value="${rslist.RESPOND_NAME}"/></td>
												<td><c:out value="${rslist.RESPOND_HP}"/></td>
												<td><button type="button" class="btn btn-primary ml2 mb5 searchDetailButton">결과조회</button></td>
											</tr>
										</c:forEach>
									</c:when>
									<c:when test="${param.researchRegistSet eq '21'}">
										<tr>
											<th>성별</th>
											<th><c:out value="${param.researchRegistSet eq '21' ? '일시' : '평가참여일'}"/></th>
										</tr>
										<c:if test="${empty rslist }">
											<tr class="noData">                           
												<td colspan="3">응답자가 없습니다.</td>             
											</tr>
										</c:if>
										<c:forEach var="rslist" items="${rslist }">
											<tr>
												<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${rslist.RESPOND_SEQ }'/>" ></td>
												<td><c:out value="${rslist.RESPOND_GENDER}"/></td>
												<td><c:out value="${rslist.RESPOND_PROGRM_DE}"/></td>
											</tr>
										</c:forEach>
									</c:when>
									<c:when test="${param.researchRegistSet eq '29'}">
										<tr>
											<th><c:out value="${param.researchRegistSet eq '29' ? '일시' : '평가참여일'}"/></th>
										</tr>
										<c:if test="${empty rslist }">
											<tr class="noData">                           
												<td colspan="3">응답자가 없습니다.</td>             
											</tr>
										</c:if>
										<c:forEach var="rslist" items="${rslist }">
											<tr>
												<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${rslist.RESPOND_SEQ }'/>" ></td>
												<td><c:out value="${rslist.RESPOND_PROGRM_DE}"/></td>
											</tr>
										</c:forEach>
									</c:when>
									<c:when test="${param.researchRegistSet eq '30'}">
										<tr>
											<th><c:out value="${param.researchRegistSet eq '30' ? '일시' : '평가참여일'}"/></th>
										</tr>
										<c:if test="${empty rslist }">
											<tr class="noData">                           
												<td colspan="3">응답자가 없습니다.</td>             
											</tr>
										</c:if>
										<c:forEach var="rslist" items="${rslist }">
											<tr>
												<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${rslist.RESPOND_SEQ }'/>" ></td>
												<td><c:out value="${rslist.RESPOND_PROGRM_DE}"/></td>
											</tr>
										</c:forEach>
									</c:when>
									<c:when test="${param.researchRegistSet eq '15' or param.researchRegistSet eq '37' }">
										<tr>
											<th>보호자 이름</th>
											<th>아동∙청소년 이름</th>
											<th>관계</th>
											<th>보호자 연락처</th>
											<th>설문지 수령 연락처</th>
											<th>평가참여일</th>
										</tr>
										<c:if test="${empty rslist }">
											<tr class="noData">                           
												<td colspan="6">응답자가 없습니다.</td>             
											</tr>
										</c:if>
										<c:forEach var="rslist" items="${rslist }">
											<tr>
												<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${rslist.RESPOND_SEQ }'/>" ></td>
												<td><c:out value="${rslist.PRTCTOR_NAME}"/></td>
												<td><c:out value="${rslist.CY_NAME}"/></td>
												<td><c:out value="${rslist.CY_RELATE_NM}"/></td>
												<td><c:out value="${rslist.PRTCTOR_HP}"/></td>
												<td><c:out value="${rslist.RESPOND_HP}"/></td>
												<td><c:out value="${rslist.FRST_REGIST_PNTTM_FORMAT}"/></td>
											</tr>
										</c:forEach>
									</c:when>
									<c:otherwise>
										<tr>
											<th>이름</th>
											<th>연락처</th>
											<th>생년월일</th>
											<th>이메일</th>
											<th>평가참여일</th>
											<th>메일발송여부</th>
											<th>결과조회</th>
											<th>PDF다운</th>
										</tr>
										<c:if test="${empty rslist }">
											<tr class="noData">                           
												<td colspan="8">응답자가 없습니다.</td>             
											</tr>
										</c:if>
										<c:forEach var="rslist" items="${rslist }">
											<tr>
												<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${rslist.RESPOND_SEQ }'/>" ></td>
												<td><c:out value="${rslist.RESPOND_NAME}"/></td>
												<td><c:out value="${rslist.RESPOND_HP}"/></td>
												<td><c:out value="${rslist.RESPOND_YMD_FORMAT}"/></td>
												<td><c:out value="${rslist.RESPOND_EMAIL}"/></td>
												<td><c:out value="${rslist.FRST_REGIST_PNTTM_FORMAT}"/></td>
												<td><c:out value="${empty rslist.RESPOND_MAIL_AT ? 'N': rslist.RESPOND_MAIL_AT }"/></td>
												<td><button type="button" class="btn btn-primary ml2 mb5 searchDetailBtn">결과조회</button></td>
												<td><button type="button" class="btn btn-primary ml2 mb5 pdfSendBtn" >PDF다운</button></td>
											</tr>
										</c:forEach>
									</c:otherwise>
								</c:choose>
							</tbody>
						</table>
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
					</div>
				</article>
			</div>
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->
