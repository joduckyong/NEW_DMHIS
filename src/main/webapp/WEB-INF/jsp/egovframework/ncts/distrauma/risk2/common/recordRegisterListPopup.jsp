<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/distrauma/risk2/common/recordRegisterListPopup.do",
			sUrl : "/ncts/distrauma/risk2/common/recordRegisterListPopup.do"
	}
	
	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;
		document.sForm.registerSeq.value = index;
		$.ajax({
			type: 'POST',
			url: "/ncts/distrauma/risk2/common/selectFamilyList.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				if(data.success == "success"){
					$("#famList").handlerbarsCompile($("#family-template"), data.rsList);
				}
			}
		})
	}
	
	$.fn.procBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $selector = $(".index:checked");
			var obj = $.hiddenObj($selector);
			obj.searchCondition2 = $("#searchCondition2").val();
			self.opener.$.popRegisterSeqChange(obj);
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
	
	$.fn.orderBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			var orderSeq = $(this).data("orderSeq");
			$("#orderSeq").val(orderSeq);
			$.searchAction();
		})
	}
	
	$.fn.addNotSzBtnBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$("input[name='procType']").val(baseInfo.insertKey);		
			$.ajax({
				type: 'POST',
				url: "/ncts/distrauma/risk2/spt/insertNotSzProcess.do",
				data: $("#sForm").serialize(),
				dataType: "json",
				success: function(data) {
					if(data.success == "success"){
						$.searchAction();
					}
				}
			})
			alert("추가 입력되었습니다.");
		})
	}
	
	$.initView = function(){
		$.onClickTableTr();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#addNotSzBtn").addNotSzBtnBtnOnClickEvt();
		$("#selectBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$(".orderBtn").orderBtnOnClickEvt();
		$(".devNum").onlyNumber(11);
		
		$(".devNum").on("change ", function(){
			var $this = $(this);
			var inputVal = $this.val(); 
			inputVal = inputVal.replace(/[^0-9]/g, "");
			
			$this.val(inputVal);
		})
		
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
				<input type="hidden" name="registerSeq" value="">
				<input type="hidden" id="distSeq" name="distSeq" value="<c:out value='${param.searchCondition1}'/>">
          		<input type="hidden" id="seSeq" name="seSeq" value="<c:out value='${param.seSeq}'/>">
          		<input type="hidden" id="distType" name="distType" value="<c:out value='${param.distType}'/>">
          		<input type="hidden" id="distTypeFrm" name="distTypeFrm" value="<c:out value='${param.distTypeFrm}'/>">
          		<input type="hidden" id="orderSeq" name="orderSeq" value="<c:out value='${param.orderSeq}'/>" value="1">
				<div class="fL wp70">
					<div>
						<ul class="searchAreaBox">
							<li class="smart-form">
							    <label class="label">재난명</label>
							</li>
							<li class="w150">
								<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${paginationInfo.searchKeyword1}'/>" class="form-control" readonly/>
								<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>" class="form-control">	
							</li>
							<li class="smart-form ml5">
							    <label class="label">구분</label>
							</li>
							<li>
								<label class="select col w80 mr5">
									<select id="searchCondition2" name="searchCondition2" class="form-control">
										<option value="">선택</option>
										<c:forEach var="list" items="${selist }">
											<option value="<c:out value='${list.SE_SEQ}'/>" <c:out value="${list.SE_SEQ eq param.searchCondition2 ? 'selected=selected':'' }"/> ><c:out value="${list.SE }"/></option>
										</c:forEach>
									</select> <i></i>
								</label>
							</li>
							<li class="smart-form ml5">
							    <label class="label">대상자명</label>
							</li>
							<li class="w100">
								<input type="text" id="searchKeyword11" name="searchKeyword11" value="<c:out value='${paginationInfo.searchKeyword11}'/>" class="form-control"/>
							</li>
							<li class="smart-form ml5">
							    <label class="label">휴대폰</label>
							</li>
							<li class="w100">
								<input type="text" id="searchKeyword4" name="searchKeyword4" value="<c:out value='${paginationInfo.searchKeyword4}'/>" class="form-control devNum"/>
							</li>
							<li class="smart-form ml5">
							    <label class="label">상담자</label>
							</li>
							<li class="w100">
								<input type="text" id="searchKeyword5" name="searchKeyword5" value="<c:out value='${paginationInfo.searchKeyword5}'/>" class="form-control"/>
							</li>
						</ul>
					</div>
				</div>
				<div class="fR wp30">
					<ul class="searchAreaBox fR">
					<c:if test="${param.searchCondition6 eq 7 and param.searchCondition7 eq 2}">
						<li>
							<button class="btn btn-danger" type="button" id="addNotSzBtn"><i class="fa fa-search"></i>미파악 추가</button>
						</li>
						</c:if>
						<li>
							<button class="btn btn-primary ml2" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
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
								<col width="5%">
								<col width="9%">
								<col width="11%">
								<col width="11%">
	                            <col width="14%">
	                            <col width="12%">
	                            <col width="14.2857%">
	                            <col width="*">
							</colgroup>
							<thead>
								<tr>
									<th class="invisible"></th>
									<th>연번</th>
									<th>등록일</th>
									<th>이름 <button class="btn btn-primary ml2 orderBtn" type="button" data-order-seq="1"><i class="fa fa-edit" title="정렬"></i>정렬</button></th>
									<th>성별 <button class="btn btn-primary ml2 orderBtn" type="button" data-order-seq="2"><i class="fa fa-edit" title="정렬"></i>정렬</button></th>
									<th>생년월일 <button class="btn btn-primary ml2 orderBtn" type="button" data-order-seq="3"><i class="fa fa-edit" title="정렬"></i>정렬</button></th>
									<th>연락처 <button class="btn btn-primary ml2 orderBtn" type="button" data-order-seq="4"><i class="fa fa-edit" title="정렬"></i>정렬</button></th>
									<th>상담자</th>
									<th>대상자연번</th>
									<th>경험자구분</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist }">
									<tr ><td colspan="7">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist }" varStatus="idx">
									<tr>
										<td class="invisible">
											<input type="checkbox" class="index" value="<c:out value='${list.REGISTER_SEQ  }'/>">
											<input type="hidden" name="registerSeq" value="<c:out value='${list.REGISTER_SEQ  }'/>">
											<input type="hidden" name="registerNo" value="<c:out value='${list.REGISTER_NO  }'/>">
											<input type="hidden" name="registerNm" value="<c:out value='${list.REGISTER_NM  }'/>">
										</td>
										<td><fmt:formatNumber value="${list.ROWNUM}" pattern="0"/></td>
										<td><c:out value="${list.REGISTER_DE}"/></td>
										<td><c:out value="${list.REGISTER_NM}"/></td>
										<td><c:out value="${list.REGISTER_GENDER_TXT}"/></td>
										<td><c:out value="${list.REGISTER_BIRTHDAY}"/></td>
										<td><c:out value="${list.REGISTER_HP1}"/></td>
										<td><c:out value="${list.FRST_REGISTER_NM }"/></td>
										<td><c:out value="${list.REGISTER_NO }"/></td>
										<td>
											<c:choose>
													<c:when test="${list.REGISTER_REL1 eq 'Y'}"><c:set var="relType" value="1차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL2 eq 'Y'}"><c:set var="relType" value="2차 경험자(1차경험자사망)"/></c:when>
													<c:when test="${list.REGISTER_REL3 eq 'Y'}"><c:set var="relType" value="2차 경험자(1차경험자생존)"/></c:when>
													<c:when test="${list.REGISTER_REL21 eq 'Y'}"><c:set var="relType" value="3차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL4 eq 'Y'}"><c:set var="relType" value="4차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL12 eq 'Y'}"><c:set var="relType" value="5차 경험자"/></c:when>
												</c:choose><c:out value="${relType}"/>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
					</div>
				</article>
				
				<article class="col-md-12 col-lg-12">
					<div class="article_medical" id="pList" >
					<h4 class="mb10 ml10">※가족관계 리스트</h4>
						<table class="table table-bordered tb_type01 listtable">
							<colgroup>
								<col width="25%">
	                            <col width="25%">
	                            <col width="25%">
	                            <col width="25%">
							</colgroup>
							<thead>
								<tr>
									<th class="invisible"></th>
									<th>이름</th>
									<th>성별</th>
									<th>생년월일</th>
									<th>연락처 </th>
								</tr>
							</thead>
							<tbody id="famList">
								<tr ><td colspan="4">데이터가 없습니다.</td></tr>
							</tbody>
						</table>
					</div>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->

<script id="family-template" type="text/x-handlebars-template">
{{#if .}}
{{#each .}}
	<tr>
		<td>{{REGISTER_NM}}</td>
		<td>{{REGISTER_GENDER_TXT}}</td>
		<td>{{REGISTER_BIRTHDAY}}</td>
		<td>{{REGISTER_HP1}}</td>
	</tr>
{{/each}}
{{else}}
	<tr class="noData">                           
		<td colspan="4">등록된 가족이 없습니다.</td>             
	</tr>
{{/if}}
</script>