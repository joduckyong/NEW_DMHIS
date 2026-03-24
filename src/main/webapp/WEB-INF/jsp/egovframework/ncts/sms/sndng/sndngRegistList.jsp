<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var excelPg = 0;
	var baseInfo = {
		insertKey : "<c:out value='${common.baseType[0].key() }'/>",
		updateKey : "<c:out value='${common.baseType[1].key() }'/>",
		deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
		lUrl : "/ncts/sms/sndng/sndngRegistList.do",
		fUrl : "/ncts/sms/sndng/sndngRegistForm.do",
		dUrl : "/ncts/sms/sndng/deleteSndngRegist.do",
		excel01 : "/ncts/sms/sndng/selectSndngRegistExcelDownload.do",
		excel02 : "/ncts/sms/sndng/selectSndngTargetExcelDownload.do",
		pop01 : "/ncts/sms/sndng/sndngTargetListDetail.do",
		pop02: "/ncts/dist/common/distListPopup01.do"
	}
	
	$.dataDetail = function(index){
		if(document.sForm.registSeq.value != index) $("#currentPageNo").val("1");
		if($.isNullStr(index)) return false;
		document.sForm.registSeq.value = index;
		$.ajax({
			type : "POST",
			url: "/ncts/sms/sndng/sndngRegistDetail.do",
			data : $("#sForm").serialize(),
			dataType : "json",
			success: function(data) {
				if(data.success == "success"){
					$("#detailTable").handlerbarsCompile($("#detail-template"), data.rs);
					$("#cudAuth").val(data.rs.CUD_AUTH);
				}
			},
		})
		
		var pageNo = $("#currentPageNo").val();
		if(pageNo == undefined) pageNo = "1";
		
		$.ajax({
			type : "GET",
			url: "/ncts/sms/sndng/sndngTargetList.do",
			data: {
				"registSeq" : $("#registSeq").val(),
				"currentPageNo" : pageNo,
				"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType : "html",
			contentType: "text/html;charset=UTF-8",
			success: function(result) {
				var substring = result.substring(result.indexOf('<form'), result.indexOf('</body>'));
				$("#targetList").html(substring);
			},
		})
	}
	
	$.fn.procBtnOnClickEvt = function(url, key){
		var _this = $(this);
		_this.on("click", function(){
			var cudAuth = $("#cudAuth").val();
			
			if(baseInfo.insertKey != key){
				if($("input.index:checked").size() <= 0) {
					alert("항목을 선택하시기 바랍니다.");
					return false;
				}else{
					document.sForm.registSeq.value = $("input.index:checked").val();
				} 
			}else{
				document.sForm.registSeq.value = "";
			}
			
			if(baseInfo.deleteKey == key){
				if(cudAuth == "Y") $.delAction(url, key);
				else {
					alert("삭제 권한이 없습니다.");
					return false;
				}
			}else{
				if(baseInfo.updateKey == key) {
					var userId = "<c:out value='${paginationInfo.userId}'/>";
					if(userId == "master") {
						$.procAction(url, key);	
					} else {
						var updateYn = $("input.index:checked").data("updateYn");
						if(cudAuth == "Y") {
							$.procAction(url, key);	
							
						} else {
							alert("수정 권한이 없습니다.");
							return false;
						}
					}
				} else {
					$.procAction(url, key);	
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
		var updateYn = $("input.index:checked").data("updateYn");
		var msg = "";
		var reload = "";
		
		if(updateYn == "Y") {
			if(!confirm("삭제하시겠습니까?")) return false;
			document.sForm.procType.value = pKey;
			$.ajax({
				type: 'POST',
				url: pUrl,
				data: $("#sForm").serialize(),
				dataType: "json",
				async : false,
				success: function(data) {
					if(data.success == "success"){
						msg = "등록하신 내용은 완전 삭제 됩니다.";
						reload = "Y";
					}
				}
			});
		} else {
			msg = "삭제는 발송예정일자 기준 24시 이전에만 삭제가 가능 합니다.";
			reload = "N";
		}
		
		var msgMap = {"ALERT_MSG" : msg}
		$("#layer2").handlerbarsCompile($("#alert-template"), msgMap);
		$("#layer2").data("reloadYn", reload);
		$("#layer2").show();
	}
	
	$.fn.addBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var updateYn = $("input.index:checked").data("updateYn");
			var cudAuth = $("#cudAuth").val();
			
			if(cudAuth == "Y") {
				if(updateYn == "Y") {
					$("#layer1").handlerbarsCompile($("#target-add-template"));
					$("#layer1").show();
					
				} else {
					var msgMap = {"ALERT_MSG" : "추가는 발송예정일자 기준 24시 이전에만 추가가 가능 합니다."}
					$("#layer2").handlerbarsCompile($("#alert-template"), msgMap);
					$("#layer2").data("reloadYn", "N");
					$("#layer2").show();
				}
			} else {
				alert("추가 권한이 없습니다.");
				return false;
			}
		})
	}
	
	$.fn.targetAddBtnOnClickEvt = function(pKey){
		$(this).on("click", "#targetAddBtn", function(){
			var isChk = $.validationCheck($("#layer1"));
			
			if(isChk) {
				var index = $("input.index:checked");
				var registSeq = index.val();
				document.pForm.procType.value = pKey;
				document.pForm.registSeq.value = registSeq;
				document.pForm.registMsgType.value = index.data("msgType");
				
				$.ajax({
					type: 'POST',
					url: "/ncts/sms/sndng/insertSndngTarget.do",
					data: $("#pForm").serialize(),
					dataType: "json",
					success: function(data) {
						if(data.success == "overCnt") data.msg = "중복 대상자입니다.";
						alert(data.msg);
						if(data.success == "success"){
							$.dataDetail(registSeq);
							$("#layer1").html("");
							$("#layer1").hide();
						}
					}
				});
			}
		})
	}
	
	$.fn.targetPagingBtnOnClickEvt = function(){
		$(this).on("click", "#targetList .pagination a", function(){
			var $this = $(this);
			$.dataDetail($("input.index:checked").val());
		})
	}
	
	$.fn.formCheck = function(){
		$(this).on("change keyup keypress", "input", function(){
			var $this = $(this);
			var name = $this.prop("name");
			var inputVal = $this.val();
			
			if(name == "targetNm") $this.val(inputVal.replace(/[^\ㄱ-ㅎ|ㅏ-ㅣ|가-힣|a-zA-Z|\s]/g,""));
			if(name == "targetHp") $.phoneNumCheck($this);
		})
    }
	
	$.phoneNumCheck = function($this){
		var inputVal = $this.val();
		$this.val(inputVal.replace("-",""));
        var phoneNum = inputVal.replace(/[^0-9]/g, "");
        $this.val(phoneNum);
        var length = phoneNum.length;
        
        if(9 <= length){
        	if(phoneNum.substring(0,2) == '02') $this.prop("maxlength","12"); 
        	else $this.prop("maxlength","13"); 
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
	}
	
	$.validationCheck = function(_this) {
    	var isChk = true;
    	_this.find("input[type='text']").each(function(){
    		var $this = $(this);
    		var name = $this.prop("name");
    		
    		if(name == "targetNm" || name == "targetHp") {
	    		if($this.val().length == 0){
	    			var title = $this.data("title");
					var msg = "을(를) 입력해주세요.";
					alert(title + msg);
	    			$this.focus();
	    			isChk = false;
	    			return false;
	    		}
	    		else if(name.match("targetHp") != null) {
	    			if($this.val().length > 13) {
	    				alert("13자리 이하로 입력하세요.");
	    				$this.focus();
	    				isChk = false;
	    				return false;
	    			} else if($this.val().replace(/-/gi, "").length < 10) {
	    				alert("10자리 이상 입력하세요.");
	    				$this.focus();
	    				isChk = false;
	    				return false;
	    			} else if($this.val().substr(0,2) != "01") {
	    				alert("01x로 시작하는 번호만 발송가능합니다.");
	    				$this.focus();
	    				isChk = false;
	    				return false;
	    			}
	    		} 
			}
    	})
    	
    	if(_this.find("input[type='text']").length == 0) {
    		alert("저장할 데이터가 없습니다.");
    		isChk = false;
    	}
    	return isChk;
    }
	
	$.fn.closeBtnOnClickEvt = function(){
		$(this).on("click", "#closeBtn", function(){
			var $this = $(this);
			var reloadYn = $("#layer2").data("reloadYn");

			if($this.parents("#layer1").length == "1") {
				$("#layer1").html("");
				$("#layer1").hide();
			} else {
				if(reloadYn == "Y") $.searchAction();
				else $("#layer2").hide();
			}
		})
	}
	
	$.fn.detailSearchOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			
			$.popAction.width = 1400;
			$.popAction.height = 700;
			$.popAction.target = "detailPopup";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			$.popAction.init();
		})
	}
	
	$.fn.distSearchBtnOnClickEvt = function(){
		$(this).on("click", function(){
			if($("#centerCd").val() == "") {
				alert("센터명을 선택해주세요.");
				return false;
			}
			
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "popup02";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.sForm;
			$.popAction.init();
		})
	}
	
	$.popDistSeqChange = function(obj){
		$("#searchCondition2").val(obj.distSeq);
		$("#distSeq").val(obj.distSeq);
		$("#searchKeyword2").val(obj.distNm);
		$("#distType").val(obj.distType);
		$("#distTypeFrm").val(obj.distTypeFrm);
		
		$.searchCondition3OnSettings(obj.distType, obj.distTypeFrm);
	}	
	
	
	$.searchCondition3OnSettings = function(distType, distTypeFrm){
		if(!distType) distType = $("#distType").val();
		if(!distTypeFrm) distTypeFrm = $("#distTypeFrm").val();
		
		var $searchCondition3Class = $(".searchCondition3");
		var $searchCondition3 = $("#searchCondition3");
		
		if($("#searchCondition2").val() == "") $searchCondition3Class.hide();
		else {
			var seq;
					
			if(distType == "4" && distTypeFrm == "3") seq = "0";
			else seq = "1";
			$("#distTypeSeq").val(seq);
			
			$searchCondition3.find("option:not(:eq(0))").each(function(){
				var $this = $(this);
				if($this.data("seq") == seq) $this.show();
				else {
					$this.prop("selected", false);
					$this.hide();
				}
			})
			
			$searchCondition3Class.show();
		}
	}
	
	$.fn.searchCondition1OnChangeEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			
			if($this.is(":checked")) {
				$("#searchKeyword1").val("");
				$("#searchKeyword1").prop("readonly", true);
			} else {
				$("#searchKeyword1").prop("readonly", false);
			}
		})
	}	
	
	$.extend({
		linkPage2 : function(no){
			$("#currentPageNo").val(no);
		}
	})
	
	$.searchAction = function(){
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
            target='';
            submit();
        }
	}
	
	$.setCookie = function(c_name,value){
        var exdate=new Date();
        var c_value=escape(value);
        document.cookie=c_name + "=" + c_value + "; path=/";
    }
    
    $.checkDownloadCheck = function(){
        FILEDOWNLOAD_INTERVAL = setInterval(function() {
             if (document.cookie.indexOf("fileDownloadToken=true") != -1) {
                excelPg = 0;
                clearInterval(FILEDOWNLOAD_INTERVAL);
                $.loadingBarClose();
              }
        }, 500);
    }
    
	
	$.initView = function(){
		$.onClickTableTr();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
		$("#addBtn").addBtnOnClickEvt();
		$("body").closeBtnOnClickEvt();
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("body").targetPagingBtnOnClickEvt();
		$("#detailSearch").detailSearchOnClickEvt();
		$("body").targetAddBtnOnClickEvt(baseInfo.insertKey);
		$("body").formCheck();
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$("#searchCondition1").searchCondition1OnChangeEvt();
		
		$("#targetExcelDown").on("click", function(e){
			var $this = $(this);
			$("[name='excelFileNm']").val($.toDay()+"_문자대상자");
			$("[name='excelPageNm']").val("sndngTargetCsv");
			excelPg = 1;
			with(document.sForm){
				target = "";
				action = baseInfo.excel02;
				registSeq.value = $("input.index:checked").val();
				submit();
				
				$.setCookie("fileDownloadToken","false");
                $.loadingBarStart(e);
                $.checkDownloadCheck();
			}
		});
		
		$("#registExcelDown").on("click", function(e){
			var $this = $(this);
			$("[name='excelFileNm']").val($.toDay()+"_문자 발송내역");
			$("[name='excelPageNm']").val("sndngRegistList");
			excelPg = 1;
			with(document.sForm){
				target = "";
				action = baseInfo.excel01;
				registSeq.value = $("input.index:checked").val();
				submit();
				
				$.setCookie("fileDownloadToken","false");
                $.loadingBarStart(e);
                $.checkDownloadCheck();
			}
		});
        
        $("body").on("keydown", function(e){
	        $.loadingBarKeyDown(e, excelPg);
        })
        
        $.searchCondition3OnSettings();
	}
	
	$.initView();
})
</script>

		
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />

