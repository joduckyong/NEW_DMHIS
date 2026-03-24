<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">
$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "/ncts/distrauma/recvry2/distprogrs/distprgrmProgrsForm.do",
			dUrl : "/ncts/distrauma/recvry2/distprogrs/deleteProgrs.do",
			pop01: "/ncts/distrauma/recvry2/common/progrmListPopup.do",
			pop02: "/ncts/distrauma/recvry2/common/registNoListPopup.do"
	}
	
	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;
		var $selector = $(".index:checked");
		var obj = $.hiddenObj($selector);
		document.sForm.progrsSeq.value = index;
		document.sForm.progrmSeq.value = obj.progrmSeq;
		document.sForm.progrmType.value = obj.progrmType;
		
		$.ajax({
			type: 'POST',
			url: "/ncts/distrauma/recvry2/distprogrs/selectProgrsDetail.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				if(data.success == "success"){
					if(data.rs.PROGRM_TYPE=="1"){
						$("#registerList").hide();
						$("#detailTable").handlerbarsCompile($("#detail-template"), data.rs);
					}
					else{
						$("#detailTable").handlerbarsCompile($("#grpDetail-template"), data.rs);
						$("#grpDetailRegister").handlerbarsCompile($("#grpDetailRegister-template"), data.userList);
						$("#registerList").show();
					}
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
					document.sForm.progrsSeq.value = $("input.index:checked").val();
					document.sForm.progrmSeq.value = $(".tr_clr_2 .invisible input[name='progrmSeq']").val();
				} 
			}else{
				document.sForm.progrsSeq.value = "";
			}
			
			if(baseInfo.deleteKey == key){
				$.delAction(url, key);
			}else{
				if($.isNullStr($(".tr_clr_2 .invisible input[name='progrmSeq']").val()) && $.isNullStr($("#sForm #searchKeyword2").val()))
					alert("프로그램을 먼저 검색해주세요.");
				else {
					if(baseInfo.insertKey == key){
						if($("#prgcssMtrng").val() == '1'){
							alert("종결된 프로그램입니다.");
						}else{
							$.procAction(url, key);	
						}	
					}
					else{
						$.procAction(url, key);		
					}
				}
			}
		})
	}
	
	$.procAction = function(pUrl, pKey){
		with(document.sForm){
			procType.value = pKey;
			action = pUrl;
			target = '';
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
				if(data.success == "rcept02") {
					alert("의뢰접수 처리된 경험자는 등록/수정/삭제가 불가능합니다.");
					return false;
				}
				else {
					alert(data.msg);
					if(data.success == "success"){
						$.searchAction();
					}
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
			target = "";
            submit();
        }
	}
	
	$.fn.progrmSearchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.popAction.width = 1200;
			$.popAction.height = 720;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			$.popAction.init();
			
		})
	}
	
	$.popProgrmSeqChange = function(obj){
		$("#progrmSn").val(obj.progrmSn);
		$("#searchCondition2").val(obj.progrmSeq);
		$("#searchKeyword2").val(obj.grupNm);
		$("#registerSeq").val(obj.registerSeq);
		$("#progrmType").val(obj.progrmType);
		$("#compltYn").val(obj.compltYn);
		$.searchAction();
	}
	
	
	$.fn.ubiFormBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			var obj = $.hiddenObj($this.closest("tr").find(".index"));
			document.ubiForm.jrf.value = "DISTRAUMA_PROGRS02_"+ obj.progrmType +".jrf";
			document.ubiForm.progrsSeq.value = $this.data("progrsSeq");
			popUbiReport();
		})
	}
	
	$.searchCondition4OnSettings = function(){
		var searchCondition4 = $("#searchCondition4:checked");
		
		if(searchCondition4.length > 0) {
			$("#searchKeyword5").val("");
			$("#searchKeyword5").prop("readonly", true);
		} else {
			$("#searchKeyword5").prop("readonly", false);
		}
	}
	
	$.initView = function(){
		$.onClickTableTr();
		if($("#progrmType").val() == 1){
			$("#ubiForm #ubi_jrt").val("DISTRAUMA_PROGRS02_1.jrf");
		}else if($("#progrmType").val() == 2){
			$("#ubiForm #ubi_jrt").val("DISTRAUMA_PROGRS02_2.jrf");
		}
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
		$(".ubiReport").ubiFormBtnOnClickEvt();
		$("#progrmSearchBtn").progrmSearchBtnOnClickEvt();
		
		$.searchCondition4OnSettings();
		$("#searchCondition4").on("change", function(){$.searchCondition4OnSettings();})
	}
	
	$.initView();
})
</script>

		
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />
<form id="ubiForm" name="ubiForm" method="post">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	<input type="hidden" id="ubi_jrt" name="jrf" />
	<input type="hidden"  name="progrsSeq" value="" />
