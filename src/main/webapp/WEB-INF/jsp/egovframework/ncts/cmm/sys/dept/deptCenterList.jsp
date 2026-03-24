<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">


$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/cmm/sys/dept/deptCenterList.do",
			fUrl : "/ncts/cmm/sys/dept/deptCenterForm.do",
			dUrl : "/ncts/cmm/sys/dept/deptCenterProcess.do"
	}
	
	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;
		document.sForm.deptCd.value = index;
	}
	
	$.fn.procBtnOnClickEvt = function(url, key){
		var _this = $(this);
		_this.on("click", function(){
			if(baseInfo.insertKey != key){
				if($("input.index:checked").size() <= 0) {
					alert("항목을 선택하시기 바랍니다.");
					return false;
				}else{
					document.sForm.deptCd.value = $("input.index:checked").val();
				} 
			}else{
				document.sForm.deptCd.value = "";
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
			url: pUrl,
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
            submit();
        }
	}
	
	
	$.initView = function(){
		$.onClickTableTr();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
	}
	
	$.initView();
})
</script>

		
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />


<div id="content">

	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<section id="widget-grid" class="">
		
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="searchKeyword2" class="form-control" value="<c:out value='${param.searchKeyword2}'/>"> 
				<input type="hidden" name="searchKeyword3" class="form-control" value="<c:out value='${param.searchKeyword3}'/>"> 
				<input type="hidden" name="searchKeyword4" class="form-control" value="<c:out value='${param.searchKeyword4}'/>"> 
				<input type="hidden" name="deptCd" id="deptCd"  value="">
				<div class="fL wp50">
					<ul class="searchAreaBox">
					
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="smart-form">
							    <label class="label">센터명</label>
							</li>
							<li class="w150 ml5">
								<input id="searchKeyword1" name="searchKeyword1" class="form-control" value="<c:out value='${param.searchKeyword1}'/>"> 
							</li>
							<li class="ml10">
								<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
							</li>
						</sec:authorize>
						<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
							<li class="smart-form">
							    <label class="label">센터명</label>
							</li>
							<li class="smart-form">
								<input type="hidden" name="searchKeyword1" value="<sec:authentication property="principal.centerId"/>" >
								<label class="label"><sec:authentication property="principal.centerNm"/></label>
							</li>
						</sec:authorize>
					</ul>
				</div>
				
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="list"     name="formType"/>
					<jsp:param value="1,3,4"     name="buttonYn"/>
				</jsp:include>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			
                 
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="33%">
							<col width="33%">
                            <col width="*">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th>센터코드</th>
								<th>센터명</th>
								<th>사용유무</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr ><td colspan="3">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="idx">
								<tr>
									<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${list.DEPT_CD }'/>"></td>
									<td><c:out value="${list.DEPT_CD }"/></td>
									<td><c:out value="${list.DEPT_NM }"/></td>
									<td><c:out value="${list.USE_AT }"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
			</div>
			
		</div>
	</section>
	

</div>
