<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">
$(function(){
	var baseInfo = {
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>"
	}	
	
	$.setValidation = function(){
		validator = $("#iForm").validate({
			ignore : "",
			rules: {
				codeId       : {required       : ['코드']},
				code         : {required       : ['상세코드']},
				codeNm       : {required       : ['상세코드명']},
				codeOrd      : {required       : ['코드순서']},
				useYn        : {required       : ['사용여부']}
			}
		});
	}
	
	$.saveProc = function(){
		if(!confirm("저장하시겠습니까?")) return;
		
		$.ajax({
			type			: "POST",
			url				: "/ncts/cmm/sys/code/codeDetailProcess.do",
			data			: $('#iForm').serialize(),
			dataType		: 'json',
			success			: function(result) {
				
				alert(result.msg);
				if(result.success == "success") $.searchAction();
			}
		});
		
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
	
	
	$.searchAction = function(){
		with(document.sForm){
			action = baseInfo.lUrl;
			target='';
			submit();
		}
	}
	
	$.initView = function(){
		$("#listBtn").goBackList($.searchAction);
		$.setValidation();
		$("#saveBtn").saveBtnOnClickEvt();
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
				<input type="hidden" id="searchKeyword2" name="searchKeyword2" class="form-control" value="<c:out value='${param.searchKeyword2}'/>"> 
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="form"     name="formType"/>
					<jsp:param value="1,2"     name="buttonYn"/>
				</jsp:include>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			</form>
		</div>
		
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			
			<div class="row">
		
				<article class="col-md-12 col-lg-12">
					<form name="iForm" id="iForm" method="post" class="smart-form"  >
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
						
						<table class="table table-bordered tb_type03">
							<colgroup>
								<col width="10%">
								<col width="*">
								<col width="10%">
								<col width="*">
								<col width="10%">
								<col width="*">
								<col width="10%">
								<col width="*">
							</colgroup>
							<tbody>
								<tr>
									<th scope="row">코드 </th>
									<td>
										<label class="select col w250 mr5">
											<select id="codeId" name="codeId">
												<option value="">선택</option>
												<c:forEach var="code" items="${codeList }" varStatus="idx">
													<option value="<c:out value='${code.CODE_ID }'/>" <c:out value="${code.CODE_ID eq result.CODE_ID ? 'selected=selected':'' }"/> ><c:out value="${code.CODE_ID_NM }"/></option>
												</c:forEach>
											</select> <i></i>
										</label>
									</td>
									<th scope="row">상세코드 </th>
									<td>
										<label class="input w250">
											<input type="text" id="code" name="code" value="<c:out value='${result.CODE}'/>" >
										</label>
									</td>
									<th scope="row">상세코드명 </th>
									<td>
										<label class="input w250">
											<input type="text" id="codeNm" name="codeNm" value="<c:out value='${result.CODE_NM}'/>">
										</label>
									</td>
									<th scope="row">상세코드 순서 </th>
									<td>
										<label class="input w250">
											<input type="text" id="codeOrd" name="codeOrd" value="<c:out value='${result.CODE_ORD}'/>">
										</label>
									</td>
								</tr>
								<tr>
									<th scope="row">상세코드 설명 </th>
									<td colspan="7">
										<label class="input w500">
											<input type="text" id="codeDc" name="codeDc" value="<c:out value='${result.CODE_DC}'/>">
										</label>
									</td>
								</tr>
								<tr>
									<th scope="row">사용여부 </th>
									<td colspan="7">
										<div class="inline-group">
											<c:forEach var="list" items="${codeMap.SYS01 }" varStatus="idx">
												<label class="radio">
													<input type="radio" value="<c:out value='${list.CODE }'/>" name="useYn" <c:out value="${result.USE_YN eq list.CODE or idx.first ? 'checked=checked' :'' }"/>><i></i><c:out value="${list.CODE_NM }"/>
												</label>
											</c:forEach>
										</div>
									</td>
								</tr>
							</tbody>
						</table>
					</form>
				</article>
				
			</div>
			
		</div>
	</section>
	

</div>