<!-- MAIN CONTENT -->
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	<form name="pForm" id="pForm" method="post">
		<div id="layer1" class="popup-con" style="display:none;">
		</div>
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	</form>
	
	<div id="layer2" class="popup-con" style="display:none;">
	</div>
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="registSeq" id="registSeq" value="">
				<input type="hidden" name="cudAuth" id="cudAuth" value="">
				<input type="hidden" name="excelFileNm" id="excelFileNm" value="">
				<input type="hidden" name="excelPageNm" id="excelPageNm" value="">
				<input type="hidden" name="distSeq" id="distSeq" value="">
				<input type="hidden" name="type" id="type" value="nctsresearch">
				<input type="hidden" name="distType" id="distType" value="<c:out value='${param.distType }'/>">
				<input type="hidden" name="distTypeFrm" id="distTypeFrm" value="<c:out value='${param.distTypeFrm }'/>">
				<input type="hidden" name="distTypeSeq" id="distTypeSeq" value="<c:out value='${param.distTypeSeq }'/>">
				<div class="fL wp75">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">센터명</label>
						</li>
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="w140 mr5">
								<select id="centerCd" name="centerCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="center" items="${centerList }" varStatus="idx">
										<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
									</c:forEach>
								</select><i></i>
							</li>
						</sec:authorize>
						<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
							<li class="smart-form mr5">
								<input type="hidden" name="centerCd" value="<sec:authentication property="principal.centerId"/>" >
								<label class="label"><sec:authentication property="principal.centerNm"/></label>
							</li>
						</sec:authorize>
						
						<li class="smart-form">
						    <label class="label">기간 선택</label>
						</li>
						<li class="smart-form ml5">
                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
                                <input type="text" class="date inputcal"name="sDate01" value='<c:out value="${param.sDate01}"/>'/>
                            </label>
                        </li>
                        <li class="ml5" style="line-height: 32px;">
                            <label class="label">-</label>
                        </li>
                        <li class="smart-form ml5">
                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
                                <input type="text" class="date inputcal"name="sDate02" value='<c:out value="${param.sDate02}"/>'/>
                            </label>
                        </li>
                        
                        <c:if test="${paginationInfo.userId eq 'bkahn7' or paginationInfo.userId eq 'jjuk79' or paginationInfo.userId eq 'kangmin24' or paginationInfo.userId eq 'master'}">
	                        <li class="smart-form ml5">
							    <label class="label">등록자</label>
							</li>
							<li class="w80">
								<input type="text" id="searchKeyword1" name="searchKeyword1" class="form-control" value='<c:out value="${param.searchKeyword1}"/>' <c:out value="${param.searchCondition1 eq 'Y' ? 'readonly':'' }"/>>
							</li>
	                        <li class="smart-form ml5">
								<label class="checkbox checkboxCenter col"><input type="checkbox" id="searchCondition1" name="searchCondition1" value="Y" <c:out value="${param.searchCondition1 eq 'Y' ? 'checked':'' }"/>><i></i></label>
								<span class="col mt5" style="padding-left:0px;">전체</span>
							</li>
						</c:if>
						<li class="smart-form ml5">
						    <label class="label">재난명</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword2" name="searchKeyword2" value="<c:out value='${param.searchKeyword2 }'/>" readonly="" class="form-control w150 fL">
							<input type="hidden" id="searchCondition2" name="searchCondition2" value="<c:out value='${param.searchCondition2 }'/>" class="form-control">
						</li>
						<li class="m1-1">
							<button class="btn btn-default" type="button" id="distSearchBtn">
							    <i class="fa fa-search" title="조회"></i>
							</button>
						</li>
						
						<li class="smart-form ml5 searchCondition3">
						    <label class="label">경험자 구분</label>
						</li>
						<li class="w100 mr5 searchCondition3">
							<select id="searchCondition3" name="searchCondition3" class="form-control">
								<option value="">전체</option>
								<option value="05" data-seq="0" <c:out value="${param.searchCondition3 eq '05' and param.distTypeSeq eq '0' ? 'selected':''}"/>>확진자</option>
								<option value="06" data-seq="0" <c:out value="${param.searchCondition3 eq '06' and param.distTypeSeq eq '0' ? 'selected':''}"/>>확진자 가족</option>
								<option value="02" data-seq="0" <c:out value="${param.searchCondition3 eq '02' and param.distTypeSeq eq '0' ? 'selected':''}"/>>유가족</option>
								<option value="07" data-seq="0" <c:out value="${param.searchCondition3 eq '07' and param.distTypeSeq eq '0' ? 'selected':''}"/>>격리자</option>
								<option value="08" data-seq="0" <c:out value="${param.searchCondition3 eq '08' and param.distTypeSeq eq '0' ? 'selected':''}"/>>재난대응인력</option>
								<option value="09" data-seq="0" <c:out value="${param.searchCondition3 eq '09' and param.distTypeSeq eq '0' ? 'selected':''}"/>>일반인</option>
								<option value="04" data-seq="0" <c:out value="${param.searchCondition3 eq '04' and param.distTypeSeq eq '0' ? 'selected':''}"/>>기타</option>
								<option value="01" data-seq="1" <c:out value="${param.searchCondition3 eq '01' and param.distTypeSeq eq '1' ? 'selected':''}"/>>피해자</option>
								<option value="02" data-seq="1" <c:out value="${param.searchCondition3 eq '02' and param.distTypeSeq eq '1' ? 'selected':''}"/>>유가족</option>
								<option value="03" data-seq="1" <c:out value="${param.searchCondition3 eq '03' and param.distTypeSeq eq '1' ? 'selected':''}"/>>생존피해자 가족</option>
								<option value="04" data-seq="1" <c:out value="${param.searchCondition3 eq '04' and param.distTypeSeq eq '1' ? 'selected':''}"/>>기타</option>
							</select><i></i>
						</li>
						
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				
				<div class="fR wp25">
					<ul class="searchAreaBox fR">
						<c:if test="${paginationInfo.userId eq 'master' or paginationInfo.userId eq 'bkahn7' or paginationInfo.userId eq 'jjuk79' or paginationInfo.userId eq 'kangmin24'}">
							<li><button type="button" class="btn btn-default ml2 mb5 excelDown" id="registExcelDown" data-title="발송 등록 대상자 리스트"><i class="fa fa-print" title="엑셀다운로드"></i> 엑셀다운로드</button></li>
						</c:if>
						<li><button class="btn btn-primary ml2" type="button" id="saveBtn"><i class="fa fa-edit" title="등록"></i> 등록</button></li>
						<li><button class="btn btn-primary ml2" type="button" id="updBtn"><i class="fa fa-edit" title="수정"></i> 수정</button></li>
						<li><button class="btn btn-danger ml2" type="button" id="delBtn"><i class="fa fa-cut" title="삭제"></i> 삭제</button></li>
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
				<article class="col-md-12 col-lg-6">
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="10%">
							<col width="40%">
							<col width="20%">
							<col width="10%">
							<col width="10%">
							<col width="10%">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th>no</th>
								<th>글 제목</th>
								<th>발송일시</th>
								<th>발송인원</th>
								<th>등록자</th>
								<th>발송여부</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr><td colspan="6">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="status">
								<tr class="tr_clr_2">
									<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${list.REGIST_SEQ }'/>" data-update-yn="<c:out value='${list.UPDATE_TIME_YN }'/>" data-msg-type="<c:out value='${list.REGIST_MSG_TYPE }'/>"></td>
									<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage+ status.index)}"/></td>
									<td><c:out value="${list.REGIST_TITLE }"/></td>
									<td><c:out value="${list.REGIST_REQ_DATE_YMD }"/></td>
									<td><c:out value="${list.TARGET_CNT}"/></td>
									<td><c:out value="${list.FRST_USER_NM }"/></td>
									<td><c:out value="${list.REGIST_SEND_YN }"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
				
				<article class="col-md-12 col-lg-6">
					<table class="table table-bordered tb_type03">
						<colgroup>
							<col width="20%">
							<col width="30%">
							<col width="20%">
							<col width="30%">
						</colgroup>
						<tbody id="detailTable">
							<tr><td colspan="4" class="textAlignCenter">항목을 선택해주세요.</td></tr>
						</tbody>
					</table>
					
					<c:if test="${not empty rslist }">
						<button type="button" class="btn btn-primary ml2 mb5" id="addBtn">
							<i class="fa fa-edit" title="추가"></i> 추가
						</button>
						<button type="button" class="btn btn-default ml2 mb5 excelDown" id="targetExcelDown" data-title="발송 등록 대상자 리스트">
							<i class="fa fa-print" title="엑셀다운로드"></i> 엑셀다운로드
						</button>
						<button type="button" class="btn btn-default ml2 mb5 detailSearch" id="detailSearch" data-title="발송 등록 대상자 리스트 디테일">
							<i class="fa fa-search" title="결과상세조회"></i> 결과상세조회
						</button>
					</c:if>
					<div id="targetList">
					</div>
					
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->
<script id="detail-template" type="text/x-handlebars-template">
<tr>
	<th>글 제목</th>
	<td colspan="4" class="tb_word">{{REGIST_TITLE}}</td>
