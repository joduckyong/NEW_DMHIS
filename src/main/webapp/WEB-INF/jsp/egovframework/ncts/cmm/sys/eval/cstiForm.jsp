<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<script type="text/javascript">


$(function(){
	$.initView = function(){
		$("#searchBtn").on("click", function(){
			$.ajax({
				type			: "POST",
				url				: "/ncts/cmm/sys/eval/selectCstiView.do",
				data			: $('#sForm').serialize(),
				dataType		: 'json',
				success			: function(result) {
					var csti = $("#searchKeyword1").val();
					if(!$.isNullStr(csti)){
						$("article").load(csti);
					}
				}
			});
		});

		$("#centerCd").on("change",function(){
			$.ajax({
				type			: "POST",
				url				: "/ncts/cmm/sys/eval/selectCstiList.do",
				data			: $('#sForm').serialize(),
				dataType		: 'json',
				success			: function(result) {
                    $("#searchKeyword1").handlerbarsCompile($("#evaltype-template"), result.cstiList);
				}
			});
		});
	}
	
	$.initView();
})
</script>

<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />

<!-- MAIN CONTENT -->
<div id="content">

	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<div class="fL wp50">
					<ul class="searchAreaBox">
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="smart-form">
							    <label class="label">센터명</label>
							</li>
							<li class="w150 mr5">
								<select id="centerCd" name="centerCd" class="form-control">
									<option value="">선택</option>
									<c:forEach var="center" items="${centerList }" varStatus="idx">
										<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
									</c:forEach>
								</select> <i></i>
							</li>
						</sec:authorize>
						<li class="smart-form">
						    <label class="label">카테고리명</label>
						</li>
						<li class="w150 mr5">
							<select id="searchKeyword1" name="searchKeyword1" class="form-control">
								<option value="">선택</option>
								<c:forEach var="csti" items="${cstiList }" varStatus="idx">
									<option value="<c:out value='${csti.URL}'/>"><c:out value="${csti.EVAL_NM }"/></option>
								</c:forEach>
							</select> <i></i>
						</li>
						<li class="ml10">
							<button id="searchBtn" class="btn btn-primary searchReset" type="button"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>

				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			
                 
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->
<script id="evaltype-template" type="text/x-handlebars-template">
{{#if .}}
	<option value="">선택</option>
{{#each .}}
	<option value="{{ EVAL_URL }}">{{ EVAL_NM }}</option>
{{/each}}
{{else}}
	<option value="">선택</option>
{{/if}}
</script>