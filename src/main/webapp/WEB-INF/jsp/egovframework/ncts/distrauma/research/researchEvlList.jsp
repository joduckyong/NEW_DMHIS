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
  

	.separator {
	    font-size: 2em;
	    vertical-align: middle;
	}

</style>
<script type="text/javascript">

$(function(){
	var excelPg = 0;
	
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "${pageInfo.READ_AT eq 'Y' ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
			dUrl : "/ncts/distrauma/research/researchEvlManageProc.do",
			excel: "/ncts/distrauma/research/researchExcelDownload.do",
			pop01: "/ncts/distrauma/dist/common/distListPopup01.do",
			pop02: "/ncts/distrauma/risk2/common/registerListPopup.do",
			pop03 : "/ncts/research/researchRespondResultPopup.do",
			pop04 : "/ncts/distrauma/research/researchRespondManualPopup.do",
			pop05 : "/ncts/distrauma/research/cstiCnncPopup.do",
			pop06 : "/ncts/distrauma/research/cstiDisCnncPopup.do",
			evalResultPop: "/ncts/distrauma/research/evl/evlResult.do",
			urlPop: "/ncts/distrauma/research/urlSearchPopup.do"
			
	}
	
	$.dataDetail = function(index){
		//if($.isNullStr(index)) return false;
		
		if(!$.isNullStr(index)) {
			var $selector = $(".index:checked");
			var obj = $.hiddenObj($selector);
			document.sForm.evalSeq.value = index;
			document.sForm.evalTy.value = obj.evalTy;
			document.sForm.oriRegisterSeq.value = obj.registerSeq;
			document.sForm.researchRegistSet.value = obj.researchRegistSet;
			$.ajax({
				type: 'POST',
				url: "/ncts/distrauma/research/selectResearchEvlAllDetail.do",
				data: $("#sForm").serialize(),
				dataType: "json",
				success: function(data) {
					if(data.success == "success"){
						if(data.evlDetail.EVAL_TY == "") $("#saveBtn, #updBtn").not(".excelDown").prop("disabled", true);
						else $("#saveBtn, #updBtn").not(".excelDown").prop("disabled", false);
						$("#detailTable").handlerbarsCompile($("#detail-template"), data);
					}
				}
			})
		} else {
			document.sForm.evalSeq.value = '';
			document.sForm.evalTy.value = '';
			document.sForm.oriRegisterSeq.value = '';
			document.sForm.researchRegistSet.value = '';
			$("#detailTable").html('<tr class="noCheck"><td colspan="4" class="textAlignCenter">항목을 선택해주세요.</td></tr>');
			$("#saveBtn, #updBtn").not(".excelDown").prop("disabled", false);
		}
	}

	$.fn.procBtnOnClickEvt = function(url, key){
		var _this = $(this);
		_this.on("click", function(){
			if(baseInfo.insertKey != key){
				if($("input.index:checked").size() <= 0) {
					alert("항목을 선택하시기 바랍니다.");
					return false;
				}else{
					var idx = $("input.index:checked");
					var obj = $.hiddenObj(idx);
					document.sForm.evalSeq.value = idx.val();
					document.sForm.oriRegisterSeq.value = obj.registerSeq;
					document.sForm.registerNo.value = obj.registerNo;
				} 
			}else{
				document.sForm.evalSeq.value = "";
			}	
			
			if(baseInfo.deleteKey == key){
				$.delAction(url, key);
			}else{
				if(baseInfo.insertKey == key && $("#registerSeq").val()=="" ){
					alert("경험자를 검색해주세요.");
					return;
				}
				$.procAction(url, key);
			}
		})
	}
	
	$.procAction = function(pUrl, pKey){
		with(document.sForm){
			procType.value = pKey;
			action = pUrl;
			target='';
			submit();
		}
	}
	
	$.delAction = function(pUrl, pKey){
		if(!confirm("삭제 시 상담지에 연결된 데이터도 삭제됩니다.\n삭제하시겠습니까? ")) return false;
		var $selector = $(".index:checked");
		var obj = $.hiddenObj($selector);
		document.sForm.oriRegisterSeq.value = obj.registerSeq;
		document.sForm.procType.value = pKey;
		$.ajax({
			type: 'POST',
			url: pUrl,
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				alert(data.msg);
				if(data.success == "success"){
					$.searchAction();
				}
			}
		});
	}
	
	$.searchAction = function(){
		/* if($.isNullStr($("#searchKeyword2").val())){
			alert("경험자를 검색하시기 바랍니다.");
			return false;
		} */
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
			target='';
            submit();
        }
	}
	
	$.onClickTableTr2 = function(){
		var $listtable = $(".listtable2 > tbody > tr");
		
		$listtable.on("click", function(e){
			if(e.target.tagName == "BUTTON") return false;
			var $this = $(this);
			var $body = $this.parent();
			var $chkbox = $this.find("td.invisible:first > input[type=checkbox]");
			var $hidden = $this.find("td.invisible:first > input[type=hidden]");
			var $tr = $this.closest('tr');
			var obj = {};  
			var $trCheck = $(".listtable2 > tbody > tr").not($this).find(".index:checked");
			var noCheckLength = $("#detailTable .noCheck").length;
			
			if($trCheck.length > 0) {
				$trCheck.prop("checked", false);
				$trCheck.closest("tr").removeClass("tr_clr_2");
			}
			if(noCheckLength > 0) $chkbox.prop("checked", false);
			
			if($chkbox.is(":checked")){
				$chkbox.prop("checked", false);
				$tr.removeClass("tr_clr_2");
				$.dataDetail('');					
			}else{
				if($hidden.size() > 0){
					$hidden.each(function(){
						obj[$(this).attr("name")] = $(this).val(); 
					})	
				}
				
				$chkbox.prop("checked", true);
				$tr.addClass("tr_clr_2");
				if(typeof $.dataDetail != "undefined" ) $.dataDetail($chkbox.val(), obj);
			}
		})
		
		$listtable.find("td.invisible:first > input[type=checkbox]").prop("checked", false);
	}			
	
	$.fn.registerSearchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			if($("#searchKeyword1").val()=="" ){
				alert("재난명을 먼저 검색해주세요.")
				return;
			}
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.sForm;
			$.popAction.init();
			
		})
	}
	
	$.popRegisterSeqChange = function(obj){
		$("#registerSeq").val(obj.registerSeq);
		$("#registerNo").val(obj.registerNo);
		$("#searchKeyword2").val(obj.registerNm);
		$("#searchCondition2").val(obj.searchCondition2);
		
		$.searchAction();
	}
	
	$.fn.distSearchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.sForm;
			$.popAction.init();
		})
	}
	
	$.popDistSeqChange = function(obj){
		$("#distSeq").val(obj.distSeq);
		$("#distType").val(obj.distType);
		$("#searchCondition1").val(obj.distSeq);
		$("#searchKeyword1").val(obj.distNm);
		//$("#searchCondition2").val(obj.seSeq);
		$("#infectious").val(obj.infectious);
		$("#searchKeyword2").val('');
		//$("#searchCondition3 option").eq(2).prop("selected", true);
		$("#registerSeq").val('');
		$("#oneDayReprt").val(obj.oneDayReprt);
		$("#centerCd").val(obj.centerCd);
		$("#distManageNm").val(obj.distManageNm);
		
		 $.getJSON('/ncts/distrauma/risk2/common/disasterSeList.do', { distSeq : obj.distSeq  }, function(data) {
			 var $combo = $("#searchCondition2");
			 $combo.empty();
			 $combo.append('<option value="">전체</option>');
			 
			 $.each(data, function(i, v){
				 var $option = $("<option></option>");
				 $option.val(v.SE_SEQ);
				 $option.text(v.SE);
				 
				 if(!$.isNullStr(obj.seSeq) && obj.seSeq == v.SE_SEQ){
					 $option.prop("selected", true);	 
				 }
				 $combo.append($option);
			 })
			  $.searchAction(); 
		 });
	}	
	
	$.fn.searchDetailBtnOnClickEvt = function(){
    	$(this).on("click", function(){
    		var $this = $(this);
    		var obj = $.hiddenObj($this.closest("tr").find(".index"));

    		document.sForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		document.sForm.researchRegistSeq.value = obj.researchRegistSeq;
    		document.sForm.researchRegistSet.value = obj.researchRegistSet;
    		document.sForm.cstiSeq.value = obj.cstiSeq;
    		document.sForm.importSn.value = obj.importSn;
    		
    		$.popAction.width = 1300;
			$.popAction.height = 650;
			$.popAction.target = "researchRespondResult2";
			$.popAction.url = baseInfo.pop03;
			$.popAction.form = document.sForm;
			$.popAction.init();
    	})
    }
	
	$.popUbiReportVform = function(){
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
    	$(this).on("click", function(){
    		/* excelPg = 1;
    		$.setCookie("fileDownloadToken","false");
            $.loadingBarStart(e);
            $.checkDownloadCheck(); */
            
    		var $this = $(this);
            var $index = $this.closest("tr").find(".index");
    		var obj = $.hiddenObj($index);
    		
    		if(obj.dataType == "01") {
    			document.vForm.evalSeq.value = $index.val();
    			document.vForm.respondSeq.value = '';
    		}
    		else if(obj.dataType == "02") {
    			document.vForm.respondSeq.value = $index.val();
    			document.vForm.evalSeq.value = '';
    		}
    		document.vForm.registerSeq.value = obj.registerSeq;
    		document.vForm.researchRegistSeq.value = obj.researchRegistSeq;
    		document.vForm.researchRegistSet.value = obj.researchRegistSet;
    		document.vForm.cstiSeq.value = obj.cstiSeq;
    		document.vForm.importSn.value = obj.importSn;
    		document.vForm.procType.value = baseInfo.insertKey;
    		document.vForm.centerNm.value = $("#distManageNm").val();
    		
    		 $.popUbiReportVform();
    		/* $.ajax({
    			type: 'POST',
				url: "/ncts/research/researchPdfSendmail.do",
				data: $("#vForm").serialize(),
				dataType: "json",
				success: function(data) {
					if(data.success == "success"){
						alert("다운로드 폴더에 저장되었습니다.");
						//$.searchAction();
					} else alert("PDF 생성에 실패하였습니다.");
				}
    		}) */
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
	
	$.fn.respondSearchBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var searchCondition1 = $("#searchCondition1").val();
			var registerSeq = $("#registerSeq").val();
			var searchKeyword4 = $("#searchKeyword4").val();
			var newUrl = $("#searchKeyword6").val();
			
			if(searchCondition1 == "") {
				alert("재난명을 검색해주세요.");
				return false;
			}
			if(registerSeq == "") {
				alert("경험자를 검색해주세요.");
				return false;
			}
			else if(newUrl.length == 0) {
				alert("url명은 필수 검색조건입니다.");
				return false;
			}
			else {
	    		/* document.cForm.respondSeq.value = $this.closest("tr").find(".index").val();
	    		document.cForm.respondSeq.value = $this.closest("tr").find(".index").val();
	    		document.cForm.respondSeq.value = $this.closest("tr").find(".index").val();
	    		document.cForm.respondSeq.value = $this.closest("tr").find(".index").val(); */
	    		$.popAction.width = 1300;
				$.popAction.height = 650;
				$.popAction.target = "researchRespondManualPopup";
				$.popAction.url = baseInfo.pop04;
				$.popAction.form = document.maform;
				$.popAction.init();
			}
			
		})
	}	
	
    $.fn.excelDownOnClickEvt = function() {
    	$(this).on("click", function(e){
    		var $this = $(this);
    		
	    	if(!confirm("엑셀다운로드하시겠습니까?")) return false;
	    	$("#downInsertBtn").downInsertBtnOnClick(baseInfo.insertKey, $this);
	    	$("#downPopup").closest(".dim-layer").show();
    	})
    }
    
    $.excelDownload = function(e, $this){
		excelPg = 1;
        with(document.sForm){
            target = "";
            excelPageNm.value = $("#searchKeyword1").val() + "_직접입력,불러오기_코딩북_" + $.toDay();
            action = baseInfo.excel;
            submit();
            
            $.setCookie("fileDownloadToken","false");
            $.loadingBarStart(e);
            $.checkDownloadCheck();
        }
    }	
    
	$.fn.cnncOpenBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var idx = $this.closest("tr").find(".index");
			var obj = $.hiddenObj(idx);
			document.cForm.registerNo.value = obj.registerNo;
			document.cForm.oriRegisterSeq.value = obj.registerSeq;
			document.cForm.evalSeq.value = idx.val();
			document.cForm.evalSet.value = obj.researchRegistSet;
			document.cForm.dataType.value = obj.dataType;
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "cnncOpenPop";
			$.popAction.url = baseInfo.pop05;
			$.popAction.form = document.cForm;
			$.popAction.init();
			
		})
	}
	$.fn.discnncOpenBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var idx = $this.closest("tr").find(".index");
			var obj = $.hiddenObj(idx);
			document.cForm.registerNo.value = obj.registerNo;
			document.cForm.oriRegisterSeq.value = obj.registerSeq;
			document.cForm.evalSeq.value = idx.val();
			document.cForm.evalSet.value = obj.researchRegistSet;
			document.cForm.dataType.value = obj.dataType;
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "discnncOpenPop";
			$.popAction.url = baseInfo.pop06;
			$.popAction.form = document.cForm;
			$.popAction.init();
			
		})
	}  
	$.fn.evlResultBtnOnClickEvt = function(){
		$(this).on("click", ".evlResultBtn", function(){
			var $this = $(this);
			var idx = $(".index:checked");
			var obj = $.hiddenObj(idx);
			document.cForm.oriRegisterSeq.value = obj.registerSeq;
			document.cForm.evalSeq.value = idx.val();
			document.cForm.evalSet.value = obj.researchRegistSet;
			document.cForm.dataType.value = obj.dataType;
			document.cForm.registerSeq.value = obj.registerSeq;
			document.cForm.registerNo.value = obj.registerNo;
			
			$.popAction.width = 1300;
			$.popAction.height = 700;
			$.popAction.target = "evalResultPop";
			$.popAction.url = baseInfo.evalResultPop;
			$.popAction.form = document.cForm;
			$.popAction.init();
			
		})
	}    
	
	$.fn.urlSearchBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var idx = $this.closest("tr").find(".index");
			
			if($("#searchCondition1").val() == "") {
				alert("재난명을 검색해주세요.");
				return false;
			}			
			if($("#registerSeq").val() == "") {
				alert("경험자를 검색해주세요.");
				return false;
			}			
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "urlSearchPop";
			$.popAction.url = baseInfo.urlPop;
			$.popAction.form = document.maform;
			$.popAction.init();
		})
	}
	
	$.initView = function(){
		$.onClickTableTr2();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$("#registerSearchBtn").registerSearchBtnOnClickEvt();
		
		//$(".searchDetailBtn").searchDetailBtnOnClickEvt();
		$(".pdfSendBtn").pdfSendBtnOnClickEvt();
		
		$("body").on("keydown", function(e){
	        $.loadingBarKeyDown(e, excelPg);
        })
        $(".respondSearchBtn").respondSearchBtnOnClickEvt();
        $.addSearchResetBtnControl();
        
        $(".excelDown").excelDownOnClickEvt();
        $(".cnncOpenBtn").cnncOpenBtnOnClickEvt();
        $(".discnncOpenBtn").discnncOpenBtnOnClickEvt();
        $("#urlSearchBtn").urlSearchBtnOnClickEvt();
        $("body").evlResultBtnOnClickEvt();
        
	}
	
	$.initView();
})

