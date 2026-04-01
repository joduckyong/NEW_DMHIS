<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	
	var baseInfo = {
			lUrl : "/ncts/recvry2/archive/consultBodyList.do",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
	}
	
	$.searchAction = function(){
		with(document.sForm){
			action = baseInfo.lUrl;
			target = '';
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
	
	$.saveProc = function(){
		if(!confirm("저장하시겠습니까?")) return;
		
		
		$("#iForm").ajaxForm({
			type: 'POST',
			url: "/ncts/recvry2/archive/consultBodyProcess.do",
			dataType: "json",
			success: function(result) {
				alert(result.msg);
				if(result.success == "success") location.replace(baseInfo.lUrl);	
			}
        });

        $("#iForm").submit();
		
	}
	
	$.initView = function(){
		$("#saveBtn").saveBtnOnClickEvt();
		$("#listBtn").goBackList($.searchAction);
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
          		<input type="hidden" id="archiveSeq" name="archiveSeq" value="<c:out value='${result.ARCHIVE_SEQ}'/>"/>
				<div class="fL wp50">
					<ul class="searchAreaBox">
					</ul>
				</div>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="form"     name="formType"/>
					<jsp:param value="1,2,3"     name="buttonYn"/>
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
					<form name="iForm" id="iForm" method="post" class="smart-form" enctype="multipart/form-data">
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
						<input type="hidden" id="archiveSeq" name="archiveSeq" value="<c:out value='${result.ARCHIVE_SEQ}'/>"/>
						<input type="hidden" name="atchFileId" value="<c:out value='${result.ATCH_FILE_ID }'/>">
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
						<tbody>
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
								<td><label class="input"><input type="text" id="registerNo" name="registerNo" value="<c:out value='${result.REGISTER_NO eq "" || empty result.REGISTER_NO ? "P" : result.REGISTER_NO }'/>" ></label></td>
								<td><label class="input"><input type="text" id="registerNm" name="registerNm" value="<c:out value='${result.REGISTER_NM }'/>" ></label></td>
								<td><label class="input"><input type="text" id="registerStaDe" name="registerStaDe" value="<c:out value='${result.REGISTER_STA_DE }'/>" ></label></td>
								<td><label class="input"><input type="text" id="registerEndDe" name="registerEndDe" value="<c:out value='${result.REGISTER_END_DE }'/>" ></label></td>
								<td><label class="input"><input type="text" id="registerTel" name="registerTel" value="<c:out value='${result.REGISTER_TEL }'/>" ></label></td>
								<td><label class="input"><input type="text" id="registerGender" name="registerGender" value="<c:out value='${result.REGISTER_GENDER }'/>" ></label></td>
								<td><label class="input"><input type="text" id="registerBirthday" name="registerBirthday" value="<c:out value='${result.REGISTER_BIRTHDAY }'/>" ></label></td>
							</tr>
							<tr>
								<th>거주지</th>
								<td colspan="6"><label class="input"><input type="text" id="registerAddr" name="registerAddr" value="<c:out value='${result.REGISTER_ADDR }'/>" ></label></td>
							</tr>
							<tr>
								<th scope="row">센터 </th>
								<td colspan="6">
									<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
										<label class="select col w150 mr5">
											<select id="centerCd" name="centerCd">
												<option value="">선택</option>
												<c:forEach var="center" items="${centerList }" varStatus="idx">
													<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq result.CENTER_CD ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
												</c:forEach>
											</select> <i></i>
										</label>
									</sec:authorize>
									<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
										<input type="hidden" name="centerCd" value="<sec:authentication property="principal.centerId"/>" >
										<sec:authentication property="principal.centerNm"/>
									</sec:authorize>	
								</td>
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
								<td><label class="input"><input type="text" id="registerChannel" name="registerChannel" value="<c:out value='${result.REGISTER_CHANNEL }'/>" ></label></td>
								<td><label class="input"><input type="text" id="registerDise" name="registerDise" value="<c:out value='${result.REGISTER_DISE }'/>" ></label></td>
								<td><label class="input"><input type="text" id="registerDiseType" name="registerDiseType" value="<c:out value='${result.REGISTER_DISE_TYPE }'/>" ></label></td>
								<td colspan="4"><label class="input"><input type="text" id="programNm" name="programNm" value="<c:out value='${result.PROGRAM_NM }'/>" ></label></td>
							</tr>
							<tr>
								<td colspan="7"></td>
							</tr>
							<tr>
								<th>동의서</th>
								<td colspan="6">
									<c:out value="${markup.markup1 }" escapeXml="false"/>
								</td>
							</tr>
							<tr>
								<th>상담일지</th>
								<td colspan="6">
									<c:out value="${markup.markup2 }" escapeXml="false"/>
								</td>
							</tr>
							<tr>
								<th>심리검사보고서</th>
								<td colspan="6">
									<c:out value="${markup.markup3 }" escapeXml="false"/>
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
