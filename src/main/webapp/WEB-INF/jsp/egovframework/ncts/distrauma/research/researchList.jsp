<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
  .fClr:after {display: block;content: "";clear: both;}
  .fLeft {float: left;}
  .fRight {float: right;}
  .fa-times:before {content: "\f00d";font-size: 24px;color: #fff;}

  .popup-con * {margin: 0;padding: 0;box-sizing: border-box;}
  .popup-con {position: fixed;left: 50%;top: 50%;transform: translate(-50%, -50%);width: 530px; height: auto;text-align: center;box-shadow: 2px 2px 3px rgba(0, 0, 0, .1), -2px 2px 3px rgba(0, 0, 0, .1), 2px -1px 3px rgba(0, 0, 0, .1), -2px -1px 3px rgba(0, 0, 0, .1);}
  .popup-con .close_box {height: 30px;background: #57698e;}
  .popup-con .close_box p {margin-left: 10px;line-height: 30px;font-size: 14px;font-weight: bold;color: #fff;}
  .popup-con .close_box a {padding: 2px 8px;}
  .popup-con .text_box {width: 100%;border-bottom: 1px solid #9ca2a7;border-left: 1px solid #9ca2a7;border-right: 1px solid #9ca2a7;background-color:white;}
  .popup-con textarea {margin: 10px 0;padding: 5px;width: 510px;height: 120px;border: 1px solid #ccc;resize: none;}
  .popup-con button {margin-bottom: 10px;width: 65px;height: 32px;color: #fff;background: #3276b1;border: 1px solid #2c699d;border-radius: 2px;}
  
  .popup-con2 * {margin: 0;padding: 0;box-sizing: border-box;}
  .popup-con2 {position: fixed;left: 50%;top: 50%;transform: translate(-50%, -50%);width: 530px; height: auto;text-align: center;box-shadow: 2px 2px 3px rgba(0, 0, 0, .1), -2px 2px 3px rgba(0, 0, 0, .1), 2px -1px 3px rgba(0, 0, 0, .1), -2px -1px 3px rgba(0, 0, 0, .1);}
  .popup-con2 .close_box {height: 30px;background: #57698e;}
  .popup-con2 .close_box p {margin-left: 10px;line-height: 30px;font-size: 14px;font-weight: bold;color: #fff;}
  .popup-con2 .close_box a {padding: 2px 8px;}
  .popup-con2 .text_box {width: 100%;border-bottom: 1px solid #9ca2a7;border-left: 1px solid #9ca2a7;border-right: 1px solid #9ca2a7;background-color:white;}
  .popup-con2 textarea {margin: 10px 0;padding: 5px;width: 510px;height: 270px;border: 1px solid #ccc;resize: none;}
  .popup-con2 button {margin-bottom: 10px;width: 65px;height: 32px;color: #fff;background: #3276b1;border: 1px solid #2c699d;border-radius: 2px;}
  
</style>

<script type="text/javascript">

let researchRegistNewUrl2;

$(function(){
	var excelPg = 0;
	var baseInfo = {
		insertKey : "<c:out value='${common.baseType[0].key() }'/>",
		updateKey : "<c:out value='${common.baseType[1].key() }'/>",
		deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
		lUrl : "${pageInfo.READ_AT eq 'Y' ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }",
		fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
		dUrl : "/ncts/research/researchProcess.do",
		excel : "/ncts/distrauma/research/researchExcelDownload.do",
		pop01 : "/ncts/research/researchRespondRealTimePopup.do",
		pop02 : "/ncts/research/researchRespondResultPopup.do",
	}

	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;
		var $indexElement = $(".tr_clr_2 input[value="+index+"]");
		var obj = $.hiddenObj($indexElement);
		
		if(document.sForm.researchRegistSeq.value != index) $("#currentPageNo").val("1");
		document.sForm.researchRegistSeq.value = index;
		document.sForm.researchRegistSet.value = obj.researchSet;
		document.vForm.researchRegistSeq.value = index;
		document.vForm.researchRegistSet.value = obj.researchSet;
		
		let templateType = "";
		 
		$.ajax({
			type : "POST",
			url: "/ncts/research/researchDetail.do",
			data : $("#sForm").serialize(),
			dataType : "json",
			success: function(data) {
				if(data.success == "success"){
					
					researchRegistNewUrl2 = data.rs.RESEARCH_REGIST_NEW_URL2;
					data.rs.LOCATION_HOST = location.host;
					$("#detailTable").handlerbarsCompile($("#detail-template"), data.rs);
					$("#cudAuth").val(data.rs.CUD_AUTH);
					
					var $searchBox = $(".respondSearch .searchAreaBox");
					$searchBox.find("input[type='text']").val("");
					$searchBox.find("select").val("");
					$searchBox.find("li").not(".respondSearchLi").remove();
					$("li#respondSearchLi").handlerbarsBeforeCompile($("#respond-template"), data.rs);
					$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
					/*
					if(indexElement.data("set") == "3") {
						$(".excelDown").prop("disabled", true);
						$searchBox.eq(0).hide();
						$searchBox.eq(0).find("input[type='text']").val("");
						$searchBox.eq(1).show();
					}
					else {
						$(".excelDown").prop("disabled", false);
						$searchBox.eq(0).show();
						$searchBox.eq(1).hide();
						$searchBox.eq(1).find("input[type='text']").val("");
					} */
					
					$(".respondSearch").removeClass("invisible");
					$(".respondProcBtn").removeClass("invisible");
					$(".excelDown").removeClass("invisible");
				}
			},
		})
		
		var pageNo = $("#currentPageNo").val();
		if(pageNo == undefined) pageNo = "1";
		$.ajax({
			type : "GET",
			url: "/ncts/research/researchRespondList.do",
			data: {
				"researchRegistSeq" : $("#researchRegistSeq").val(),
				"researchRegistSet" : $("#researchRegistSet").val(),
				"currentPageNo" : pageNo,
				"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType : "html",
			contentType: "text/html;charset=UTF-8",
			success: function(result) {
				var substring = result.substring(result.indexOf('<table'), result.indexOf('</body>'));
				$("#targetList").html(substring);
				
				$("#allCheck").prop("checked", false);
				$(".excelDate").val("").prop("disabled", false);
			},
		})
	}
	
	$.dataDetail2 = function(index){
		var $indexElement = $(".tr_clr_2 input[value="+index+"]");
		var obj = $.hiddenObj($indexElement);
		if(document.vForm.researchRegistSeq.value != index) $("#currentPageNo").val("1");
		if($.isNullStr(index)) return false;
		document.vForm.researchRegistSeq.value = index;
		document.vForm.researchRegistSet.value = obj.researchSet;
		
		var pageNo = $("#currentPageNo").val();
		if(pageNo == undefined) pageNo = "1";
		
		document.vForm.currentPageNo.value = pageNo;
		
		$.ajax({
			type : "GET",
			url: "/ncts/research/researchRespondList.do",
			data: $("#vForm").serialize(),
			dataType : "html",
			contentType: "text/html;charset=UTF-8",
			success: function(result) {
				var substring = result.substring(result.indexOf('<table'), result.indexOf('</body>'));
				$("#targetList").html(substring);
			},
		})
	}
	
	$.fn.procBtnOnClickEvt = function(url, key){
		var _this = $(this);
		_this.on("click", function(){
			var cudAuth = $("#cudAuth").val();
			var userId = "<c:out value='${paginationInfo.userId}'/>";
			
			if(baseInfo.insertKey != key){
				if($("input.index:checked").size() <= 0) {
					alert("항목을 선택하시기 바랍니다.");
					return false;
				}else{
					document.sForm.researchRegistSeq.value = $("input.index:checked").val();
				} 
			}else{
				document.sForm.researchRegistSeq.value = "";
			}
			
			if(baseInfo.deleteKey == key){
				if(userId == "master" || userId == "bkahn7" || $("input[name='cudAuth']").val() == "Y") {
					$.delAction(url, key);	
				} else {
					if(cudAuth == "Y") $.delAction(url, key);
					else {
						alert("삭제 권한이 없습니다.");
						return false;
					}
				}
			}else{
				if(userId == "master" || userId == "bkahn7" || $("input[name='cudAuth']").val() == "Y") {
					$.procAction(url, key);	
				} else {	
					if(baseInfo.updateKey == key) {
						if(cudAuth == "Y") {
							$.procAction(url, key);	
						} else {
							alert("수정 권한이 없습니다.");
							return false;
						}
					} else {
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
		var $selector = $("input.index:checked");
		var obj = $.hiddenObj($selector);
		var dateStartYn = obj.dateStartYn;
		var smsYn = obj.smsYn
		var msg = "";
		var reload = "";
		var userId = "<c:out value='${paginationInfo.userId}'/>";
		
		if((dateStartYn == "Y" && smsYn == "Y") || (userId == "master" || userId == "bkahn7") || $("input[name='cudAuth']").val() == "Y") {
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
						msg = "삭제가 완료되었습니다.";
						reload = "Y";
					}
				}
			});
		} else {
			msg = "마음건강평가 시작 전에만 삭제가 가능합니다.";
			reload = "N";
		}
		
		var msgMap = {"ALERT_MSG" : msg}
		$("#layer2").handlerbarsCompile($("#alert-template"), msgMap);
		$("#layer2").data("reloadYn", reload);
		$("#layer2").show();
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
	
	$.fn.targetPagingBtnOnClickEvt = function(){
		$(this).on("click", "#targetList .pagination a, .respondSearchBtn", function(){
			var $this = $(this);
			$.dataDetail2($("input.index:checked").val());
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
            target = '';
            submit();
        }
	}
    
    $.fn.realTimeSearchBtnOnClickEvt = function(){
    	$(this).on("click", function(){
 			$.popAction.width = 1200;
			$.popAction.height = 600;
			$.popAction.target = "distraumaResearchRespondRealTimePopup";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			$.popAction.init();
    	})
    }
    
	$.popUbiReportVform = function(){
		
		var researchRegistSeq = $("input.index2:checked").val();
		if(researchRegistSeq != ''){
			document.vForm.researchRegistSeq.value = researchRegistSeq;
			document.vForm.researchRegistSet.value = $("#"+researchRegistSeq).val();
		}
		
		popWidth = 850;
		popHeight = 1000;
		var popWidth = parseInt(popWidth);
		var popHeight = parseInt(popHeight);
	    var winHeight = screen.height;    // 현재창의 높이
	    var winWidth  = screen.width;   // 현재창의 너비
		var winX = window.screenLeft;	// 현재창의 x좌표
		var winY = window.screenTop;	// 현재창의 y좌표

		var popX = winX + (winWidth - popWidth)/2; 
		var popY = winY + (winHeight - popHeight)/2;
		
		var popOption = "width = "+popWidth+"px,";
		   popOption += "height = "+popHeight+"px,";
		   popOption += "top = "+popY+"px,";
		   popOption += "left = "+popX+"px,";
		   popOption += "resizable = no,";
		   popOption += "status = no";
		
		window.open("about:blank", "DMHISReport", popOption);
		
		$("#vForm").attr("target", "DMHISReport");
		$("#vForm").attr("action", "/ubi4/ubi_popup.jsp");
		$("#vForm").submit();
	}
	
    $.fn.pdfSendBtnOnClickEvt = function(e){
    	$(this).on("click", ".pdfSendBtn", function(){
    		var $this = $(this);
    		
    		document.vForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		 $.popUbiReportVform();
    	})
    }    
    
    $.addSearchResetBtnControl = function() {
    	var $search = $(".searchResetBtn");
    	if($search.size() == 0) return false;
    	
    	var $li = $('<li class="ml-1 ml5" />');
    	var $button = $('<button class="btn btn-default resetBtn" type="button"><i class="fa fa-trash-o" title="초기화"></i></button>');
    	
    	$li.append($button);
    	
    	$search.parent().after($li);
    	
    	$(".resetBtn").on("click", function(){
    		var $this = $(this);
    		var $box = $this.closest(".searchAreaBox");
    		
    		var inputs = $box.find("input");
    		inputs.each(function(index, item){ item.value = ""; });
    		
    		var combos = $box.find("select");
    		combos.each(function(index, item){ $(item).find("option:first").prop("selected",true) });
    		
    	})
    }
    
    $.fn.searchDetailBtnOnClickEvt = function(){
    	$(this).on("click", ".searchDetailBtn", function(){
    		var $this = $(this);
    		document.vForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		$.popAction.width = 1300;
			$.popAction.height = 650;
			$.popAction.target = "distraumaResearchRespondResult";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.vForm;
			$.popAction.init();
    	})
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
    
    $.fn.researchBatchTest = function(){
    	$(this).on("click", function(){
    		$.ajax({
    			type : "GET",
    			url: "/ncts/research/researchBatchTest.do",
    			data: {},
    			dataType : "json",
    			success: function(data) {
    				if(data.success == "success") alert("완료");
    			},
    		})
    	})
    }
    
    $.fn.allCheckOnChangeEvt = function(){
    	$(this).on("change", function(){
    		var $this = $(this);
    		var $excelDate = $(".excelDate");
    		if($this.is(":checked")) {
    			$excelDate.val("").prop("disabled", true);
    		} else {
    			$excelDate.prop("disabled", false);
    		}
    	})
    }
    
    $.fn.excelDownOnClickEvt = function() {
    	$(this).on("click", function(e){
    		var $this = $(this);
    		
    		var excelGubun = $this.data("excelGubun");
    		
    		if(excelGubun == "01") {
		    	var $excelDate = $(".excelDate");
		    	var selectNum = 0;
		    	if($("#allCheck:checked").length == 0) {
		    		$excelDate.each(function(){
		    			if($(this).val() == "") selectNum++;
		    		})
		    		if(selectNum == "2") {
		    			alert("검색일자를 선택해주세요.");
		        		return false;
		    		}
		    	}
    		}
	    	if(!confirm("엑셀다운로드하시겠습니까?")) return false;
	    	$("#downInsertBtn").downInsertBtnOnClick(baseInfo.insertKey, $this);
	    	$("#downPopup").closest(".dim-layer").show();
    	})
    }
    
    $.excelDownload = function(e, $this){
    	
    	var gubun = $this.data("excelGubun");
		var $selector = gubun == "01" ? $(".index:checked") : $this.closest("tr").find(".index");
		
		var obj = $.hiddenObj($selector);
		var registSeq2 = $("input.index2:checked").val();
		
		excelPg = 1;
        with(document.sForm){
            target = "";
            sDate03.value = $("#sDate03").val();
            sDate04.value = $("#sDate04").val();
            allCheck.value = $("#allCheck").val();
            researchRegistSeq.value = $selector.val();
            
            if(registSeq2 != ''){
	            researchRegistSeq2.value = registSeq2;
	            
	            if($('#'+registSeq2).val() == "14"){
		            researchRegistSet.value = "15_14";
		            excelFileNm.value = gubun == "01" ? "researchCodingBookList_15_14" : "researchSumryList_"+obj.researchSet;
	            	
	            }else if($('#'+registSeq2).val() == "36"){
		            researchRegistSet.value = "37_36";
		            excelFileNm.value = gubun == "01" ? "researchCodingBookList_37_36" : "researchSumryList_"+obj.researchSet;
	            	
	            }
            }else{
	            excelFileNm.value = gubun == "01" ? "researchCodingBookList_"+obj.researchSet : "researchSumryList_"+obj.researchSet;
            }
            excelPageNm.value = obj.title + (gubun == "01" ? "_데이터_" : "_결과요약_") + $.toDay();
            action = baseInfo.excel;
            submit();
            
            $.setCookie("fileDownloadToken","false");
            $.loadingBarStart(e);
            $.checkDownloadCheck();
        }
    }

	$.initView = function(){
		$.onClickTableTr();
		$.addSearchResetBtnControl();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
		//$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("body").targetPagingBtnOnClickEvt();
		$("body").closeBtnOnClickEvt();
		$("#realTimeSearchBtn").realTimeSearchBtnOnClickEvt();
		$("body").pdfSendBtnOnClickEvt();
		$("body").searchDetailBtnOnClickEvt();
		$("#batchTestBtn").researchBatchTest();
		$("#allCheck").allCheckOnChangeEvt();
		$(".excelDown").excelDownOnClickEvt();
		
		$("body").on("keydown", function(e){
	        $.loadingBarKeyDown(e, excelPg);
        })
        
        $("#buttonMap .wp25").removeClass("wp25");
	}
	
	$.initView();
})

const distSearchBtn = () => {
	
	let newValue = "<마음건강검사 안내>\n";
		newValue += "보건복지부 국가트라우마센터 입니다.\n"
		newValue += "재난으로 심리적 어려움을 겪고 있는 분들을 위해 마음건강검사를 진행하고자합니다.\n"
		newValue += "마음건강검사를 받아보세요.\n"
		newValue += "(http://survey.nct.go.kr"+researchRegistNewUrl2+") ㆍ평가결과에 따라 상담이 꼭 필요하신 분들께 전화드리겠습니다.\n"
		newValue += "* 마음건강검사 결과는 평가 시 기록하신 이메일(E-mail)로 검사 다음 날 이후받으실 수 있습니다.\n"
		newValue += "국가트라우마센터는 심리 회복을 위해 정신건강 전문가 상담을 제공하고 있습니다.\n"
		newValue += "1. 국가트라우마센터\n"
		newValue += "대표전화 02-2204-0001*평일 운영 : 주간(08:30~17:30)\n"
		newValue += "2. 귀하의 거주 지역 정신건강복지센터 1577-0199 (24시간 운영)\n"
		newValue += "보건복지부 국가트라우마센터";
	document.getElementById('smsText').value = newValue;
	  
	$("#smsPopup").closest(".dim-sms-layer").show();
}

const distSearchCloseBtn = () => {
	$("#smsPopup").closest(".dim-sms-layer").hide();
}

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
		<%-- <c:if test="${paginationInfo.userId eq 'master' }">
			<button type="button" id="batchTestBtn" class="btn fR">TEST</button>
		</c:if> --%>
		
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
          		<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
	          		<input type="hidden" name="cudAuth" value="Y">
          		</sec:authorize>
          		<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
	          		<input type="hidden" name="cudAuth" value="N">
          		</sec:authorize>
				<input type="hidden" name="researchRegistSeq" id="researchRegistSeq" value="">
				<input type="hidden" name="researchRegistSeq2" id="researchRegistSeq2" value="">
				<input type="hidden" name="researchRegistSet" id="researchRegistSet" value="">
				<input type="hidden" name="researchRegistNewUrl" id="researchRegistNewUrl" value="">
				<input type="hidden" name="researchRegistTitle" id="researchRegistTitle" value="">
				<input type="hidden" name="cudAuth" id="cudAuth" value="">
				<input type="hidden" name="sDate03" value="">
				<input type="hidden" name="sDate04" value="">
				<input type="hidden" name="allCheck" value="">
				<input type="hidden" name="excelPageNm" value="">
				<input type="hidden" name="excelFileNm" value="">
				<input type="hidden" name="researchRegistGubun" id="researchRegistGubun" value="<c:out value='${empty RESEARCH_REGIST_GUBUN ? param.researchRegistGubun : RESEARCH_REGIST_GUBUN}'/>">
				<div class="fL wp85">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">센터명</label>
						</li>
						
						<c:choose>
							<c:when test="${paginationInfo.userId eq 'bkahn7' }">
								<li class="w150 mr5">
									<select name="centerCd" class="form-control">
										<option value="">전체</option>
										<c:forEach var="center" items="${centerList }" varStatus="idx">
											<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
										</c:forEach>
									</select><i></i>
								</li>
							</c:when>
							<c:otherwise>
								<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
									<li class="w150 mr5">
										<select name="centerCd" class="form-control">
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
							</c:otherwise>
						</c:choose>
						
						
						
                        <li class="smart-form ml5">
						    <label class="label">글 제목</label>
						</li>
						<li class="w200">
							<input type="text" id="searchKeyword1" name="searchKeyword1" class="form-control" value='<c:out value="${param.searchKeyword1}"/>'>
						</li>
						
                        <li class="smart-form ml5">
						    <label class="label">평가지 종류</label>
						</li>
						
						<li class="w300">
							<select class="form-control" name="searchCondition1">
								<option value="">전체</option>
								<c:forEach var="list" items="${codeMap.RESEARCHSET }" varStatus="idx">
									<c:if test="${list.SURVEY_SEQ eq '12' or list.SURVEY_SEQ eq '13' or list.SURVEY_SEQ eq '14' or list.SURVEY_SEQ eq '36' or list.SURVEY_SEQ eq '15' or list.SURVEY_SEQ eq '37' or list.SURVEY_SEQ eq '31' or list.SURVEY_SEQ eq '32' or list.SURVEY_SEQ eq '33'}">
										<option value="<c:out value='${list.SURVEY_SEQ }'/>" <c:out value='${param.searchCondition1 eq list.SURVEY_SEQ ? selected : "" }'/>><c:out value="${list.SURVEY_NM }"/></option>
									</c:if>
								</c:forEach>
							</select>
						</li>
						
						<li class="smart-form ml5">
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
                        
						<li class="ml10">
							<button class="btn btn-primary searchResetBtn" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				<div class="fR wp15" id="buttonMap">
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="list"     name="formType"/>
					<jsp:param value="2,3,4"     name="buttonYn"/>
				</jsp:include>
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
							<col width="30%">
							<col width="25%">
							<col width="15%">
							<col width="10%">
							<col width="10%">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th>no</th>
								<th>글 제목</th>
								<th>평가지 종류</th>
								<th>기간</th>
								<th>참여인원</th>
								<th>결과요약</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr><td colspan="6">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="status">
								<tr class="tr_clr_2">
									<td class="invisible">
										<input type="checkbox" class="index" value="<c:out value='${list.RESEARCH_REGIST_SEQ }'/>">
										<input type="checkbox" class="index2" value="<c:out value='${list.RESEARCH_REGIST_SUB_SEQ}'/>">
										<input type="hidden" name="dateStartYn" value="<c:out value='${list.DATE_UD_START_YN }'/>">
										<input type="hidden" name="smsYn" value="<c:out value='${list.SMS_UD_YN }'/>">
										<input type="hidden" name="researchSet" value="<c:out value='${list.RESEARCH_REGIST_SET}'/>">
										<input type="hidden" name="<c:out value='${list.RESEARCH_REGIST_SUB_SEQ}'/>" id="<c:out value='${list.RESEARCH_REGIST_SUB_SEQ}'/>" value="<c:out value='${list.RESEARCH_REGIST_SUB_SET}'/>">
										<input type="hidden" name="title" value="<c:out value='${list.RESEARCH_REGIST_TITLE }'/>">
										<input type="hidden" name="url" value="<c:out value='${list.RESEARCH_REGIST_NEW_URL }'/>">
										<input type="hidden" name="researchRegistNmpr" value="<c:out value='${list.RESEARCH_REGIST_NMPR }'/>">
									</td>
									<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage+ status.index)}"/></td>
									<td><c:out value="${list.RESEARCH_REGIST_TITLE}"/></td>
									<td><c:out value="${list.RESEARCH_REGIST_SET_NM}"/></td>
									<td><c:out value="${list.RESEARCH_REGIST_START_YMD }"/> ~ <c:out value="${list.RESEARCH_REGIST_END_YMD }"/></td>
									<td><c:out value="${list.RESEARCH_REGIST_NMPR }"/>명</td>
									<td>
										<c:if test="${list.RESEARCH_REGIST_SET eq '12' or list.RESEARCH_REGIST_SET eq '13' or list.RESEARCH_REGIST_SET eq '31' or list.RESEARCH_REGIST_SET eq '32' or list.RESEARCH_REGIST_SET eq '33'}">
											<button type="button" class="btn btn-primary ml2 mb5 fL excelDown" data-excel-gubun="02">다운로드</button>
										</c:if>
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
							<col width="20%">
							<col width="30%">
							<col width="20%">
							<col width="30%">
						</colgroup>
						<tbody id="detailTable">
							<tr><td colspan="4" class="textAlignCenter">항목을 선택해주세요.</td></tr>
						</tbody>
					</table>
					
			        <form name="vForm" id="vForm" method="post">
						<div class="search respondSearch invisible">
			          		<input type="hidden" name="respondSeq" value="">
			          		<input type="hidden" name="researchRegistSeq" value="">
							<input type="hidden" name="researchRegistSet" value="">
							<input type="hidden" name="currentPageNo" id="currentPageNo" value='<c:out value="${pagination.currentPageNo}"/>'>
							<input type="hidden" name="<c:out value='${_csrf.parameterName}'/>" value="<c:out value='${_csrf.token}'/>" />
							<input type="hidden" name="procType" value="<c:out value='${common.procType }'/>">
							<input type="hidden" name="respondCheckVal" id="respondCheckVal" value="">
							<input type="hidden" name="pageType" id="pageType" value="nctsresearch">
							<input type="hidden"  name="jrf" value="evalReport_nctsresearch.jrf" />
							<div class="fL wp85">
								<ul class="searchAreaBox">
			                        <%-- <li class="smart-form ml5">
									    <label class="label">이름</label>
									</li>
									<li class="w100">
										<input type="text" id="searchKeyword2" name="searchKeyword2" class="form-control" value='<c:out value="${param.searchKeyword2}"/>'>
									</li>
									
			                        <li class="smart-form ml5">
									    <label class="label">생년월일</label>
									</li>
									<li class="w80">
										<input type="text" id="searchKeyword3" name="searchKeyword3" class="form-control" value='<c:out value="${param.searchKeyword3}"/>'>
									</li>
									
			                        <li class="smart-form ml5 dynmcLi">
									    <label class="label">연락처</label>
									</li>
									<li class="w110 dynmcLi">
										<input type="text" id="searchKeyword4" name="searchKeyword4" class="form-control" value='<c:out value="${param.searchKeyword4}"/>'>
									</li>
									
			                        <li class="smart-form ml5 dynmcLi9">
									    <label class="label">프로그램 참여일</label>
									</li>
									<li class="w110 dynmcLi9">
										<input type="text" id="searchKeyword11" name="searchKeyword11" class="form-control" value='<c:out value="${param.searchKeyword11}"/>'>
									</li>
								
									<li class="ml5 w100 dynmcLi">
										<select class="form-control" name="searchCondition2">
											<option value="">전체</option>
											<option value="P" ${param.searchCondition2 eq 'P' ? "selected" : "" }>P(발송준비중)</option>
											<option value="R" ${param.searchCondition2 eq 'R' ? "selected" : "" }>R(발송준비)</option>
											<option value="I" ${param.searchCondition2 eq 'I' ? "selected" : "" }>I(발송중)</option>
											<option value="S" ${param.searchCondition2 eq 'S' ? "selected" : "" }>S(발송성공)</option>
											<option value="F" ${param.searchCondition2 eq 'F' ? "selected" : "" }>F(발송실패)</option>
											<option value="U" ${param.searchCondition2 eq 'U' ? "selected" : "" }>U(수신거부)</option>
											<option value="C" ${param.searchCondition2 eq 'C' ? "selected" : "" }>C(발송취소)</option>
											<option value="PF" ${param.searchCondition2 eq 'PF' ? "selected" : "" }>PE(일부실패)</option>
										</select>
									</li> --%>
									
									<li class="ml10 respondSearchLi" id="respondSearchLi">
										<button class="btn btn-primary searchResetBtn respondSearchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
									</li>
									<li class="ml-1 ml5 respondSearchLi">
										<button class="btn btn-default resetBtn" type="button"><i class="fa fa-trash-o" title="초기화"></i></button>
									</li>									
								</ul>
								
							</div>
						</div>
						<ul class="searchAreaBox excelBox">
							<button type="button" class="btn btn-primary ml2 mb5 invisible respondProcBtn fL" id="realTimeSearchBtn"><i class="fa fa-search"></i> 실시간조회</button>
							<button type="button" class="btn btn-default ml2 invisible excelDown fR" type="button" data-excel-gubun="01"><i class="fa fa-print" title="원자료다운로드"></i> 원자료다운로드</button>
	                        <li class="smart-form ml5" style="float:right !important;">
								<label class="checkbox checkboxCenter col"><input type="checkbox" id="allCheck" name="allCheck" value="Y"><i></i></label>
								<span class="col mt5 mr5" style="padding-left:0px;">전체</span>
							</li>
							<li class="smart-form ml5" style="float:right !important;">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal excelDate" name="sDate04" id="sDate04" value='<c:out value=""/>'/>
	                            </label>
	                        </li>
	                        <li class="ml5" style="line-height: 32px; float:right !important;">
	                            <label class="label">-</label>
	                        </li>
							<li class="smart-form ml5" style="float:right !important;">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal excelDate" name="sDate03" id="sDate03" value='<c:out value=""/>'/>
	                            </label>
	                        </li>
						</ul>
						
						<div id="targetList" style="overflow-x:auto;margin-top:50px;">
						</div>
					</form>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
		<div class="dim-sms-layer" style="display:none;">
			<div class="dimBg"></div>	
			<div id="smsPopup" class="popup-con2">
			    <div class="close_box fClr" style="text-align:left;">
			        <p class="tit fLeft">자동문자 문구</p>
			        <a href="javascript:distSearchCloseBtn();" class="fRight closeBox"><i class="fa fa-times"></i></a>
			    </div>
			        <div class="text_box">
			            <textarea name="smsText" id="smsText" cols="30" rows="10" placeholder="">
			            </textarea>
			            <button type="button" onclick="distSearchCloseBtn();">닫기</button>
			        </div>
			</div>
		</div>			
		
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/downloadReasonPopup.jsp" flush="false" />

<script id="detail-template" type="text/x-handlebars-template">
<tr>
	<th>글 제목</th>
{{#if RESEARCH_REGIST_NEW_URL2}}
	<td colspan="2" class="tb_word">{{RESEARCH_REGIST_TITLE}}</td>
	<td colspan="2">
		<label class="label">자동문자글</label>
		<button class="btn btn-default" type="button" onclick="distSearchBtn();">
		  <i class="fa fa-search" title="조회"></i>
		</button>
	</td>
{{else}}
	<td colspan="4" class="tb_word">{{RESEARCH_REGIST_TITLE}}</td>
{{/if}}
</tr>
<tr>
	<th>평가지 종류</th>
	<td colspan="4">{{RESEARCH_REGIST_SET_NM}}</td>
</tr>
<tr>
	<th>담당자 번호</th>
	<td colspan="4">{{RESEARCH_REGIST_CHARGER_TEL1}}-{{RESEARCH_REGIST_CHARGER_TEL2}}-{{RESEARCH_REGIST_CHARGER_TEL3}}</td>
</tr>
<tr>
	<th scope="row">평가기간</th>
	<td>{{RESEARCH_REGIST_START_YMD}} {{RESEARCH_REGIST_START_H}}:{{RESEARCH_REGIST_START_I}} ~ {{RESEARCH_REGIST_END_YMD}} {{RESEARCH_REGIST_END_H}}:{{RESEARCH_REGIST_END_I}}</td>
	<th scope="row">평가지 url</th>
	<td style="font-family:times new Roman">
		{{#ifeq LOCATION_HOST 'd-mhis.nct.go.kr'}}http://survey.nct.go.kr{{/ifeq}}{{#ifeq LOCATION_HOST 'test.nct.go.kr'}}http://survey.nct.go.kr{{/ifeq}}{{RESEARCH_REGIST_NEW_URL}}
	</td>
</tr>
{{#if RESEARCH_REGIST_NEW_URL2}}
<tr>
	<th>평가상태</th>
	<td>
		{{#ifeq RESEARCH_REGIST_ACTVT "N"}}평가 비활성화{{/ifeq}}
		{{#ifeq RESEARCH_REGIST_ACTVT "Y"}}{{RESEARCH_STATUS}}{{/ifeq}}
	</td>
	<th scope="row">아동설문 url</th>
	<td style="font-family:times new Roman">
		{{#ifeq LOCATION_HOST 'd-mhis.nct.go.kr'}}http://survey.nct.go.kr{{/ifeq}}{{#ifeq LOCATION_HOST 'test.nct.go.kr'}}http://survey.nct.go.kr{{/ifeq}}{{RESEARCH_REGIST_NEW_URL2}}
	</td>
</tr>
{{else}}
<tr>
	<th>평가상태</th>
	<td colspan="4">
		{{#ifeq RESEARCH_REGIST_ACTVT "N"}}평가 비활성화{{/ifeq}}
		{{#ifeq RESEARCH_REGIST_ACTVT "Y"}}{{RESEARCH_STATUS}}{{/ifeq}}
	</td>
</tr>
{{/if}}
<tr>
	<th scope="row">활성화 여부</th>
	<td>{{RESEARCH_REGIST_ACTVT}}</td>
	<th scope="row">참여인원</th>
	<td>
		{{RESEARCH_REGIST_NMPR}}명
	</td>
</tr>
<tr>
	<th scope="row">센터명</th>
	<td>{{CENTER_NM}}</td>
	<th scope="row">재난명</th>
	<td>{{DIST_NM}}</td>
</tr>
<tr>
	<th scope="row">등록일시</th>
	<td>{{FRST_REGIST_PNTTM}}</td>
	<th>작성자</th>
	<td colspan="4">{{FRST_USER_NM}}</td>
</tr>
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

<script id="respond-template" type="text/x-handlebars-template">
{{#ifeq RESEARCH_REGIST_SET '9'}}
	<li class="smart-form ml5">
    	<label class="label">프로그램 참여일</label>
	</li>
	<li class="w110">
		<input type="text" id="searchKeyword5" name="searchKeyword5" class="form-control inputcal" value="{{searchKeyword5}}">
	</li>
	{{else}}
		{{#ifeq RESEARCH_REGIST_SET '7'}}
			<li class="smart-form ml5">
    			<label class="label">이름</label>
			</li>
			<li class="w100">
				<input type="text" id="searchKeyword2" name="searchKeyword2" class="form-control" value="{{searchKeyword2}}">
			</li>

			<li class="smart-form ml5">
    			<label class="label">생년월일</label>
			</li>
			<li class="w80">
				<input type="text" id="searchKeyword3" name="searchKeyword3" class="form-control" value="{{searchKeyword3}}">
			</li>
		{{else}}
			<li class="smart-form ml5">
    			<label class="label">이름</label>
			</li>
			<li class="w100">
				<input type="text" id="searchKeyword2" name="searchKeyword2" class="form-control" value="{{searchKeyword2}}">
			</li>

			<li class="smart-form ml5">
    			<label class="label">생년월일</label>
			</li>
			<li class="w80">
				<input type="text" id="searchKeyword3" name="searchKeyword3" class="form-control" value="{{searchKeyword3}}">
			</li>

			<li class="smart-form ml5">
    			<label class="label">연락처</label>
			</li>
			<li class="w110">
				<input type="text" id="searchKeyword4" name="searchKeyword4" class="form-control" value="{{searchKeyword4}}">
			</li>

			<li class="ml5 w100">
				<select class="form-control" name="searchCondition2">
					<option value="">전체</option>
					<option value="P" <c:out value="${searchCondition2 eq 'P' ? selected :'' }"/>>P(발송준비중)</option>
					<option value="R" <c:out value="${searchCondition2 eq 'R' ? selected :'' }"/>>R(발송준비)</option>
					<option value="I" <c:out value="${searchCondition2 eq 'I' ? selected :'' }"/>>I(발송중)</option>
					<option value="S" <c:out value="${searchCondition2 eq 'S' ? selected : ''}"/>>S(발송성공)</option>
					<option value="F" <c:out value="${searchCondition2 eq 'F' ? selected :'' }"/>>F(발송실패)</option>
					<option value="U" <c:out value="${searchCondition2 eq 'U' ? selected :'' }"/>>U(수신거부)</option>
					<option value="C" <c:out value="${searchCondition2 eq 'C' ? selected :'' }"/>>C(발송취소)</option>
					<option value="PF" <c:out value="${searchCondition2 eq 'PF' ? selected : '' }"/>>PE(일부실패)</option>
				</select>
			</li>

		{{/ifeq}}
{{/ifeq}}
</script>