$(document).on("change keyup", "#searchKeyword4", function() {
	$(this).val( $(this).val().replace(/[^0-9]/g, "").replace(/(^02|^0505|^1[0-9]{3}|^0[0-9]{2})([0-9]+)?([0-9]{4})$/,"$1-$2-$3").replace("--", "-") ); 
});
</script>

		
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />

<form name="vForm" id="vForm" method="post">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	<input type="hidden"  name="evalSeq" value="" />
	<input type="hidden"  name="researchRegistSeq" value="" />
	<input type="hidden"  name="researchRegistSet" value="" />
	<input type="hidden"  name="respondSeq" value="" />
	<input type="hidden"  name="cstiSeq" value="" />
	<input type="hidden"  name="importSn" value="" />
	<input type="hidden"  name="pageType" value="distrauma" />
	<input type="hidden"  name="centerNm" value="" />
	<input type="hidden"  name="registerSeq" value="" />
	<input type="hidden"  name="jrf" value="evalReport_distrauma.jrf" />
</form>

<form name="cForm" id="cForm" method="post">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	<input type="hidden"  name="oriRegisterSeq" value="" />
	<input type="hidden"  name="registerSeq" value="<c:out value='${param.registerSeq}'/>" />
	<input type="hidden"  name="registerNo" value="<c:out value='${param.registerNo}'/>" />
	<input type="hidden"  name="dataType" value="" />
	<input type="hidden"  name="evalSeq" value="" />
	<input type="hidden"  name="evalSet" value="" />