</form>

<!-- MAIN CONTENT -->
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="progrsSeq" id="progrsSeq"  value="">
				<input type="hidden"  name="progrmSeq" value="<c:out value='${param.searchCondition2 eq null ? "": param.searchCondition2 }'/>" />
				<input type="hidden" name="progrmType" id="progrmType"  value="<c:out value='${param.progrmType}'/>"/>
				<input type="hidden" name="progrmSn" id="progrmSn"  value="<c:out value='${param.progrmSn}'/>"/>
				<input type="hidden" name="registerSeq" id="registerSeq"  value="<c:out value='${param.registerSeq}'/>"/>
				<input type="hidden" id="prgcssMtrng"  value="<c:out value='${prgcssMtrng }'/>">
				<div class="fL wp70">
					<ul class="searchAreaBox">
						<li class="smart-form">
							    <label class="label">프로그램</label>
							</li>
						<li class="w150">
							<input type="text" id="searchKeyword2" name="searchKeyword2" value="<c:out value='${param.searchKeyword2}'/>" readonly class="form-control">
							<input type="hidden" id="searchCondition2" name="searchCondition2" value="<c:out value='${param.searchCondition2}'/>"  class="form-control">
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="progrmSearchBtn">
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>
						<li class="smart-form ml5">
						    <label class="label">경험자명</label>
						</li>
                        <li class="ml5 w120">
							<input type="text" id="registerNm" name="registerNm" value="<c:out value='${param.registerNm }'/>" class="form-control" />
						</li> 
						<li class="smart-form ml5">
						    <label class="label">등록자</label>
						</li>
						<li class="w80">
							<c:if test="${not empty searchKeyword5 and empty param.searchKeyword5}">
								<input type="text" id="searchKeyword5" name="searchKeyword5" value="<c:out value='${searchKeyword5}'/>" class="form-control">
							</c:if>
							
							<c:if test="${not empty param.searchKeyword5}">
								<input type="text" id="searchKeyword5" name="searchKeyword5" value="<c:out value='${not empty param.searchKeyword5 ? param.searchKeyword5 : ""}'/>" class="form-control">
							</c:if>
						
							<c:if test="${empty searchKeyword5 and empty param.searchKeyword5}">
								<input type="text" id="searchKeyword5" name="searchKeyword5" value="" class="form-control" readonly>
							</c:if>
						</li>
						<li class="smart-form ml5">
							<label class="checkbox checkboxCenter col"><input type="checkbox" id="searchCondition4" name="searchCondition4" value="Y" <c:out value="${param.searchCondition4 eq 'Y' ? 'checked':'' }"/>><i></i></label>
							<span class="col mt5 mr5" style="padding-left:0px;">전체</span>
						</li>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				
				<sec:authorize access="hasRole('ROLE_USER')">
					<div class="fR wp25">
						<ul class="searchAreaBox fR">
							<c:if test="${pageInfo.INSERT_AT eq 'Y' }">
								<li><button class="btn btn-primary ml2" type="button" id="saveBtn" style="display:<c:out value="${rs.REGISTER_STATE_CD_CNT eq 0 ? 'block':'none'}"/>"><i class="fa fa-edit" title="등록"></i> 등록</button></li>
							</c:if>
							<c:if test="${pageInfo.UPDATE_AT eq 'Y' }">
								<li><button class="btn btn-primary ml2" type="button" id="updBtn" style="display:<c:out value="${rs.REGISTER_STATE_CD_CNT eq 0 ? 'block':'none'}"/>"><i class="fa fa-edit" title="수정"></i> 수정</button></li>
							</c:if>
							<c:if test="${pageInfo.DELETE_AT eq 'Y' }">
								<li><button class="btn btn-danger ml2"  type="button" id="delBtn" style="display:<c:out value="${rs.REGISTER_STATE_CD_CNT eq 0 ? 'block':'none'}"/>"><i class="fa fa-cut" title="삭제"></i> 삭제</button></li>
							</c:if>
						</ul>
					</div>
				</sec:authorize>	
				
				<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_ADMIN')">
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
						<jsp:param value="list"     name="formType"/>
						<jsp:param value="2,3,4"     name="buttonYn"/>
					</jsp:include>
				</sec:authorize>					
				
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
                 
			</form>
		</div>
		<!-- Search 영역 끝 -->
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-6">
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="10%">
							<col width="40%">
							<col width="15%">
							<col width="10%">
							<col width="15%">
							<col width="20%">
						</colgroup>
						<thead>
							<tr>
								<th type="hidden" class="invisible"></th>
								<th>회기</th>
								<th>프로그램명</th>
								<th>진행일자</th>
								<th>참석자</th>
								<th>등록자</th>
								<th>리포트</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr ><td colspan="6">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="idx">
								<tr>
									<td type="hidden" class="invisible">
										<input type="checkbox" class="index" value="<c:out value='${list.PROGRS_SEQ }'/>">
										<input type="hidden" name="progrmType" value="<c:out value='${list.PROGRM_TYPE}'/>">
										<input type="hidden" name="progrmSeq" value="<c:out value='${list.PROGRM_SEQ}'/>">
										<input type="hidden" id="compltYn" value="<c:out value='${list.CURTPRCSS_YN}'/>">
									</td>
									<c:choose>
										<c:when test="${list.PROGRS_COUN_TYPE eq '01'}">
											<td><c:out value="${list.PROGRS_SN}"/></td>
										</c:when>
										<c:otherwise>
											<td><c:out value="${list.PROGRS_COUN_TYPE_TXT}"/></td>
										</c:otherwise>
									</c:choose>
									<td><c:out value="${list.GRUP_NM }"/></td>
									<td><c:out value="${list.PROGRS_DE }"/></td>
									<td><c:out value="${list.REGIST }"/></td>
									<td><c:out value="${list.REAL_FRST_USER_NM }"/></td>
									<td>
										<label class="input col ml5">
										   <button class="btn btn-primary ubiReport" type="button" data-progrs-seq="<c:out value='${list.PROGRS_SEQ }'/>"><i class="fa fa-search"></i>보고서</button>
										</label>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
				
				<article class="col-md-12 col-lg-6">
					<table class="table table-bordered tb_type03">
						<colgroup>
							<col width="14%">
							<col width="18%">
							<col width="18%">
							<col width="14%">
							<col width="18%">
							<col width="18%">
						</colgroup>
						<tbody id="detailTable">
							<tr><td colspan="6" class="textAlignCenter">항목을 선택해주세요.</td></tr>
						</tbody>
					</table>
					
					<table class="table table-bordered tb_type03" id="registerList" style="display:none">
						<colgroup>
							<col width="20%">
							<col width="15%">
							<col width="15%">
							<col width="10%">
							<col width="20%">
							<col width="10%">
							<col width="10%">
						</colgroup>
						<thead>
							<th>식별코드</th>
							<th>이름</th>
							<th>나이</th>
							<th>성별</th>
							<th>연락처</th>
							<th>VAS</th>
							<th>참석</th>
						</thead>
						<tbody id="grpDetailRegister">
							<tr><td colspan="7" class="textAlignCenter">접수자가 없습니다.</td></tr>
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

