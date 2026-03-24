<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/JavaScript" src="<c:url value='/html/com/cmm/utl/ckeditor/ckeditor.js' />?<c:out value='${currentTimeMillis}'/>"></script>
<script type="text/JavaScript" src="<c:url value='/js/egovframework/ckeditFun.js' />"></script>
<script type="text/javascript">

$(function(){
	// ckEditor Height 설정
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
            updateKey : "<c:out value='${common.baseType[1].key() }'/>",
            deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
            lUrl : "/ncts/mngr/userMngr/mngrMemberList.do",
            fUrl : "/ncts/mngr/userMngr/mngrMemberForm.do",
            dUrl : "/ncts/mngr/userMngr/mngrDeleteMember.do"
	}	
	
	$.setValidation = function(){
        validator = $("#iForm").validate({
            ignore : "",
            rules: {userEmail       : {required       : ['이메일']},
                    /* userPw          : {required       : ['비밀번호']}, */
                    gradeCd         : {required       : ['등급코드']},
                    userNm          : {required       : ['이름']},
                    userBirthYmd    : {required       : ['생년월일']},
                    /* jobCd           : {required       : ['직업코드']}, */
                    activeAreaCd1    : {required       : ['활동지역코드']},
                    userHpNo        : {required       : ['전화번호']},
                   }
        });
    }
	
	$.saveProc = function(){
		if($("#emailChk").val() == "") {
			alert("이메일 중복체크를 해주세요.");
			return false;
		}
		var emailchk = $.emailChkBtnOnClickEvt($("#emailChkBtn"), "N");
		if(emailchk) {
			if(!confirm("저장하시겠습니까?")) return;
			if($("#userHpNo").val($("#userHpNo").val().replaceAll("-","")));
			if(!document.sForm.userNo.value)document.sForm.userNo.value = 0;
			if(!document.iForm.userNo.value)document.iForm.userNo.value = 0;
	
			var complVal = "";
			var certVal = "";
			
			for(var i = 0; i < $("select[name=certComplCd]").length; i++){
				if(i != 0){
	            	complVal += ',';
	            }
	            complVal += $("select[name=certComplCd]").eq(i).val();
			}
			
			
			/* $("select[name=certComplCd]").each(function(idx){
	            if(idx != 0){
	            	complVal += ',';
	            }
	            complVal += $(this).val();
	        }); */
			
			$("input[name=certCd]").each(function(idx){
	            if(idx != 0){
	            	certVal += ',';
	            }
	            certVal += $(this).val();
	        });
			
			$("#iForm").ajaxForm({
				type: 'POST',
				url: "/ncts/mngr/userMngr/mngrProc.do",
				dataType: "json",
				success: function(result){
					
					alert(result.msg);
					if(result.success == "success") location.replace("/ncts/mngr/userMngr/mngrMemberList.do");	
				}
	        });
	
	        $("#iForm").submit();
		}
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
	
	$.fn.phoneCheck = function(){
		var _this = $(this);
		var inputVal = _this.val();
		_this.val(inputVal.replaceAll("-",""));

		
		_this.on("keydown", function(event){
			if (window.event) // IE코드
		        var code = window.event.keyCode;
		    else // 타브라우저
		        var code = event.which;
			
			
			console.log(code);
		    if ((code > 34 && code < 41) || 
		    	(code > 47 && code < 58) || 
		    	(code > 95 && code < 106) || 
		    	code == 8 || 
		    	code == 9 || 
		    	code == 13 || 
		    	code == 46 
		    ){
		    	window.event.returnValue = true;
		        return;
		    }
		    
	    	event.preventDefault(); 
		}).on("keyup", function(event){
			var $this = $(this);
			var inputVal = parseInt($this.val()); 
			if($this.hasClass("hh") && inputVal > 23){
				alert("00~23로 입력해주세요.")
				$this.val("");
			}else if($this.hasClass("mm") && inputVal > 59){
				alert("00~59로 입력해주세요.")
				$this.val("");
			}else{
				if (window.event) // IE코드
			        var code = window.event.keyCode;
			    else // 타브라우저
			        var code = event.which;
				
				if(code == 229){
			    	$(this).val("");
			    	alert("한글 입력은 불가능합니다.")
				}
				
				return false;
			}
		})
		
		_this.on("change keyup keypress", function(){
			var $this = $(this);
			
			$this.val($this.val().replace("-",""));
			
		    var phoneNum = $this.val().replace(/[^0-9]/g, "");
		    $this.val(phoneNum);
		    
		    var length = phoneNum.length;
		    var rs = "";
		    
		    if(9 <= length){
		        if(10 == length){
		            if(2 != Number(phoneNum.substr(0,2))){
		            	$this.val(phoneNum.substr(0, 3) + '-' + phoneNum.substr(3, 3) + '-' + phoneNum.substr(6));
		            }else{
		            	$this.val(phoneNum.substr(0, 2) + '-' + phoneNum.substr(2, 4) + '-' + phoneNum.substr(6));
		            }
		        }else{
		            if(2 != Number(phoneNum.substr(0,2))){
		            	$this.val(phoneNum.substr(0, 3) + '-' + phoneNum.substr(3, 4) + '-' + phoneNum.substr(7));
		            }else{
		            	$this.val(phoneNum.substr(0, 2) + '-' + phoneNum.substr(2, 3) + '-' + phoneNum.substr(5));
		            }
		        }
		    }
		})
	}

	$.getSeDetail = function(){
        if(!document.sForm.userNo.value){
        	document.sForm.userNo.value = 0;
        } 
        
        $.ajax({
            type: 'POST',
            url: "/ncts/mngr/userMngr/selecSeDetail.do",
            data: $("#sForm").serialize(),
            dataType: "json",
            success: function(data) {
                if(data.success == "success"){
                    $("#seTable").handlerbarsCompile($("#se-template"), data.se);
                }
            }
        })
	}
	
	$("#jobCd").change(function(){
		if($('#jobCd').val() == '08'){
			$('#jobEtcNm').attr("disabled", false);
			$('#jobEtcNm').show();
		} else {
			$('#jobEtcNm').attr("disabled", true);
			$('#jobEtcNm').hide();
		}
	});
	
	$.fn.pwdClearEvt = function(){
		var _this = $(this);
		
		_this.on("click", function(){
	        $.ajax({
	            type: 'POST',
	            url: "/ncts/mngr/userMngr/sendEmail.do",
	            data: $("#sForm").serialize(),
	            dataType: "json",
	            success: function(data) {
	                if(data.success == "success"){
	                    alert(data.msg);
	                }
	            }
	        })
		});
	}
	
	$.emailChkBtnOnClickEvt = function($this, type){
		var isChk = "";
		
		$.ajax({
			type : 'POST',
			url  : "/ncts/mngr/userMngr/selectEmailChk.do",
			data : {
				"userEmail" : $("#userEmail").val(),
				"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType: "json",
			async : false,
			success : function(data) {
				if(data.success == "success") {
					isChk = $.infoChkResult(data.infoChk, type);
				}
			}
		})
		
		return isChk;
	}
	
	$.infoChkResult = function(infoChk, type){
		var isChk = "";
		var obj = $("#userEmail");
		var cnt = infoChk.CNT;
		if(cnt == 0 || (cnt >=1 && infoChk.USER_NO == "<c:out value='${result.USER_NO }'/>")) {
			if(type!="N") alert("사용가능한 이메일입니다.");
			obj.siblings("#emailChk").val("Y");
			obj.prop("readonly", true);
			isChk = true;
		} else if(cnt >= 1) {
			alert("중복된 이메일입니다.");
			obj.siblings("#emailChk").val("N");
			obj.prop("readonly", false);
			obj.focus();
			isChk = false;
		}
		
		return isChk;
	}
	
	$.fn.hanCheck = function(){
		var _this = $(this);
		_this.on("keyup", function(){
			var pattern = /[^\ㄱ-ㅎ|ㅏ-ㅣ|가-힣|a-zA-Z]/g;
			this.value = this.value.replace(pattern, '');
		})
	}
	
	$.initView = function(){
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#listBtn").goBackList($.searchAction);
		$.setValidation();
		$("#saveBtn").saveBtnOnClickEvt();
		$("#jobCd").change();
		$("#userHpNo").phoneCheck();
		$.getSeDetail();
		$("#pwdClear").pwdClearEvt();
		$("#userNm").hanCheck();
		if(0 != $("#userNo").val()){
			$("#trPwd").show();
		}
		$("#emailChkBtn").on("click", function(){ $.emailChkBtnOnClickEvt($(this)); })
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
          		<input type="hidden" name="userNo" id="userNo"  value="<c:out value='${result.USER_NO }'/>">
          		<input type="hidden" name="userEmail" value="<c:out value='${result.USER_EMAIL }'/>">
          		<input type="hidden" name="userNm" value="<c:out value='${result.USER_NM }'/>">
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
					<form name="iForm" id="iForm" method="post" class="smart-form">
					    <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
						<input type="hidden" name="userNo" value="<c:out value='${result.USER_NO}'/>">
						<input type="hidden" id="currentJobNm" name="currentJobNm" value="<c:out value='${result.CURRENT_JOB_NM}'/>"/>
						<input type="hidden" id="centerCd" name="centerCd" value="<sec:authentication property="principal.centerId"/>" >
						<table class="table table-bordered tb_type03">
							<colgroup>
								<col width="15%">
								<col width="30%">
								<col width="15%">
								<col width="*">
								<col width="15%">
								<col width="*">
							</colgroup>
							<tbody>
								<tr>
									<th>아이디</th>
									<td colspan="6"><c:out value="${result.USER_ID}"/></td>
								</tr>
								<tr>
						            <th>이메일 </th>
						            <td>
										<label class="input w250 col">
											<input type="text" id="userEmail" name="userEmail" value="<c:out value='${result.USER_EMAIL}'/>">
											<input type="hidden" id="emailChk" name="emailChk" value="">
										</label>
										<label class="input col ml5">
											<button class="btn btn-primary" type="button" id="emailChkBtn"><i class="fa fa-search"></i> 중복체크</button>
										</label>
										<span class="col mt7 mr5" style="color : red">(잠깐!! 혹시 관리자 계정의 이메일 주소가 아닌가요?)</span>
						            </td>
						            <th>회원등급</th>
						            <td>
						            	<label class="select w150 col">
											<select id="gradeCd" name="gradeCd">
											    <option value="">선택</option>
											    <c:forEach var="list" items="${codeMap.DMH03 }" varStatus="idx">
                                                    <option value="<c:out value='${list.CODE }'/>" <c:out value="${result.GRADE_CD eq list.CODE ? 'selected=selected':'' }"/>><c:out value="${list.CODE_NM }"/></option>
                                                </c:forEach>
                                            </select> <i></i>
										</label>
									</td>
						            <th>세부등급</th>
						            <td>
						            	<label class="select w150 col">
                                            <select id="detailGradeCd" name="detailGradeCd">
                                                <option value="">선택</option>
                                                <c:forEach var="list" items="${codeMap.DMH04 }" varStatus="idx">
                                                    <option value="<c:out value='${list.CODE }'/>" <c:out value="${result.DETAIL_GRADE_CD eq list.CODE ? 'selected=selected':'' }"/>>
                                                    	<c:choose>
                                                    		<c:when test="${list.CODE eq '' or empty list.CODE}">
                                                    			회원가입
                                                    		</c:when>
	                                                    	<c:when test="${list.CODE eq '01' }">
	                                                    		초급과정 이수자
	                                                    	</c:when>
	                                                    	<c:when test="${list.CODE eq '02' }">
	                                                    		초급과정 수료자
	                                                    	</c:when>
	                                                    	<c:when test="${list.CODE eq '03' }">
	                                                    		중급과정 수료자
	                                                    	</c:when>
	                                                    	<c:otherwise>
																<c:out value="${list.CODE_NM }"/><c:if test="${!empty list.CODE_NM }"><c:out value="${list.CODE_NM eq '강사' ? '':'과정' }"/></c:if>
	                                                    	</c:otherwise>
                                                    	</c:choose>
                                                    </option>
                                                </c:forEach>
                                            </select> <i></i>
                                        </label>
						            </td>
						          </tr>
						          <tr id="trPwd" style="display:none;">
						          	<th>비밀번호</th>
						            <td colspan = "6"><label class="input col ml5">
											<button class="btn btn-primary" type="button" id="pwdClear"><i class="fa fa-search"></i> 비밀번호 초기화</button>
										</label>
						            <!-- <input type="text" id="pwdClear"> -->
						            	<!-- <button id="pwdClear">비밀번호 초기화</button> -->
										<%-- <label class="input w250 col">
											<input type="password" id="userPw" name="userPw" value="${USER_PW}">
										</label> --%>
						            </td>
						          </tr>
						          <%-- <tr>
						            <th>회원등급</th>
						            <td colspan = "6">
										<label class="select w150 col">
											<select id="gradeCd" name="gradeCd">
											    <option value="">선택</option>
											    <c:forEach var="list" items="${codeMap.DMH03 }" varStatus="idx">
                                                    <option value="${list.CODE }" ${result.GRADE_CD eq list.CODE ? 'selected="selected"':'' }>${list.CODE_NM }</option>
                                                </c:forEach>
                                            </select> <i></i>
										</label>
						            </td>
						          </tr>
						          <tr>
                                    <th>세부등급</th>
                                    <td colspan = "6">
                                        <label class="select w150 col">
                                            <select id="detailGradeCd" name="detailGradeCd">
                                                <option value="">선택</option>
                                                <c:forEach var="list" items="${codeMap.DMH04 }" varStatus="idx">
                                                    <option value="${list.CODE }" ${result.DETAIL_GRADE_CD eq list.CODE ? 'selected="selected"':'' }>${list.CODE_NM }</option>
                                                </c:forEach>
                                            </select> <i></i>
                                        </label>
                                    </td>
                                  </tr> --%>
						          <%-- <tr>
						            <th>등급고정</th>
						            <td colspan="6">
						           		<div class="inline-group col">
											<label class="radio">
												<input type="radio" id="gradeLockAt1" name="gradeLockAt" value="Y" ${result.GRADE_LOCK_AT eq 'Y'? 'checked="checked"':''}><i></i>Y
											</label>                                                                     
											<label class="radio">                                                        
												<input type="radio" id="gradeLockAt2" name="gradeLockAt" value="N" ${result.GRADE_LOCK_AT eq 'N'? 'checked="checked"':''}><i></i>N
											</label>                                                                     
											<span class="col mt7 ml30 mr5">(등급고정을 Y로 설정하면 로그인시 회원등급이 자동설정되지 않음)</span>
										</div>
									</td>
						          </tr>
						          <tr>
                                    <th>자료실 열람권한</th>
                                    <td colspan="6">
                                        <div class="inline-group col">
                                            <label class="radio">
                                                <input type="radio" id="pdsAuthAt1" name="pdsAuthAt" value="Y" ${result.PDS_AUTH_AT eq 'Y'? 'checked="checked"':''}><i></i>Y
                                            </label>                                                                     
                                            <label class="radio">                                                        
                                                <input type="radio" id="pdsAuthAt2" name="pdsAuthAt" value="N" ${result.PDS_AUTH_AT eq 'N'? 'checked="checked"':''}><i></i>N
                                            </label>                                                                     
                                            <span class="col mt7 ml30 mr5">(등급과 관계없이 모든 게시판의 보기권한을 부여합니다.)</span>
                                        </div>
                                    </td>
                                  </tr>
					        	<tr>
                                    <th>자료실(중급과정) 열람</th>
                                    <td colspan="6">
                                        <div class="inline-group col">
                                            <label class="radio">
                                                <input type="radio" id="mpdsAuthAt1" name="mpdsAuthAt" value="Y" ${result.MPDS_AUTH_AT eq 'Y'? 'checked="checked"':''}><i></i>Y
                                            </label>                                                                     
                                            <label class="radio">                                                        
                                                <input type="radio" id="mpdsAuthAt2" name="mpdsAuthAt" value="N" ${result.MPDS_AUTH_AT eq 'N'? 'checked="checked"':''}><i></i>N
                                            </label>                                                                     
                                            <span class="col mt7 ml30 mr5">(등급과 관계없이 해당 게시판의 보기 권한을 부여합니다.)</span>
                                        </div>
                                    </td>
                                </tr> --%>
						        <tr>
                                    <th>이름</th>
                                    <td>
                                        <label class="input w250 col">
                                            <input type="text" id="userNm" name="userNm" value="<c:out value='${result.USER_NM}'/>">
                                        </label>
                                    </td>
                                    <th>생년월일</th>
                                    <td colspan = "3">
                                        <label class="input w250 col"> <i class="icon-append fa fa-calendar"></i>
                                            <input type="text" class="date inputcal" id="userBirthYmd" name="userBirthYmd" value="<c:out value='${result.USER_BIRTH_YMD}'/>"/>
                                        </label>
                                    </td>
                                </tr>
                                <%--
                                <tr>
                                     <th>직업</th>
                                    <td>
                                        <label class="select w150 col ">
                                            <select id="jobCd" name="jobCd">
                                                <option value="">선택</option>
                                                <c:forEach var="list" items="${codeMap.DMH08}" varStatus="idx">
                                                    <option value="${list.CODE }" ${result.JOB_CD eq list.CODE ? 'selected="selected"':'' }>${list.CODE_NM }</option>
                                                </c:forEach>
                                                <option value="01" ${result.JOB_CD eq '01' ?'selected="selected"':''}>의사</option>
                                                <option value="02" ${result.JOB_CD eq '02' ?'selected="selected"':''}>심리학자(심리분야 전문가)</option>
                                                <option value="03" ${result.JOB_CD eq '03' ?'selected="selected"':''}>사회복지사</option>
                                                <option value="04" ${result.JOB_CD eq '04' ?'selected="selected"':''}>간호사</option>
                                                <option value="05" ${result.JOB_CD eq '05' ?'selected="selected"':''}>학생</option>
                                                <option value="06" ${result.JOB_CD eq '06' ?'selected="selected"':''}>행정관리직</option>
                                                <option value="07" ${result.JOB_CD eq '07' ?'selected="selected"':''}>교사</option>
                                                <option value="08" ${result.JOB_CD eq '08' ?'selected="selected"':''}>기타</option>
                                                
                                            </select> <i></i>
                                        </label>
                                        <label class="input w150 col ml30">
                                            <input type="text" id="jobEtcNm" name=jobEtcNm disabled = "" value="${result.JOB_ETC_NM}">
                                        </label>
                                    </td> 
                                    <th>현재소속</th>
                                    <td colspan = "6">
                                    	${result.CURRENT_JOB_NM}
                                        <input type="hidden" class="date" id="currentJobNm" name="currentJobNm" value="${result.CURRENT_JOB_NM}"/>
                                    </td> 
                                </tr>
                                --%>
                                <tr>
                                    <th>활동지역</th>
                                    <td>
                                        <label class="select w150 col ">
                                            <select id="activeAreaCd1" name="activeAreaCd1">
                                                <option value="">선택</option>
                                                <c:forEach var="list" items="${codeMap.DMH07 }" varStatus="idx">
                                                    <option value="<c:out value='${list.CODE }'/>" <c:out value="${result.ACTIVE_AREA_CD1 eq list.CODE ? 'selected=selected':'' }"/>><c:out value="${list.CODE_NM }"/></option>
                                                </c:forEach>
                                                <%-- <option value="01" ${result.ACTIVE_AREA_CD eq '01' ?'selected="selected"':''}>서울</option>
                                                <option value="02" ${result.ACTIVE_AREA_CD eq '02' ?'selected="selected"':''}>부산</option>
                                                <option value="03" ${result.ACTIVE_AREA_CD eq '03' ?'selected="selected"':''}>대구</option>
                                                <option value="04" ${result.ACTIVE_AREA_CD eq '04' ?'selected="selected"':''}>인천</option>
                                                <option value="05" ${result.ACTIVE_AREA_CD eq '05' ?'selected="selected"':''}>대전</option>
                                                <option value="06" ${result.ACTIVE_AREA_CD eq '06' ?'selected="selected"':''}>광주</option>
                                                <option value="07" ${result.ACTIVE_AREA_CD eq '07' ?'selected="selected"':''}>울산</option>
                                                <option value="08" ${result.ACTIVE_AREA_CD eq '08' ?'selected="selected"':''}>경기도</option>
                                                <option value="09" ${result.ACTIVE_AREA_CD eq '09' ?'selected="selected"':''}>강원도</option>
                                                <option value="10" ${result.ACTIVE_AREA_CD eq '10' ?'selected="selected"':''}>충청남도</option>
                                                <option value="11" ${result.ACTIVE_AREA_CD eq '11' ?'selected="selected"':''}>경상남도</option>
                                                <option value="12" ${result.ACTIVE_AREA_CD eq '12' ?'selected="selected"':''}>경상북도</option>
                                                <option value="13" ${result.ACTIVE_AREA_CD eq '13' ?'selected="selected"':''}>전라남도</option>
                                                <option value="14" ${result.ACTIVE_AREA_CD eq '14' ?'selected="selected"':''}>전라북도</option>
                                                <option value="15" ${result.ACTIVE_AREA_CD eq '15' ?'selected="selected"':''}>제주도</option> --%>
                                            </select> <i></i>
                                        </label>
                                        <label class="select w150 col ">
                                            <select id="activeAreaCd2" name="activeAreaCd2">
                                                <option value="">선택</option>
                                                <c:forEach var="list" items="${codeMap.DMH07 }" varStatus="idx">
                                                    <option value="<c:out value='${list.CODE }'/>" <c:out value="${result.ACTIVE_AREA_CD2 eq list.CODE ? 'selected=selected':'' }"/>><c:out value="${list.CODE_NM }"/></option>
                                                </c:forEach>
                                                <%-- <option value="01" ${result.ACTIVE_AREA_CD eq '01' ?'selected="selected"':''}>서울</option>
                                                <option value="02" ${result.ACTIVE_AREA_CD eq '02' ?'selected="selected"':''}>부산</option>
                                                <option value="03" ${result.ACTIVE_AREA_CD eq '03' ?'selected="selected"':''}>대구</option>
                                                <option value="04" ${result.ACTIVE_AREA_CD eq '04' ?'selected="selected"':''}>인천</option>
                                                <option value="05" ${result.ACTIVE_AREA_CD eq '05' ?'selected="selected"':''}>대전</option>
                                                <option value="06" ${result.ACTIVE_AREA_CD eq '06' ?'selected="selected"':''}>광주</option>
                                                <option value="07" ${result.ACTIVE_AREA_CD eq '07' ?'selected="selected"':''}>울산</option>
                                                <option value="08" ${result.ACTIVE_AREA_CD eq '08' ?'selected="selected"':''}>경기도</option>
                                                <option value="09" ${result.ACTIVE_AREA_CD eq '09' ?'selected="selected"':''}>강원도</option>
                                                <option value="10" ${result.ACTIVE_AREA_CD eq '10' ?'selected="selected"':''}>충청남도</option>
                                                <option value="11" ${result.ACTIVE_AREA_CD eq '11' ?'selected="selected"':''}>경상남도</option>
                                                <option value="12" ${result.ACTIVE_AREA_CD eq '12' ?'selected="selected"':''}>경상북도</option>
                                                <option value="13" ${result.ACTIVE_AREA_CD eq '13' ?'selected="selected"':''}>전라남도</option>
                                                <option value="14" ${result.ACTIVE_AREA_CD eq '14' ?'selected="selected"':''}>전라북도</option>
                                                <option value="15" ${result.ACTIVE_AREA_CD eq '15' ?'selected="selected"':''}>제주도</option> --%>
                                            </select> <i></i>
                                        </label>
                                    </td>
                                    <th>전화번호</th>
                                    <td colspan = "3">
                                        <label class="input w250 col">
                                            <input type="text" id="userHpNo" name="userHpNo" value="<c:out value='${result.USER_HP_NO }'/>" maxlength="13">
                                        </label>
                                    </td>
                                </tr>
							</tbody>
						</table>
						<table class="table table-bordered table-hover tb_type01">
							<div class="fL wp50">
								<span class="col mt7 mr5"><b>P:이수 , T:시간부족, F:미이수</b></span>
							</div>
							<colgroup>
							<col width="9%">
							<col width="12%">
							<col width="12%">
							<col width="9%">
							<col width="12%">
							<col width="12%">
							<col width="9%">
							<col width="12%">
							<col width="12%">
						</colgroup>
						<tbody id="seTable">							
						</tbody>
						</table>
					</form>
				</article>
				
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->

<script id="se-template" type="text/x-handlebars-template">
<tr>
	<th scope="row">교육명</th>
	<th scope="row">수강여부</th>
    <th scope="row">이수일</th>
    <th scope="row">교육명</th>
    <th scope="row">수강여부</th>
    <th scope="row">이수일</th>
    <th scope="row">교육명</th>
    <th scope="row">수강여부</th>
    <th scope="row">이수일</th>
</tr>

{{#if .}}
{{#each .}}
<tr>
    <td bgcolor={{#ifnoteq ACTIVE_YN1 'Y'}}"#d2c0a4"{{/ifnoteq}}>{{CERT_CD1}}</td>
    <td><label class="select w150 col">
			<input type="hidden" name="certCd" value="{{CERT_CD1}}">
			<select id="" name="certComplCd">
				<option value="F">선택</option>
				<option value="P" {{#ifeq CERT_COMPLETED_CD1 'P'}}selected="selected"{{/ifeq}}>P</option>
				<option value="T" {{#ifeq CERT_COMPLETED_CD1 'T'}}selected="selected"{{/ifeq}}>T</option>
				<option value="F" {{#ifeq CERT_COMPLETED_CD1 'F'}}selected="selected"{{/ifeq}}>F</option>
			</select> <i></i>
		</label>
	</td>
    <td>{{ISSUE_DT1}}</td>
    <td bgcolor={{#ifnoteq ACTIVE_YN2 'Y'}}"#d2c0a4"{{/ifnoteq}}>{{CERT_CD2}}</td>
    <td><label class="select w150 col">
			<input type="hidden" name="certCd" value="{{CERT_CD2}}">
			<select id="" name="certComplCd">
				<option value="F">선택</option>
				<option value="P" {{#ifeq CERT_COMPLETED_CD2 'P'}}selected="selected"{{/ifeq}}>P</option>
				<option value="T" {{#ifeq CERT_COMPLETED_CD2 'T'}}selected="selected"{{/ifeq}}>T</option>
				<option value="F" {{#ifeq CERT_COMPLETED_CD2 'F'}}selected="selected"{{/ifeq}}>F</option>
			</select> <i></i>
		</label>
	</td>
    <td>{{ISSUE_DT2}}</td>
	<td bgcolor={{#ifnoteq CERT_CD3 ''}}{{#ifnoteq ACTIVE_YN3 'Y'}}"#d2c0a4"{{/ifnoteq}}{{/ifnoteq}}>{{CERT_CD3}}</td>
    <td>{{#ifnoteq CERT_CD3 ''}}
        <label class="select w150 col">
			<input type="hidden" name="certCd" value="{{CERT_CD3}}">
			<select id="" name="certComplCd">
				<option value="F">선택</option>
				<option value="P" {{#ifeq CERT_COMPLETED_CD3 'P'}}selected="selected"{{/ifeq}}>P</option>
				<option value="T" {{#ifeq CERT_COMPLETED_CD3 'T'}}selected="selected"{{/ifeq}}>T</option>
				<option value="F" {{#ifeq CERT_COMPLETED_CD3 'F'}}selected="selected"{{/ifeq}}>F</option>
			</select> <i></i>
		</label>
        {{/ifnoteq}}
	</td>
    <td>{{ISSUE_DT3}}</td>
</tr>
{{/each}}
{{else}}
    <tr class="noData">                           
        <td colspan="9">데이터가 없습니다.</td>             
    </tr>
{{/if}}

</script>