</tr>
<tr>
	<th>발송일시</th>
	<td colspan="4">{{REGIST_REQ_DATE_DETAIL}}</td>
</tr>
{{#ifeq REGIST_MSG_TYPE '6'}}
<tr>
	<th>문자메시지 제목</th>
	<td colspan="4" class="tb_word" style="word-break: break-all;word-wrap: break-word;">{{MMS_SUBJECT}}</td>
</tr>
{{/ifeq}}
<tr>
	<th>문자메시지 내용</th>
	{{!--<th>문자메시지 내용({{#ifeq REGIST_MSG_TYPE '4'}}SMS{{else}}LMS{{/ifeq}})</th>--}}
	<td colspan="4" class="tb_word" style="word-break: break-all;word-wrap: break-word;">{{REGIST_TEXT}}</td>
</tr>
<tr>
	<th scope="row">발송인원</th>
	<td>{{TARGET_CNT}}명</td>
	<th scope="row">발신번호</th>
	<td>{{REGIST_CALL_FROM}}</td>
</tr>
<tr>
	<th scope="row">메시지유형</th>
	<td>{{#ifeq REGIST_MSG_TYPE '4'}}SMS{{/ifeq}}{{#ifeq REGIST_MSG_TYPE '6'}}LMS{{/ifeq}}</td>
	<th scope="row">발송유형</th>
	<td>{{#ifeq REGIST_SEND_TYPE '0'}}즉시{{/ifeq}}{{#ifeq REGIST_SEND_TYPE '1'}}예약{{/ifeq}}</td>
</tr>
<tr>
	<th scope="row">센터명</th>
	<td>{{CENTER_NM}}</td>
	<th scope="row">등록일시</th>
	<td>{{FRST_REGIST_PNTTM}}</td>
</tr>
{{#ifeq RISK2_YN 'Y'}}
<tr>
	<th>재난명</th>
	<td>{{DIST_NM}}</td>
	<th>경험자 구분</th>
	<td>{{REGISTER_REL_NM}}</td>
</tr>
{{/ifeq}}

</script>

<script id="target-add-template" type="text/x-handlebars-template">
<input type="hidden" name="registSeq" value="">
<input type="hidden" name="registMsgType" value="">
<div class="close_box fClr">
	<!-- <a href="javascript:void(0);" class="close_popup fRight" id="closeBtn">닫기</a> -->
</div>
<div class="tit_box fClr">
	<p class="tit fLeft">성&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;명 : </p>
	<input type="text" class="fLeft" name="targetNm" placeholder="성명을 입력하세요." data-title="성명" maxlength="50">
</div>
<div class="tit_box fClr">
	<p class="tit fLeft">연락처 : </p>
	<input type="text" class="fLeft onlyPhoneNum" name="targetHp" placeholder="연락처를 입력하세요." data-title="연락처">
</div>
<div class="btn_box fClr">
	<button type="button" class="fCenter" id="targetAddBtn">등록</button>
	<button type="button" class="fCenter" id="closeBtn">닫기</button>
</div>
</script>

<script id="alert-template" type="text/x-handlebars-template">
<div class="close_box fClr">
	<!-- <a href="javascript:void(0);" class="close_popup fRight" id="closeBtn">닫기</a> -->
</div>
<div class="txt_box">
	<p class="sub tLeft">
		<b>{{ALERT_MSG}}</b>
	</p>
</div>
<div class="btn_box fClr">
	<button type="button" class="fRight" id="closeBtn">확인</button>
</div>
</script>