<script id="detail-template" type="text/x-handlebars-template">
{{#ifeq TEMP_YN 'Y'}}
	<tr>
		<th>저장구분</th>
		<td colspan="11">
			<font color="blue" style="font-weight: bold;">임시저장중</font>
		</td>
	</tr>
{{/ifeq}}
	<tr>
		<th>주진행자</th>
		<td colspan="3">{{EMC_ID_NM}}</td>
		<th>부진행자</th>
		<td colspan="5">{{SUB_EMC_ID_NM}}</td>
	</tr>
	<tr>
	  <th>진행형태</th>
	  <td colspan="3">
		{{#ifeq COUNSULTING_TYPE '01'}}내소{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '02'}}방문{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '03'}}화상{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '04'}}전화{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '05'}}간접{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '06'}}미접촉{{/ifeq}}
	  </td>
	  <th>상담 구분</th>
	  <td colspan="7">{{PROGRS_COUN_TYPE_TXT}}</td>
	</tr>
	<tr>
		<th>상담내용</th>
		<td colspan="11">{{safe PROGRS_CN }}</td>
	</tr>
	<tr>
		<th>VAS</th>
		<td class="text-center">
			{{#ifeq ATDRN_VAS '99'}}미파악{{/ifeq}}
			{{#ifnoteq ATDRN_VAS '99'}}{{ATDRN_VAS}}{{/ifnoteq}}
		</td>
		<th>CGI-S</th>
		<td class="text-center">
 			{{#ifeq ATDRN_CGIS '0'}}미파악{{/ifeq}}
			{{#ifnoteq ATDRN_CGIS '0'}}{{ATDRN_CGIS}}{{/ifnoteq}}
		</td>
		<th>의료기기</th>
		<td colspan="7">
			{{#ifeq ATDRN_MEDICAL_EQUIPMENT_01 'Y'}}HRV{{/ifeq}}
			{{#ifeq ATDRN_MEDICAL_EQUIPMENT_02 'Y'}}tDCS{{/ifeq}}
			{{#ifeq ATDRN_MEDICAL_EQUIPMENT_03 'Y'}}TMS{{/ifeq}}
			{{#ifeq ATDRN_MEDICAL_EQUIPMENT_04 'Y'}}기타{{/ifeq}}
		</td>
	</tr>
	<tr>
		<th rowspan="2">상담결과<br> 및 추후계획</th>
		<th>지속상담</th>
		<th>종결</th>
		<th colspan="2">연계</th>
		<th colspan="7">모니터링 동의여부</th>
	</tr>
	<tr>
		<td>{{PROGRS_GROUP_TYPE_TXT}}</td>
		<td>{{CLOSING_TYPE_TXT}}</td>
		<td colspan="2">
			<span class="col mt7 ml30 mr5">기관명 : {{CNTC_AGENCY }}</span>
			<br>
			<span class="col mt7 ml30 mr5">담당자 : {{CNTC_MANAGER }}</span>
		</td>
		<td colspan="7">
			{{#ifeq MNTRNG_AT 'Y'}}동의{{/ifeq}}
		    {{#ifeq MNTRNG_AT 'N'}}미동의{{/ifeq}}
		    {{#ifnull MNTRNG_AT}}{{/ifnull}}
		</td>
	</tr>
	<tr>
		<th>비고</th>
		<td colspan="11">{{REMARKS }}</td>
	</tr>
<tr>
	<th scope="row">첨부파일 </th>
	<td colspan="5">
		{{safe fileView}}
	</td>
</tr>
</script>

<script id="grpDetail-template" type="text/x-handlebars-template">
<tr>
		<th>주진행자</th>
		<td colspan="3">{{EMC_ID_NM}}</td>
		<th>부진행자</th>
		<td colspan="5">{{SUB_EMC_ID_NM}}</td>
	</tr>
	<tr>
	  <th>진행형태</th>
	  <td colspan="3">
		{{#ifeq COUNSULTING_TYPE '01'}}내소{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '02'}}방문{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '03'}}화상{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '04'}}전화{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '05'}}간접{{/ifeq}}
		{{#ifeq COUNSULTING_TYPE '06'}}미접촉{{/ifeq}}
	  </td>
	  <th>상담 구분</th>
	  <td colspan="7">{{PROGRS_COUN_TYPE_TXT}}</td>
	</tr>
	<tr>
		<th>상담내용</th>
		<td colspan="11">{{safe PROGRS_CN }}</td>
	</tr>
	<tr>
		<th rowspan="2">상담결과<br> 및 추후계획</th>
		<th>지속상담</th>
		<th>종결</th>
		<th colspan="2">연계</th>
		<th colspan="7">모니터링 동의여부</th>
	</tr>
	<tr>
		<td>{{PROGRS_GROUP_TYPE_TXT}}</td>
		<td>{{CLOSING_TYPE_TXT}}</td>
		<td colspan="2">
			<span class="col mt7 ml30 mr5">기관명 : {{CNTC_AGENCY }}</span>
			<br>
			<span class="col mt7 ml30 mr5">담당자 : {{CNTC_MANAGER }}</span>
		</td>
		<td colspan="7">
			{{#ifeq MNTRNG_AT 'Y'}}동의{{/ifeq}}
		    {{#ifeq MNTRNG_AT 'N'}}미동의{{/ifeq}}
		    {{#ifnull MNTRNG_AT}}{{/ifnull}}
		</td>
	</tr>
	<tr>
		<th>비고</th>
		<td colspan="11">{{REMARKS }}</td>
	</tr>
<tr>
	<th scope="row">첨부파일 </th>
	<td colspan="5">
		{{safe fileView}}
	</td>
</tr>
</script>

<script id="grpDetailRegister-template" type="text/x-handlebars-template">
{{#if .}}
{{#each .}}
	<tr>
		<td>{{REGISTER_NO}} </td>
		<td>{{REGISTER_NM}} </td>
		<td>{{REAL_AGE}} </td>
		<td>{{REGISTER_GENDER_TXT}} </td>
		<td>{{REGISTER_HP1}}</td>
		<td>{{ATDRN_VAS}}</td>
		<td>{{ATNDNC_STAT_TXT}}</td>
	</tr>
{{/each}}

{{else}}
<tr><td colspan="6" class="textAlignCenter">접수자가 없습니다.</td></tr>
{{/if}}
</script>