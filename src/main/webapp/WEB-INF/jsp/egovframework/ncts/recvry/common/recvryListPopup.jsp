<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/recvry/common/recvryListPopup.do",
			sUrl : "/ncts/recvry/common/recvryListPopup.do"
	}
	
	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;
		document.sForm.registerNo.value = index;
		
	}
	
	$.fn.procBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){

			var $selector = $(".index:checked");
			var obj = $.hiddenObj($selector);
			self.opener.$.popRegisterNoChange(obj);
			self.close();
		})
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
	
	$.dblClickEvt = function(){
		var $selector = $(".index:checked");
		var obj = $.hiddenObj($selector);
		console.log(obj);
		self.opener.$.popRegisterNoChange(obj);
		self.close();
	}
	
	
	$.initView = function(){
		$.onClickTableTr();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#selectBtn").procBtnOnClickEvt();
	}
	
	$.initView();
})
</script>

<!-- MAIN CONTENT -->
<div id="content" class="popPage">
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="registerNo" id="registerNo"  value="">
				<div class="fL wp50">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">센터명</label>
						</li>
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="w150 mr5">
								<select name="centerCd" class="form-control">
									<option value="">선택</option>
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
						    <label class="label">상담자명</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${paginationInfo.searchKeyword1}'/>" class="form-control"/>
						</li>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>

				<div class="fR wp50">
					<ul class="searchAreaBox fR">
						<li><button class="btn btn-primary ml2" type="button" id="selectBtn"><i class="fa fa-edit" title=" 선택"></i> 선택</button></li>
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
					<div class="article_medical" id="pList" >
						<table class="table table-bordered tb_type01 listtable">
							<colgroup>
								<col width="33%">
								<col width="33%">
								<col width="33%">
							</colgroup>
							<thead>
								<tr>
									<th class="invisible"></th>
									<th>상담자번호</th>
									<th>센터</th>
									<th>상담자명</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist }">
									<tr ><td colspan="3">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist }" varStatus="idx">
									<tr>
										<td class="invisible">
											<input type="checkbox" class="index" value="<c:out value='${list.REGISTER_NO }'/>">
											<input type="hidden" name="registerNo" value="<c:out value='${list.REGISTER_NO }'/>">
											<input type="hidden" name="ihidnum01" value="<c:out value='${list.IHIDNUM01 }'/>">
											<input type="hidden" name="ihidnum02" value="<c:out value='${list.IHIDNUM02 }'/>">
											<input type="hidden" name="ihidnum02Txt" value="<c:out value='${list.IHIDNUM02_TXT }'/>">
											<input type="hidden" name="ihidnum02First" value="<c:out value='${list.IHIDNUM02_FIRST }'/>">
											<input type="hidden" name="moblphon01" value="<c:out value='${list.MOBLPHON01 }'/>">
											<input type="hidden" name="moblphon02" value="<c:out value='${list.MOBLPHON02 }'/>">
											<input type="hidden" name="moblphon03" value="<c:out value='${list.MOBLPHON03 }'/>">
											<input type="hidden" name="registerGender" value="<c:out value='${list.REGISTER_GENDER }'/>">
											<input type="hidden" name="registerNm" value="<c:out value='${list.REGISTER_NM }'/>">
											<input type="hidden" name="centerCd" value="<c:out value='${list.CENTER_CD }'/>">
											<input type="hidden" name="tmeSeq" value="<c:out value='${list.TME_SEQ }'/>">
										</td>
										<td><c:out value="${list.REGISTER_NO }"/></td>
										<td><c:out value="${list.CENTER_NM }"/></td>
										<td><c:out value="${list.REGISTER_NM}"/></td>
										
									</tr>
								</c:forEach>
							</tbody>
						</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
					</div>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->