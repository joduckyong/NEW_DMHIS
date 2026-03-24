<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/JavaScript" src="<c:url value='/html/com/cmm/utl/ckeditor/ckeditor.js' />?<c:out value='${currentTimeMillis}'/>"></script>
<script type="text/JavaScript" src="<c:url value='/js/egovframework/ckeditFun.js' />"></script>
<script type="text/javascript">
var _pop;

$(function(){
	// ckEditor Height 설정
	CKEDITOR.replace('grupGoal',{height : 200});
	
	var baseInfo = {
			lUrl : "/ncts/distrauma/recvry2/distprgrm/distprgrmRegistList.do",
			fUrl : "/ncts/distrauma/recvry2/distprgrm/distprgrmRegistList.do",
			pop01 : "/ncts/distrauma/recvry2/common/recvry2ListPopup4.do", 
			pop02 : "/ncts/distrauma/risk2/common/emcIdListPopup.do"
	}	
	
	$.setValidation = function(){
		validator = $("#iForm").validate({
			ignore : "",
			rules: {
                progrmSe    		: {required       : ['프로그램 구분']},
                grupNm    			: {required       : ['프로그램명']},
                //centerCd    		: {required       : ['센터CD']}
			}
		});
	}
	
	$.saveProc = function(){
		if(!confirm("저장하시겠습니까?")) return;
		
		makeSnapshot(document.iForm, "grupGoal");
		
		$.beforSubmitRenameForModelAttribute();
		
		  if($.isNullStr($(".registerSeq").val())){
			alert("신청자를 추가하시기 바랍니다.");
			return;
		}
		
		
		$("#iForm").ajaxForm({
			type: 'POST',
			url: "/ncts/distrauma/recvry2/distprgrm/registProcess.do",
			dataType: "json",
			success: function(result) {
				if(result.success == "rcept02") {
					alert("의뢰접수 처리된 경험자는 등록/수정/삭제가 불가능합니다.");
					return false;
				} else {
					alert(result.msg);
					if(result.success == "success") $.searchAction();
				}				
				
			}
        });

        $("#iForm").submit();
		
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
	
	$.fn.searchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.popAction.width = 1200;
			$.popAction.height = 400;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			_pop = $.popAction.init();
		})
	}
	
	$.fn.registerTableDelOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			$this.parent().parent().parent().remove();
		})
	}
	
	$.fn.registerDelOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			$.ajax({
				type			: "POST",
				url				: "/ncts/distrauma/recvry2/distprgrm/deleteAtdrn.do",
				data			: {
									atdrnSeq : $this.parent().parent().find(".atdrnSeq").val(),
									progrmSeq : $this.parent().parent().find(".progrmSeq").val(),
									registerSeq : $this.parent().parent().find(".registerSeq").val(),
									roleManageYn: $("#sForm input[name='roleManageYn']").val(),
									"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>",
									"procType" : "<c:out value='${common.baseType[1].key() }'/>"
				},
				dataType		: 'json',
				success			: function(result) {
					if(result.success == "success") {
						$("#registerList").handlerbarsCompile($("#addRegisterList-template"),result.registerList);
				        $(".registerDel").off().registerDelOnClickEvt();
					} else {
						if(result.success == "rcept02") {
							alert("의뢰접수 처리된 신청자는 등록/수정/삭제가 불가능합니다.");
							return false;
						}
						else if (confirm(result.msg) == true) {
							if (confirm("삭제 하시겠습니까?") == true) {
					            //가입
								$.ajax({
									type			: "POST",
									url				: "/ncts/distrauma/recvry2/distprgrm/deleteAtdrn2.do",
									data			: {
														atdrnSeq : $this.parent().parent().find(".atdrnSeq").val(),
														progrmSeq : $this.parent().parent().find(".progrmSeq").val(),
														registerSeq : $this.parent().parent().find(".registerSeq").val(),
														roleManageYn: $("#sForm input[name='roleManageYn']").val(),
														"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>",
														"procType" : "<c:out value='${common.baseType[1].key() }'/>"
									},
									dataType		: 'json',
									success			: function(result) {
										if(result.success == "success") {
											with(document.sForm){
												action = baseInfo.fUrl;
												target = '';
												submit();
											}
										} else if(result.success == "rcept02") {
											alert("의뢰접수 처리된 신청자는 등록/수정/삭제가 불가능합니다.");
											return false;
										}
									
									}
								});
					        } else {
					        	return false;//거절
					        }
				        } else {
				        	return false;    //거절
				        }
					}
				}
			});
		})
	}
	
	$.popRegisterNoChange = function(arr){
		
		_pop.close();
		var progrmType = $("input[name='progrmType']:checked").val();
		var dupStat=true;
		var obj;
		var registerNoArr = $("#registerList .registerSeq").map(function(){
			return $(this).val();
		});
		if(progrmType == '1'){
			if(registerNoArr.length  > 0){
				alert("한명이상 등록할 수 없습니다.");
				return false;
			}
			
			if(arr.length > 1) {
				alert("한명이상 등록할 수 없습니다.");	
				return false;
			}
			
			obj = arr[0];
		}else{
			obj = $(arr).filter(function(i,v){
				return $.inArray(v.registerSeq,registerNoArr) == -1;
			});
		}
		
		if('1'== progrmType){
			obj.real = obj.realAge;
			$("#registerList").handlerbarsAppendCompile($("#addRegister-template"),obj);
	        $(".registerTableDel").off().registerTableDelOnClickEvt();
		}else if('2'==progrmType){
			$(obj).each(function(){
				this.real = this.realAge;
				$("#registerList").handlerbarsAppendCompile($("#addRegister-template"),this);
		        $(".registerTableDel").off().registerTableDelOnClickEvt();	
			})
		}
	}
	
	$.beforSubmitRenameForModelAttribute = function() {
		$("#iForm [name='atdrnList.registerSeq']").each(function(index){$(this).attr("name","atdrnList["+index+"].registerSeq");});
		$("#iForm [name='atdrnList.registerNo']").each(function(index){$(this).attr("name","atdrnList["+index+"].registerNo");});
		$("#iForm [name='atdrnList.registerNm']").each(function(index){$(this).attr("name","atdrnList["+index+"].registerNm");});
		$("#iForm [name='atdrnList.registerGender']").each(function(index){$(this).attr("name","atdrnList["+index+"].registerGender");});
		$("#iForm [name='atdrnList.registerBirthday']").each(function(index){$(this).attr("name","atdrnList["+index+"].registerBirthday");});
		$("#iForm [name='atdrnList.registerHp1']").each(function(index){$(this).attr("name","atdrnList["+index+"].registerHp1");});
	}
	
	$.afterSubmitRenameForView = function() {
		$('[name^="atdrnList"]').each(function(index) { var orgName = $(this).attr("name");$(this).attr("name", orgName.replace(/\[[0-9]\]/g, ''));});
	}
	
	$.progrmTypeSetting = function() {
		var radioBtnVal = $("input[name='progrmType']:checked").val();
		var progrmSeRadio = $("input[name='progrmSe']:checked").val();
		var indiRadio = $(".prm01").find("input[name='progrmSe']");
		var grpRadio = $(".prm02").find("input[name='progrmSe']");
		
		if(radioBtnVal == '1') {
			$(".prm01").show();
			$(".indiPrm").attr("disabled",false);
			$(".prm02").hide();
			$(".grpPrm").attr("disabled",true);
			
			if(progrmSeRadio == '02') {
				grpRadio.prop("checked", false);
				indiRadio.eq(0).prop("checked", true);
			}
			else if(progrmSeRadio == '03') {
				grpRadio.prop("checked", false);
				indiRadio.eq(1).prop("checked", true);
			}
			
		}
		else {
			$(".prm02").show();
			$(".grpPrm").attr("disabled",false);
			$(".prm01").hide();
			$(".indiPrm").attr("disabled",true);
		}
	}
	
	$.fn.progrmTypeChangeEvt = function(){
		var _this = $(this);
		_this.on("change", function(){
			var progrmSe = $("input[name='progrmSe']");
			progrmSe.prop("checked", false);	
			$.progrmTypeSetting();
		})
	}
	
	$.emcBtnOnClickEvt = function(){
    	$("#emcBtn").on("click", function(){
    		$.popAction.width = 1200;
			$.popAction.height = 500;
			$.popAction.target = "popup02";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.sForm;
			$.popAction.init();
    	})
    }
	$.popEmcIdSelect = function(param){
    	document.sForm.target = "";
		$("#emcId").val(param.userId);
		$("#emcNm").val(param.userNm);
		$("#emcJob").val(param.userQualf);
		$("#emcJobNm").val(param.userQualfNm);
	}
	
	
	$.initView = function(){
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#listBtn").goBackList($.searchAction);
		$.setValidation();
		$.emcBtnOnClickEvt();
		$("#saveBtn").saveBtnOnClickEvt();	
		$(".registerDel").registerDelOnClickEvt();
		$("#addBtn").searchBtnOnClickEvt();		
		$(".onlyNum").onlyNumber(2);		
		$.progrmTypeSetting();
		$("input[name='progrmType']").progrmTypeChangeEvt();		
		
		 var progrmSe1 = $("#progrmSe1").val();
		 var seq = "<c:out value='${result.SE_SEQ}'/>"; 
		
		 $("#progrmSe1").change(function(){
				var $this = $(this);
				 $.getJSON('/ncts/distrauma/recvry2/distprgrm/disasterSeList.do', { progrmSe1 : $this.val()  }, function(data) {
					 var $combo = $("#progrmSe2");
					 $combo.empty();
					 $combo.append('<option value="">중분류</option>');
					
					 $.each(data, function(i, v){
						 var $option = $("<option></option>");
						 $option.val(v.CODE);
						 $option.text(v.CODE_NM);					 
						 $combo.append($option);
					 })
				 }); 
			});
		 
		 $.getJSON('/ncts/distrauma/recvry2/distprgrm/disasterSeList.do', { progrmSe1 : progrmSe1  }, function(data) {
			 var $combo = $("#progrmSe2");
			 $combo.empty();
			 $combo.append('<option value="">중분류</option>');
			 
			 var seq = "<c:out value='${result.PROGRM_SE_02}'/>"; 
			 
			 $.each(data, function(i, v){
				 var $option = $("<option></option>");
				 var seq = "<c:out value='${result.PROGRM_SE_02}'/>"; 
				 $option.val(v.CODE);
				 $option.text(v.CODE_NM);
				 
				  if(!$.isNullStr(seq)){
						if(seq == v.CODE){
							$option.attr("selected",true);
						}
				  } 
				 $combo.append($option);
			 })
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
          		<input type="hidden" name="distSeq" id="distSeq"  value="<c:out value='${param.searchCondition1}'/>">
          		<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>" />
          		<input type="hidden" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>" />
          		<input type="hidden" class="teamCd" value="<sec:authentication property="principal.teamCd"/>" >
          		<input type="hidden"  name="wideArea"  class="wideArea" value="<sec:authentication property="principal.wideArea"/>" >
          		<input type="hidden" name="groupId" id="groupId"  value="">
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
		<!-- Search 영역 끝 -->
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<form name="iForm" id="iForm" method="post" class="smart-form" enctype="multipart/form-data">
						<article class="col-md-6 col-lg-6" style="margin-right: 70px;">
							<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
							<input type="hidden" id="grupGoalSnapshot" name="grupGoalSnapshot">
							<input type="hidden" name="distSeq" id="distSeq"  value="<c:out value='${param.searchCondition1}'/>">
			          		<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>" />
			          		<input type="hidden" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>" />
							<input type="hidden" id="progrmSeq" name="progrmSeq" value="<c:out value='${result.PROGRM_SEQ }'/>">
							<input type="hidden" id="registerSeq" name="registerSeq" value="<c:out value='${param.registerSeq }'/>">
							<input type="hidden" id="teamCd" name="teamCd" value="<c:out value='${dist.TEAM_CD }'/>">
							<input type="hidden" id="centerCd" name="centerCd" value="<c:out value='${dist.CENTER_CD }'/>">
							<table class="table table-bordered tb_type03">
								<tbody>
									<tr>
										<th scope="row">프로그램명</th>
										<td>
											<label class="input w250">
												<input type="text" id="grupNm" name="grupNm" value="<c:out value='${result.GRUP_NM}'/>" >
											</label>
										</td>
										<th scope="row">프로그램 타입</th>
										<td>
											<div class="inline-group">
												<label class="radio">
													<input type="radio" value="1" name="progrmType" <c:out value="${result.PROGRM_TYPE eq 1 ? 'checked=checked' :'' }"/>><i></i>개인
												</label>
												<label class="radio">
													<input type="radio" value="2" name="progrmType" <c:out value="${result.PROGRM_TYPE eq 2 ? 'checked=checked' :'' }"/>><i></i>집단
												</label>
											</div>
										</td>
									</tr>
									  <tr>
							            <th>진행자</th>
							            <td>
							            <span class="col mt7 mr5">성명 : </span>
							            	<label class="input col w100">
												<input type="text" id="emcNm" name="emcNm" value="<c:out value='${result.EMC_ID_NM }'/>" readonly="">
												<input type="hidden" id="emcId" name="emcId" value="<c:out value='${result.EMC_ID }'/>">
											</label>
											<span class="col mt7 ml20 mr5">직역 : </span>
											<label class="input col w100">
												<input type="text" id="emcJobNm" name="emcJobNm" value="<c:out value='${result.EMC_JOB_NM }'/>" readonly="">
												<input type="hidden" id="emcJob" name="emcJob" value="<c:out value='${result.EMC_JOB }'/>">
											</label>
											<button class="btn btn-default" type="button" id="emcBtn" style="margin-left: 8px;"><i class="fa fa-search" title="검색"></i>찾기</button>
										</td>
										<th>기록자</th>
							            <td>
							            	<sec:authentication property="principal.userNm"/>
							            </td>
							         </tr>
									 <tr>
										<th scope="row">진행형태</th>
										<td  colspan="3">
											<div class="inline-group col">
												<label class="radio">
													<input type="radio" name="counsultingType" value="01" <c:out value="${result.COUNSULTING_TYPE eq '01' ? 'checked':''}"/>><i></i>내소
												</label>
												<label class="radio">
													<input type="radio" name="counsultingType" value="02" <c:out value="${result.COUNSULTING_TYPE eq '02' ? 'checked':''}"/>><i></i>방문
												</label>
												<label class="radio">
													<input type="radio" name="counsultingType" value="03" <c:out value="${result.COUNSULTING_TYPE eq '03' ? 'checked':''}"/>><i></i>화상
												</label>
												<label class="radio">
													<input type="radio" name="counsultingType" value="04" <c:out value="${result.COUNSULTING_TYPE eq '04' ? 'checked':''}"/>><i></i>전화
												</label>
												<label class="radio">
													<input type="radio" name="counsultingType" value="05" <c:out value="${result.COUNSULTING_TYPE eq '05' ? 'checked':''}"/>><i></i>간접
												</label>
												<label class="radio">
													<input type="radio" name="counsultingType" value="06" <c:out value="${result.COUNSULTING_TYPE eq '06' ? 'checked':''}"/>><i></i>미접촉
												</label>
										</div>
										</td>
									</tr>
									<tr>
							            <th>재난명</th>
							            <td>
							            	<c:out value="${dist.DIST_NM}"/>
										</td>
										<th>재난명</th>
							            <td><c:out value="${dist.DIST_TYPE_TXT}"/></td>
							         </tr>
							         <tr>
							            <th>발생일시</th>
							            <td>
							            	<c:out value="${dist.DIST_DATE}"/>
										</td>
										<th>발생장소</th>
							            <td><c:out value="${dist.DIST_PLACE}"/></td>
							         </tr>
									 <tr>
										<th scope="row">식별코드</th>
										<td  colspan="3">
											<c:choose>
												<c:when test="${common.baseType[1].key() eq common.procType }">
													<input type="hidden" name="grupCode" value="<c:out value='${result.GRUP_CODE}'/>" >
													<c:out value="${result.GRUP_CODE }" />
												</c:when>
												<c:otherwise>
													자동등록
												</c:otherwise>
											</c:choose>
										</td>
									</tr>
									<tr>
										<th>프로그램 구분</th>
										<td colspan="3">
											<label class="select col w150 mr5">
												<select id="progrmSe1" name="progrmSe1">
													<option value="" >대분류</option>
													<c:forEach var="cd" items="${codeMap.SYS07 }">
														<option value="<c:out value='${cd.CODE}'/>" <c:out value="${result.PROGRM_SE_01 eq cd.CODE ? 'selected=selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
													</c:forEach>
												</select> <i></i>
											</label>
											<label class="select col w150 mr5">
												<select id="progrmSe2" name="progrmSe2" class="firstGubun">
													<option value=""><c:out value="${result.SE_NM }"/></option>
												</select> <i></i>
											</label>
										</td>
									</tr>
									<tr>
										<th scope="row">치료목표 </th>
										<td colspan="3"  class="board_contents">
											<textarea id="grupGoal" name="grupGoal" class="part_long board_contents" style="width: 100%; min-width: 100%;"><c:out value="${result.GRUP_GOAL }"/></textarea>
										</td>
									</tr>
								</tbody>
							</table>
						</article>
						
						<article class="col-md-5 col-lg-5">
							<div class="fR mt5 mb5">									
								<button class="btn btn-primary ml2" id="addBtn" type="button" style="padding: 6px 12px;"><i class="fa fa-edit" title="신청자추가"></i>신청자추가</button>
							</div>                                
							 <table class="table table-bordered table-hover tb_type01">
								<colgroup>
									<col width="25%">
									<col width="25%">
									<col width="25%">
									<col width="25%">
								</colgroup>
								<thead>
									<tr>
										<th>식별코드</th>
										<th>이름</th>
										<th>나이</th>
										<th>성별</th>
										<th>삭제</th>
									</tr>
								</thead>
								<tbody id="registerList">						
									<c:forEach var="list" items="${registerList }" varStatus="idx">
										<tr class="register">
											<td><c:out value="${list.REGISTER_NO }"/></td>
											<td><c:out value="${list.REGISTER_NM }"/></td>
											<td><c:out value="${list.REAL_AGE }"/></td>
											<td><c:out value="${list.REGISTER_GENDER_TXT }"/></td>
											<td>
												<label class="input col"><button class="btn btn-danger registerDel" type="button"><i class="fa fa-cut"></i> 삭제</button></label>
												<input type="hidden" class="atdrnSeq" value="<c:out value='${list.ATDRN_SEQ }'/>">
												<input type="hidden" class="progrmSeq" value="<c:out value='${list.PROGRM_SEQ }'/>">
												<input type="hidden" class="registerSeq" value="<c:out value='${list.REGISTER_SEQ}'/>">
											</td> 
										</tr>
									</c:forEach>
								</tbody>
							</table>
						</article>
					</form>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->
</div>
<!-- END MAIN CONTENT -->
<!-- 기존에 있던 신청자 -->
<script id="addRegisterList-template" type="text/x-handlebars-template">
{{#each .}}
	<tr class="register">
		<td>{{REGISTER_SEQ}}</td>
		<td>{{REGISTER_NM}}</td>
		<td>{{REAL_AGE}}</td>
		<td>
			{{#ifeq REGISTER_GENDER "M"}}남자{{/ifeq}}
			{{#ifnoteq REGISTER_GENDER "M"}}여자{{/ifnoteq}}
		</td>
		<td>{{REGISTER_HP1_MASK}}</td>
		<td>
			<label class="input col"><button class="btn btn-danger registerDel" type="button"><i class="fa fa-cut"></i> 삭제</button></label>
			<input type="hidden" class="atdrnSeq" value="{{ATDRN_SEQ}}">
			<input type="hidden" class="progrmSeq" value="{{PROGRM_SEQ}}">
			<input type="hidden" class="registerSeq" value="{{REGISTER_SEQ}}">
		</td>
	</tr>
{{/each}}
</script>
<!-- 신청자 추가 -->
<script id="addRegister-template" type="text/x-handlebars-template">
	<tr class="register">
		<td>{{registerNo}}<input type="hidden" name="atdrnList.registerNo" class="registerNo" value="{{registerNo}}"></td>
		<td>{{registerNm}}<input type="hidden" name="atdrnList.registerSeq" class="registerSeq" value="{{registerSeq}}"></td>
		<td>{{real}}</td>
		<td>
			{{#ifeq registerGender "M"}}남자{{/ifeq}}
			{{#ifeq registerGender "W"}}여자{{/ifeq}}
		</td>
		<td><label class="input col"><button class="btn btn-danger registerTableDel" type="button"><i class="fa fa-cut"></i> 삭제</button></label></td>
		<input type="hidden" name="atdrnList.registerNm" value="{{registerNm}}">
		<input type="hidden" name="atdrnList.registerGender" value="{{registerGender}}">
		<input type="hidden" name="atdrnList.registerBirthday" value="{{registerBirthday}}"> 
		<input type="hidden" name="atdrnList.registerHp1" value="{{registerHp1}}">
	</tr>
</script>