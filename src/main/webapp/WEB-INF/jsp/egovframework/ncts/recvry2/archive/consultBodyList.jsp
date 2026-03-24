<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/recvry2/archive/consultBodyList.do",
			fUrl : "/ncts/recvry2/archive/consultBodyForm.do",
			dUrl : "/ncts/recvry2/archive/deleteConsultBody.do",
			excel : "/ncts/stat/common/statExcelDownload.do"
	}
	
	$.dataDetail = function(index, obj){
		if($.isNullStr(index)) return false;
		document.sForm.archiveSeq.value = index;
		var $selector = $(".tr_clr_2").find(".index");
		var obj = $.hiddenObj($selector);
		document.sForm.archiveSeq.value = obj.archiveSeq;
		
		 $.ajax({
			type: 'POST',
			url: "/ncts/recvry2/archive/selectArchiveDetail.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				if(data.success == "success"){
					$("#detailTable").handlerbarsCompile($("#detail-template"), data.rs);
				}
			}
		}) 
	}
	
	$.fn.procBtnOnClickEvt = function(url, key){
		var _this = $(this);
		_this.on("click", function(){
			if(baseInfo.insertKey != key){
				if($("input.index:checked").size() <= 0) {
					alert("항목을 선택하시기 바랍니다.");
					return false;
				}else{
					document.sForm.archiveSeq.value = $("input.index:checked").val();
				} 
			}else{
				document.sForm.archiveSeq.value = "";
				
			}
			
			if(baseInfo.deleteKey == key){
				$.delAction(url, key);
			}else{
				$.procAction(url, key);
			}
		})
	}
	
	$.procAction = function(pUrl, pKey){
		with(document.sForm){
			procType.value = pKey;
			action = pUrl;
			submit();
		}
	}
	
	$.delAction = function(pUrl, pKey){
		if(!confirm("삭제하시겠습니까?")) return false;
		document.sForm.procType.value = pKey;
		$.ajax({
			type: 'POST',
			url: baseInfo.dUrl,
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				alert(data.msg);
				if(data.success == "success"){
					$.searchAction();
				}
			}
		});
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
	
	$.initView = function(){
		$.onClickTableTr();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
		
		$(".excelDown").on("click", function(){
			$("[name='excelFileNm']").val("민간협의체 "+$.toDay());
			$("[name='excelPageNm']").val("consultBodyExcel");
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
          		<input type="hidden" id="archiveSeq" name="archiveSeq" value="">
          		<input type="hidden" name="excelFileNm">
				<input type="hidden" name="excelPageNm">
				<div class="fL wp50">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">센터명</label>
						</li>
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="w150 mr5">
								<select name="centerCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="center" items="${centerList }" varStatus="idx">
										<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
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
						<li class="smart-form">
						    <label class="label">성명</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1 }'/>" class="form-control" />
						</li>
						<li class="smart-form">
						    <label class="label">식별코드</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword2" name="searchKeyword2" value=<c:out value='${param.searchKeyword2 eq "" || empty param.searchKeyword2 ? "P" : param.searchKeyword2}'/> class="form-control" />
						</li>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="list"     name="formType"/>
					<jsp:param value="1,2,3,4"     name="buttonYn"/>
				</jsp:include>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
                 
			</form>
		</div>
		<!-- Search 영역 끝 -->
	

<div class="content">
	<!-- row 메뉴조회 시작 -->
	<div class="row">
				<article class="col-md-12 col-lg-6">
					<div class="article_medical" id="pList" >
						<table class="table table-bordered tb_type01 listtable">
							<colgroup>
								<col width="14%">
								<col width="14%">
								<col width="14%">
								<col width="14%">
								<col width="14%">
								<col width="14%">
								<col width="14%">
							</colgroup>
							<thead>
								<tr>
									<th class="invisible"></th>
									<th>식별코드</th>
									<th>성명</th>
									<th>시작일</th>
									<th>종료일</th>
									<th>연락처</th>
									<th>성별</th>  
									<th>생년월일</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist }">
									<tr ><td colspan="7">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist }" varStatus="idx">
									<tr>
										<td class="invisible">
											<input type="checkbox" class="index" value="<c:out value='${list.ARCHIVE_SEQ }'/>">
											<input type="hidden" name="archiveSeq" value="<c:out value='${list.ARCHIVE_SEQ }'/>">
										</td>
										<td><c:out value="${list.REGISTER_NO }"/></td>
										<td><c:out value="${list.REGISTER_NM }"/></td>
										<td><c:out value="${list.REGISTER_STA_DE }"/></td>
										<td><c:out value="${list.REGISTER_END_DE }"/></td>
										<td><c:out value="${list.REGISTER_TEL }"/></td>
										<td><c:out value="${list.REGISTER_GENDER }"/></td>
										<td><c:out value="${list.REGISTER_BIRTHDAY }"/></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
					</div>
				</article>
				<article class="col-md-12 col-lg-6">
					<table class="table table-bordered tb_type03">
						<colgroup>
							<col width="14%">
							<col width="14%">
							<col width="14%">
							<col width="14%">
							<col width="14%">
							<col width="14%">
							<col width="14%">
						</colgroup>
						<tbody id="detailTable">
							<tr><td colspan="6" class="textAlignCenter">항목을 선택해주세요.</td></tr>
						</tbody>
					</table>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
</div>
</section>
</div>
<script id="detail-template" type="text/x-handlebars-template">
<tr>
	<th>식별코드</th>
	<th>성명</th>
	<th>시작일</th>
	<th>종료일</th>
	<th>연락처</th>
	<th>성별</th>  
	<th>생년월일</th>
</tr>
<tr>
	<td>{{REGISTER_NO }}</td>
	<td>{{REGISTER_NM }}</td>
	<td>{{REGISTER_STA_DE }}</td>
	<td>{{REGISTER_END_DE }}</td>
	<td>{{REGISTER_TEL }}</td>
	<td>{{REGISTER_GENDER }}</td>
	<td>{{REGISTER_BIRTHDAY }}</td>
</tr>
<tr>
	<th>거주지</th>
	<td colspan="6">{{REGISTER_ADDR }}</td>
</tr>
<tr>
	<td colspan="7"></td>
</tr>
<tr>
	<th>상담경로</th>
	<th>재난</th>
	<th>유형</th>
	<th colspan="4">프로그램명</th>
</tr>
<tr>
	<td>{{REGISTER_CHANNEL }}</td>
	<td>{{REGISTER_DISE }}</td>
	<td>{{REGISTER_DISE_TYPE }}</td>
	<td colspan="4">{{PROGRAM_NM }}</td>
</tr>
<tr>
	<td colspan="7"></td>
</tr>
<tr>
	<th>동의서</th>
	<td colspan="6">{{safe fileView.markup1}}</td>
</tr>
<tr>
	<th>상담일지</th>
	<td colspan="6">{{safe fileView.markup2}}</td>
</tr>
<tr>
	<th>심리검사보고서</th>
	<td colspan="6">{{safe fileView.markup3}}</td>
</tr>


</script>