</form>

<!-- MAIN CONTENT -->
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" id="pageType" name="pageType" value="distrauma">
				<input type="hidden" id="evalSeq" name="evalSeq" value="">
				<input type="hidden" id="evalTy" name="evalTy" value="<c:out value='${param.evalTy}'/>">
				<input type="hidden" id="researchRegistSet" name="researchRegistSet" value="<c:out value='${param.researchRegistSet}'/>">
				<input type="hidden" id="importSn" name="importSn" value="<c:out value='${param.importSn}'/>">
				<input type="hidden" id="oriRegisterSeq" name="oriRegisterSeq" value="" />
				<input type="hidden" id="excelPageNm" name="excelPageNm" value="" />
				<c:set var="firstValue" value="" />
					<c:forEach var="list" items="${rslist}" varStatus="idx">
						<c:choose>
							<c:when test="${list.RESEARCH_REGIST_SET eq '31' || list.RESEARCH_REGIST_SET eq '32'}">
								<c:set var="firstValue" value="researchRisk2Evl" />
							</c:when>
							<c:otherwise>
								<c:set var="firstValue" value="researchEvlList" />
							</c:otherwise>
						</c:choose>
					</c:forEach>
					
				<input type="hidden" id="excelFileNm" name="excelFileNm" value="<c:out value='${firstValue}'/>" />
				<input type="hidden" id="distManageNm" name="distManageNm" value="<c:out value='${param.distManageNm }'/>" />
				<div class="fL wp70">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">재난명</label>
						</li>
						<li class="w150">
							<input type="hidden" id="distSeq" name="distSeq" value="<c:out value='${param.distSeq}'/>">
							<input type="hidden" id="centerCd" name="centerCd" value="<c:out value='${param.centerCd}'/>">
							<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>" readonly class="form-control">
							<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>" class="form-control">
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="distSearchBtn">
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>
						<li class="smart-form ml5">
						    <label class="label">경험자</label>
						</li>
						<li class="w80">
							<input type="hidden" id="registerSeq" name="registerSeq" value="<c:out value='${param.registerSeq}'/>">
							<input type="hidden" id="registerNo" name="registerNo" value="<c:out value='${not empty param.registerSeq ? param.registerNo:""}'/>">
							<input type="text" id="searchKeyword2" name="searchKeyword2" value="<c:out value='${not empty param.registerSeq ? param.searchKeyword2:""}'/>" readonly class="form-control">
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="registerSearchBtn">
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>
						<li class="smart-form ml5">
						    <label class="label">작성자</label>
						</li>
						<li class="w80">
							<input type="text" id="searchKeyword5" name="searchKeyword5" value="<c:out value='${param.searchKeyword5}'/>" class="form-control">
						</li>
						<li class="ml10">
							<button class="btn btn-primary searchResetBtn" id="searchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				
				<div class="fR wp30">
					<ul class="searchAreaBox fR">
						<c:if test="${pageInfo.EXCEL_AT eq 'Y' }">
							<li><button class="btn btn-default ml2 excelDown" type="button" ><i class="fa fa-print" title="엑셀다운로드"></i> 엑셀다운로드</button></li>
						</c:if>					
						<c:if test="${pageInfo.INSERT_AT eq 'Y' }">
							<li><button class="btn btn-primary ml2" type="button" id="saveBtn"><i class="fa fa-edit" title="등록"></i> 등록</button></li>
						</c:if>
						<c:if test="${pageInfo.UPDATE_AT eq 'Y' }">
							<li><button class="btn btn-primary ml2" type="button" id="updBtn"><i class="fa fa-edit" title="수정"></i> 수정</button></li>
						</c:if>
						<c:if test="${pageInfo.DELETE_AT eq 'Y' }">
							<li><button class="btn btn-danger ml2"  type="button" id="delBtn"><i class="fa fa-cut" title="삭제"></i> 삭제</button></li>
						</c:if>
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
		    		</ul>
		    	</div>	             
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-6">
					<table class="table table-bordered tb_type01 listtable2">
						<colgroup>
							<!-- <col width="15%">
							<col width="25%"> -->
							<col width="*">
							<col width="14%">
							<col width="10%">
							<col width="10%">
							<col width="10%">
							<col width="*">
							<col width="20%">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th>대상자연번</th>
								<th>이름</th>
								<th>평가 일자</th>
								<th>평가 유형</th>
								<th>보고서</th>
								<th>연결상담지</th>
								<th>연결 / 해제</th>
							</tr>
						</thead>
							
						<tbody>
							<c:if test="${empty rslist}">
								<tr><td colspan="6">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="idx">
								<tr class="">
									<td class="invisible">
										<input type="checkbox" class="index" value="<c:out value='${list.EVAL_SEQ }'/>">
										<input type="hidden" name="registerSeq" value="<c:out value='${list.REGISTER_SEQ }'/>">
										<input type="hidden" name="registerNo" value="<c:out value='${list.REGISTER_NO }'/>">
										<input type="hidden" name="evalTy" value="<c:out value='${list.EVAL_TY }'/>">
										<input type="hidden" name="dataType" value="<c:out value='${list.DATA_TYPE }'/>">
										<input type="hidden" name="researchRegistSeq" value="<c:out value='${list.RESEARCH_REGIST_SEQ }'/>">
										<input type="hidden" name="researchRegistSet" value="<c:out value='${list.RESEARCH_REGIST_SET }'/>">
										<input type="hidden" name="importSn" value="<c:out value='${list.IMPORT_SN }'/>">
									</td>
									<td><c:out value="${list.REGISTER_NO }"/></td>
									<td><c:out value="${list.REGISTER_NM }"/></td>
									<td><c:out value="${list.EVAL_DE }"/></td>
									<td><c:out value="${list.EVAL_TY_NM eq '불러오기' ? list.EVAL_TY_NM : '문항별<br>직접입력'}"/></td>
									<td><button type="button" class="btn btn-primary ml2 mb5 pdfSendBtn"><i class="fa fa-search"></i> 확인</button></td>
									<td><c:out value="${fn:replace(fn:replace(fn:replace(fn:replace(fn:replace(fn:replace(list.CNNC_RESULT_F, 'N', '초기'), 'P', '경과'), 'M', '모니터링'), '01', '6'), '02', '12개'), '03', '상시') }"/></td>
									<td>
										<button type="button" class="btn btn-primary ml2 mb5 cnncOpenBtn"><i class="fa fa-link"></i> 연결</button>
										<span class="separator">/</span>
										<button type="button" class="btn btn-primary ml2 mb5 discnncOpenBtn"><i class="fa fa-link"></i> 해제</button>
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
							<tr class="noCheck"><td colspan="4" class="textAlignCenter">항목을 선택해주세요.</td></tr>
						</tbody>
					</table>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
		
		<!-- 수동 가져오기 검색 -->
		<div class="search" style="margin-top:20px !important">
          	<form name="maform" id="maform" method="post">
				<input type="hidden" name="registerSeq" value="<c:out value='${param.registerSeq}'/>">
				<input type="hidden" name="registerNo" value="<c:out value='${param.registerNo}'/>">
				<input type="hidden" name="centerCd" value="<c:out value='${param.centerCd}'/>">
				<input type="hidden" name="distSeq" value="<c:out value='${param.distSeq}'/>">
				<input type="hidden" name="registerHp1" value="<c:out value='${param.registerHp1}'/>">
				<div class="fL wp70">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">url명</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword6" name="searchKeyword6" value="<c:out value='${param.searchKeyword6}'/>" class="form-control">
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="urlSearchBtn">
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>						
						<%-- <li class="smart-form ml5">
						    <label class="label">응답자명</label>
						</li>
                        <li class="ml5 w120">
							<input type="text" id="searchKeyword3" name="searchKeyword3" value="<c:out value="${param.searchKeyword3 }"/>" class="form-control" />
						</li> 
						<li class="smart-form ml5">
						    <label class="label">연락처</label>
						</li>
                        <li class="ml5 w120">
							<input type="text" id="searchKeyword4" name="searchKeyword4" value="<c:out value="${param.searchKeyword4}"/>" class="form-control" maxlength="13"/>
						</li>  --%>
						<li class="ml10">
							<button class="btn btn-primary searchResetBtn respondSearchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			</form>
		</div>

	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/downloadReasonPopup.jsp" flush="false" />

