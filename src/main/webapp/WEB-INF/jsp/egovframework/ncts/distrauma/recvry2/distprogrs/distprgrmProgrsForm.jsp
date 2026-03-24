<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	// ckEditor Height 설정
	
	var baseInfo = {
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>"
	}	
	
	$.saveProc = function(){
		$.saveLoadProc();
	}
	
	$.saveTempProc = function(){
		$.saveLoadTempProc();
	}
	
	$.searchAction = function(){
		with(document.sForm){
			action = baseInfo.lUrl;
			target=""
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
	
	$.fn.saveTempBtnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.saveTempProc();	
		})
	}
	
	$.initView = function(){
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#listBtn").goBackList($.searchAction);
		$("#saveBtn").saveBtnOnClickEvt();
		$("#saveTempBtn").saveTempBtnClickEvt();
	
		if("<c:out value='${common.baseType[1].key() }'/>" == "<c:out value='${common.procType}'/>"){
			if("<c:out value='${common.progrmType}'/>"=="1"){
				$("article").first().load("/ncts/distrauma/recvry2/progrs2/progrs02.do",{"returnUrl":baseInfo.lUrl,"procType":"<c:out value='${common.baseType[1].key() }'/>","progrsSeq":"<c:out value='${common.progrsSeq}'/>","progrmSeq":"<c:out value='${common.progrmSeq}'/>","progrmType":"<c:out value='${common.progrmType}'/>", "<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>" });
			}else if("<c:out value='${common.progrmType}'/>"=="2"){
				$("article").first().load("/ncts/distrauma/recvry2/progrs2/grpProgrs02.do",{"returnUrl":baseInfo.lUrl,"procType":"<c:out value='${common.baseType[1].key() }'/>","progrsSeq":"<c:out value='${common.progrsSeq}'/>","progrmSeq":"<c:out value='${common.progrmSeq}'/>","progrmType":"<c:out value='${common.progrmType}'/>", "<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>" });
			}
		}else{
			if("<c:out value='${common.progrmType}'/>"=="1"){
				$("article").first().load("/ncts/distrauma/recvry2/progrs2/progrs02.do",{"returnUrl":baseInfo.lUrl,"procType":"<c:out value='${common.baseType[0].key() }'/>","progrmSeq":"<c:out value='${common.progrmSeq}'/>","progrmType":"<c:out value='${common.progrmType}'/>", "<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>" });
			}else if("<c:out value='${common.progrmType}'/>"=="2"){
				$("article").first().load("/ncts/distrauma/recvry2/progrs2/grpProgrs02.do",{"returnUrl":baseInfo.lUrl,"procType":"<c:out value='${common.baseType[0].key() }'/>","progrmSeq":"<c:out value='${common.progrmSeq}'/>","progrmType":"<c:out value='${common.progrmType}'/>", "<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>" });
			}
		}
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
				<input type="hidden" name="progrmType" id="progrmType"  value="<c:out value='${param.progrmType}'/>" />
				<input type="hidden" id="searchKeyword2" name="searchKeyword2" value="<c:out value='${param.searchKeyword2}'/>" />
				<input type="hidden" id="searchCondition2" name="searchCondition2" value="<c:out value='${param.searchCondition2}'/>" />
				
				<div class="fL wp50">
					<ul class="searchAreaBox">
					</ul>
				</div>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="form"     name="formType"/>
					<jsp:param value="1,2,10"     name="buttonYn"/>
				</jsp:include>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<%-- <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" /> --%>
		
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type03">
						<colgroup>
							<col width="30%">
							<col width="70%">
						</colgroup>
						<tbody>
							<tr>
								<td colspan="2">
									프로그램을 검색하시기 바랍니다.
								</td>
							</tr>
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
