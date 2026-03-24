<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
            pop02 : "/ncts/risk2/common/agencyListPopup.do"
	}	
	
	$.setValidation = function(){
		validator = $("#iForm").validate({
			ignore : "",
			rules: {
				deptNm       : {required       : ['센터명']},
				centerCode    	: {required       : ['기관명']},
				useAt        : {required       : ['사용여부']}
			}
		});
	}
	
	$.saveProc = function(){
		if(!confirm("저장하시겠습니까?")) return;
		
		$.ajax({
			type			: "POST",
			url				: "/ncts/cmm/sys/dept/deptCenterProcess.do",
			data			: $('#iForm').serialize(),
			dataType		: 'json',
			success			: function(result) {
				
				alert(result.msg);
				if(result.success == "success") $.searchAction();					
			}
		});
		
	}
	
	$.agencyBtnOnClickEvt = function(){
    	$("#agencyBtn").on("click", function(){
    		$.popAction.width = 1200;
			$.popAction.height = 500;
			$.popAction.target = "popup02";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.sForm;
			$.popAction.init();
    	})
    }
	$.popAgencySelect = function(param){
    	document.sForm.target = "";
		$("#centerCode").val(param.schdeNmCd);
		$("#centerCodeNm").val(param.schdeNm);
	}
	
	
	$.searchAction = function(){
		with(document.sForm){
			action = baseInfo.lUrl;
			submit();
		}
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
	
	$.initView = function(){
		$("#listBtn").goBackList($.searchAction);
		$.setValidation();
		$("#saveBtn").saveBtnOnClickEvt();

        $.agencyBtnOnClickEvt();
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
				<input type="hidden" id="searchKeyword3" name="searchKeyword1" class="form-control" value="<c:out value='${param.searchKeyword1}'/>"> 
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
		
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<form name="iForm" id="iForm" method="post" class="smart-form"  >
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
						<input type="hidden" name="deptCd" value="<c:out value='${common.deptCd }'/>">
						
						<table class="table table-bordered tb_type03">
							<colgroup>
								<col width="10%">
								<col width="*">
								<col width="10%">
								<col width="*">
							</colgroup>
							<tbody>
								<tr>
									<th scope="row">센터명 </th>
									<td>
										<label class="input w250">
											<input type="text" id="deptNm" name="deptNm" class="part_dept" value="<c:out value='${result.DEPT_NM}'/>">
										</label>
									</td>
								</tr>
								<tr>
									<th scope="row">기관명 </th>
						            <td>
						            	<label class="input col w150">
											<input type="text" id="centerCodeNm" name="centerCodeNm" value="<c:out value='${result.CENTER_CODE_NM }'/>" readonly="">
											<input type="hidden" id="centerCode" name="centerCode" value="<c:out value='${result.CENTER_CODE }'/>">
										</label>
										<button class="btn btn-default" type="button" id="agencyBtn" style="margin-left: -1px;"><i class="fa fa-search" title="검색"></i></button>
									</td>
								</tr>
								<tr>
									<th scope="row">사용여부 </th>
									<td colspan="3">
										<div class="inline-group">
											<c:forEach var="list" items="${codeMap.SYS01 }" varStatus="idx">
												<label class="radio">
													<input type="radio" value="<c:out value='${list.CODE }'/>" name="useAt" <c:out value="${result.USE_AT eq list.CODE or idx.first ? 'checked=checked' :'' }"/>><i></i><c:out value="${list.CODE_NM }"/>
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