<script id="detail-template" type="text/x-handlebars-template">
<tr>
	<th>재난 관련 스트레스</th>
	<td colspan="3" style="text-align:center;">
		<%-- <button type="button" class="btn btn-primary ml2 mb5 evlResultBtn" data-score-seq="{{evlDetail.STRESS_SCORE_SEQ}}" {{#empty evlDetail.STRESS_SCORE_SEQ}}'disabled'{{/empty}}>결과조회</button> --%>
		<button type="button" class="btn btn-primary ml2 mb5 evlResultBtn" data-score-seq="{{evlDetail.STRESS_SCORE_SEQ}}" >결과조회</button>
	</td>
</tr>
<tr>
	<th>평가항목</th>
	<th>점수/총점</th>
	<th>수준분류</th>
	<th>임상군분류</th>
</tr>
{{#each evlList}}
{{#ifnoteq @key 0}}
<tr>
	<td class="tCenter">{{EVAL_DC}}</td>

	{{#ifeq EVAL_GUBUN "PC-PTSD"}}
		{{#ifeq ../evlDetail.PCPTSD_RESPONSE_AT "N"}}
			<td class="tCenter" colspan="3" style="background: #eee;">무응답</td>
		{{else}}
			<td class="tCenter">{{../evlDetail.PCPTSD_ALL_TOTAL}}/{{../evlDetail.PCPTSD_ALL_MAX_TOTAL}}</td>
			<td class="tCenter">
				{{#ifeq ../evlDetail.PC_PTSD_G 0}}정상{{/ifeq}}
				{{#ifeq ../evlDetail.PC_PTSD_G 1}}주의요망{{/ifeq}}
				{{#ifeq ../evlDetail.PC_PTSD_G 2}}심한 수준{{/ifeq}}
			</td>
			<td class="tCenter">
				{{#ifeq ../evlDetail.PC_PTSD_G_D 0}}정상{{/ifeq}}
				{{#ifeq ../evlDetail.PC_PTSD_G_D 1}}임상군{{/ifeq}}
			</td>
		{{/ifeq}}
	{{/ifeq}}

	{{#ifeq EVAL_GUBUN "PHQ-9"}}
		{{#ifeq ../evlDetail.PHQ9_RESPONSE_AT "N"}}
			<td class="tCenter" colspan="3" style="background: #eee;">무응답</td>
		{{else}}	
			<td class="tCenter">{{../evlDetail.PHQ9_ALL_TOTAL}}/{{../evlDetail.PHQ9_ALL_MAX_TOTAL}}</td>
			<td class="tCenter">
				{{#ifeq ../evlDetail.PHQ9_G 0}}정상{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ9_G 1}}경미한 수준{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ9_G 2}}중간 수준{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ9_G 3}}약간 심한 수준{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ9_G 4}}심한 수준{{/ifeq}}
			</td>
			<td class="tCenter">
				{{#ifeq ../evlDetail.PHQ9_G_D 0}}정상{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ9_G_D 1}}임상군{{/ifeq}}
			</td>
		{{/ifeq}}
	{{/ifeq}}

	{{#ifeq EVAL_GUBUN "GAD-7"}}
		{{#ifeq ../evlDetail.GAD7_RESPONSE_AT "N"}}
			<td class="tCenter" colspan="3" style="background: #eee;">무응답</td>
		{{else}}		
			<td class="tCenter">{{../evlDetail.GAD7_ALL_TOTAL}}/{{../evlDetail.GAD7_ALL_MAX_TOTAL}}</td>
			<td class="tCenter">
				{{#ifeq ../evlDetail.GAD7_G 0}}정상{{/ifeq}}
				{{#ifeq ../evlDetail.GAD7_G 1}}경미한 수준{{/ifeq}}
				{{#ifeq ../evlDetail.GAD7_G 2}}중간 수준{{/ifeq}}
				{{#ifeq ../evlDetail.GAD7_G 3}}심한 수준{{/ifeq}}
			</td>
			<td class="tCenter">
				{{#ifeq ../evlDetail.GAD7_G_D 0}}정상{{/ifeq}}
				{{#ifeq ../evlDetail.GAD7_G_D 1}}임상군{{/ifeq}}
			</td>
		{{/ifeq}}
	{{/ifeq}}

	{{#ifeq EVAL_GUBUN "PHQ-15"}}
		{{#ifeq ../evlDetail.PHQ15_RESPONSE_AT "N"}}
			<td class="tCenter" colspan="3" style="background: #eee;">무응답</td>
		{{else}}		
			<td class="tCenter">{{../evlDetail.PHQ15_ALL_TOTAL}}/{{../evlDetail.PHQ15_ALL_MAX_TOTAL}}</td>
			<td class="tCenter">
				{{#ifeq ../evlDetail.PHQ15_G 0}}정상{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ15_G 1}}경미한 수준{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ15_G 2}}중간 수준{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ15_G 3}}심한 수준{{/ifeq}}
			</td>
			<td class="tCenter">
				{{#ifeq ../evlDetail.PHQ15_G_D 0}}정상{{/ifeq}}
				{{#ifeq ../evlDetail.PHQ15_G_D 1}}임상군{{/ifeq}}
			</td>
		{{/ifeq}}
	{{/ifeq}}

	{{#ifeq EVAL_GUBUN "P4"}}
		{{#ifeq ../evlDetail.P4_RESPONSE_AT "N"}}
			<td class="tCenter" colspan="3" style="background: #eee;">무응답</td>
		{{else}}					
			<td class="tCenter">-</td>
			<td class="tCenter">
				{{#ifnoteq ../evlDetail.P4_G ''}}
					{{#ifeq ../evlDetail.P4_G 0}}위험성 거의 없음{{/ifeq}}
					{{#ifeq ../evlDetail.P4_G 1}}위험성 낮음{{/ifeq}}
					{{#ifeq ../evlDetail.P4_G 2}}위험성 높음{{/ifeq}}
				{{/ifnoteq}}
			</td>
			<td class="tCenter">
				{{#ifnoteq ../evlDetail.P4_G_D ''}}
					{{#ifeq ../evlDetail.P4_G_D 0}}정상{{/ifeq}}
					{{#ifeq ../evlDetail.P4_G_D 1}}임상군{{/ifeq}}
				{{/ifnoteq}}
			</td>
		{{/ifeq}}
	{{/ifeq}}

	{{#ifeq EVAL_GUBUN "VAS"}}
		{{#ifeq ../evlDetail.VAS_RESPONSE_AT "N"}}
			<td class="tCenter" colspan="3" style="background: #eee;">무응답</td>
		{{else}}	
			{{#ifeq ../evlDetail.VAS_SCORE "99"}}
				<td class="tCenter" colspan="3" style="background: #eee;">무응답</td>
				{{else}}
					<td class="tCenter">{{../evlDetail.VAS_ALL_TOTAL}}/{{../evlDetail.VAS_ALL_MAX_TOTAL}}</td>
					<td class="tCenter">-</td>
					<td class="tCenter">-</td>
			{{/ifeq}}
		{{/ifeq}}
	{{/ifeq}}
</tr>
{{/ifnoteq}}
{{/each}}
</script>