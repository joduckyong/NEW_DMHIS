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
</style>

<script type="text/javascript">

$(function(){
	var excelPg = 0;
	var baseInfo = {
		insertKey : "<c:out value='${common.baseType[0].key() }'/>",
		updateKey : "<c:out value='${common.baseType[1].key() }'/>",
		deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
		lUrl : "/ncts/research/researchList.do",
		fUrl : "/ncts/research/researchForm.do",
		dUrl : "/ncts/research/researchProcess.do",
		excel : "/ncts/research/researchCodingbookExcelDownload.do",
		excel2 : "/ncts/research/researchCodingbookExcelZipDownload.do",
		excel3 : "/ncts/research/researchGroupDownload.do",
		pop01 : "/ncts/research/researchRespondRealTimePopup.do",
		pop02 : "/ncts/research/researchRespondResultPopup.do",
		pop03 : "/ncts/research/researchRespondRealTimePopupDetail.do"
	}
	
	$.baseInfoOnSettings = function(){
		var researchRegistGubun = $("#researchRegistGubun").val();
		if(researchRegistGubun == "2") {
			baseInfo.lUrl = "/ncts/research/researchRisk2List.do";
			baseInfo.fUrl = "/ncts/research/researchRisk2Form.do";
		}
		if(researchRegistGubun == "3") {
			baseInfo.lUrl = "/ncts/research/researchRecvry2List.do";
			baseInfo.fUrl = "/ncts/research/researchRecvry2Form.do";
		}
		if(researchRegistGubun == "5") {
			baseInfo.lUrl = "/ncts/research/researchEdc2List.do";
			baseInfo.fUrl = "/ncts/research/researchEdc2Form.do";
		}
	}
	
	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;
		var indexElement = $(".tr_clr_2 input[value="+index+"]");
		if(document.sForm.researchRegistSeq.value != index) $("#currentPageNo").val("1");
		document.sForm.researchRegistSeq.value = index;
		document.sForm.researchRegistSet.value = indexElement.data("set");
		document.vForm.researchRegistSeq.value = index;
		document.vForm.researchRegistSet.value = indexElement.data("set");
		
		$.ajax({
			type : "POST",
			url: "/ncts/research/researchDetail.do",
			data : $("#sForm").serialize(),
			dataType : "json",
			success: function(data) {
				if(data.success == "success"){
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
					$(".groupDown").removeClass("invisible");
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
				"${_csrf.parameterName}" : "${_csrf.token}",
				"recordCountPerPage" : $("select[name='recordCountPerPage']").length == 0 ? '10' : $("select[name='recordCountPerPage']").val()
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
		var indexElement = $(".tr_clr_2 input[value="+index+"]");
		if(document.vForm.researchRegistSeq.value != index) $("#currentPageNo").val("1");
		if($.isNullStr(index)) return false;
		document.vForm.researchRegistSeq.value = index;
		document.vForm.researchRegistSet.value = indexElement.data("set");
		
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
			
			document.sForm.recordCountPerPage.value = $("select[name='recordCountPerPage']").length == 0 ? '10' : $("select[name='recordCountPerPage']").val();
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
				if(userId == "master" || userId == "bkahn7") {
					$.delAction(url, key);	
				} else {
					if(cudAuth == "Y") $.delAction(url, key);
					else {
						alert("삭제 권한이 없습니다.");
						return false;
					}
				}
			}else{
				if(userId == "master" || userId == "bkahn7") {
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
		var dateStartYn = $("input.index:checked").data("dateStartYn");
		var smsYn = $("input.index:checked").data("smsYn");
		var msg = "";
		var reload = "";
		var userId = "<c:out value='${paginationInfo.userId}'/>";
		
		if((dateStartYn == "Y" && smsYn == "Y") || (userId == "master" || userId == "bkahn7")) {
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
			msg = "삭제는 문자 발송 이전, 평가 시작 전에만 삭제가 가능합니다.";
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
	
	$.setSessionStorage = function(key, item) {
		sessionStorage.setItem(key, item);
	}
	
	$.getSessionStorage = function(key) {
		return sessionStorage.getItem(key);
	}
	
	$.removeSessionStorage = function(key) {
		sessionStorage.removeItem(key);
	}
	
	$.searchAction = function(){
		var no = 1;
		var sessionStorageKey = "researchChkArr";
		var researchChkStorage = $.getSessionStorage(sessionStorageKey) != null ? $.getSessionStorage(sessionStorageKey) : "";
		var pageClickAt = "";
        if(typeof(arguments[0]) != "undefined") {	//페이징
        	no = arguments[0].pageNo;
        
        	var uniqueArr = $.getUniqueResearchChk(researchChkStorage);
        	$.setSessionStorage(sessionStorageKey, uniqueArr.join());
        	pageClickAt = "Y";
        }else{	//일반 검색 시 초기화
        	$.removeSessionStorage(sessionStorageKey);
        }
        
        with(document.sForm){
            currentPageNo.value = no;
            pagingClickAt.value = pageClickAt;
            recordCountPerPage.value = $("select[name='recordCountPerPage']").length == 0 ? '10' : $("select[name='recordCountPerPage']").val();
            action = baseInfo.lUrl;
            target = '';
            submit();
        }
	}
    
    $.fn.msgSendBtnOnClickEvt = function(){
    	$(this).on("click", function(){
    		var $this = $(this);
    		var seq = $this.closest("tr").find("index:checked").val();
    		
    		with(document.sForm){
    			researchRegistSeq.value = $this.closest("tr").find(".index").val();
    			researchRegistNewUrl.value = $this.closest("tr").find(".index").data("url");
    			researchRegistTitle.value = $this.closest("tr").find(".index").data("title");
				procType.value = baseInfo.insertKey;
	            action = "/ncts/sms/sndng/sndngRegistForm.do";
	            submit();
	        }
    	})
    }

    $.fn.realTimeSearchBtnOnClickEvt = function(){
    	$(this).on("click", function(){
 			$.popAction.width = 1200;
			$.popAction.height = 600;
			$.popAction.target = "researchRespondRealTimePopup";
			$.popAction.url = baseInfo.pop01;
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
			$.popAction.target = "researchRespondResult";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.vForm;
			$.popAction.init();
    	})
    }
    
    $.fn.searchDetailButtonOnClickEvt = function(){
    	$(this).on("click", ".searchDetailButton", function(){
    		var $this = $(this);
    		document.vForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		$.popAction.width = 1300;
			$.popAction.height = 650;
			$.popAction.target = "researchRespondResult";
			$.popAction.url = baseInfo.pop03;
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
	    	var $excelDate = $(".excelDate");
	    	var selectNum = 0;
	    	if($(".researchChk:checked").length == 0 && $("#allCheck:checked").length == 0) {
	    		$excelDate.each(function(){
	    			if($(this).val() == "") selectNum++;
	    		})
	    		if(selectNum == "2") {
	    			alert("검색일자를 선택해주세요.");
	        		return false;
	    		}
	    	}
	    	
	    	if(!confirm("엑셀다운로드하시겠습니까?")) return false;
	    	$("#downPopup").closest(".dim-layer").show();
    	})
    }
    
    $.excelDownload = function(e){
    	var type = "respondDown";
    	if($(".researchChk:checked").length > 0) type = "registDown";
    	
    	if(type == "respondDown") {
			var $selector = $(".index:checked");
			var obj = $.hiddenObj($selector);
			
			excelPg = 1;
	        with(document.sForm){
	            target = "";
	            sDate03.value = $("#sDate03").val();
	            sDate04.value = $("#sDate04").val();
	            allCheck.value = $("#allCheck").val();
	            excelPageNm.value = $(".index:checked").data("title") + "_데이터_" + $.toDay();
	            action = baseInfo.excel;
	            submit();
	            
	            $.setCookie("fileDownloadToken","false");
	            $.loadingBarStart(e);
	            $.checkDownloadCheck();
	        }
    	} else {
    		$.beforSubmitRenameForModelAttribute();
    		excelPg = 1;
    		with(document.sForm){
	            target = "";
	            action = baseInfo.excel2;
	            submit();
	            
	            $.setCookie("fileDownloadToken","false");
	            $.loadingBarStart(e);
	            $.checkDownloadCheck();
	        }
    	}
    }
    
    $.fn.groupDownOnClickEvt = function() {
    	$(this).on("click", function(e){
    		var sessionStorageKey = "researchChkArr";
    		var researchChkStorage = $.getSessionStorage(sessionStorageKey) != null ? $.getSessionStorage(sessionStorageKey) : "";
    		
    		var uniqueArr = $.getUniqueResearchChk(researchChkStorage);
    		
    		if(uniqueArr.length == 0){
    			alert("그룹다운로드 항목을 선택해주세요.");
    			return false;
    		}else if(uniqueArr.length > 10){
    			alert("10개까지 선택 가능합니다.");
    			return false;
    		}
    		
   			if(!confirm("그룹다운로드하시겠습니까?")) return false;
   	    	$.groupDownload();
	    	
    	})
    }
    
    $.groupDownload = function(e){
    	$.beforSubmitRenameForModelAttribute();
        with(document.sForm){
            target = "";
            excelPageNm.value = "<c:out value='${pageInfo.MENU_NM}'/>">"그룹다운로드_" + $.toDay();
            action = baseInfo.excel3;
            submit();
            
            $.setCookie("fileDownloadToken","false");
            $.loadingBarStart(e);
            $.checkDownloadCheck();
        }
    }
    
	$.fn.allResearchChk = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			if($this.is(':checked')) $(".researchChk").prop("checked", true);
			else $(".researchChk").prop("checked", false);
		})
	}    
	
	$.beforSubmitRenameForModelAttribute = function() {
		var sessionStorageKey = "researchChkArr";
		var researchChkStorage = $.getSessionStorage(sessionStorageKey) != null ? $.getSessionStorage(sessionStorageKey) : "";
    	var uniqueArr = $.getUniqueResearchChk(researchChkStorage);
		
		$("input[name='researchRegistSeqs']").val(uniqueArr);
		
	}
	
	$.getUniqueResearchChk = function(researchChkStorage){
		
		var seqArr = researchChkStorage.split(",");
		
		//현재 페이지에서 체크박스 변경이 일어났을 경우 체크
		$(".researchChk").each(function(index){
    		var researchRegistSet = $(this).val();
    		if($($(this)).is(":checked")) {
    			seqArr.push(researchRegistSet);
            } else {
                var index = seqArr.indexOf(researchRegistSet);  // 체크되지 않은 값
				if (index !== -1) {
					seqArr.splice(index, 1);
				}
            }
		});
		
		filtered  = seqArr.filter(function(item) {
			 return item !== null && item !== undefined && item !== '';
			});
    	
    	var set = new Set(filtered);
    	var uniqueArr = Array.from(set);
    	
    	return uniqueArr;
	}
	
	$.onClickTableTr = function(){
		var $listtable = $(".listtable > tbody > tr");
		
		$listtable.on("click", function(){
			var $this = $(this);
			var $body = $this.parent();
			var $chkbox = $this.find("td.invisible:first > input[type=checkbox]");
			var $hidden = $this.find("td.invisible:first > input[type=hidden]");
			var $tr = $this.closest('tr');
			var obj = {};  
			
			$body.find('input[type=checkbox]').not(".researchChk").each(function(){ $(this).prop("checked", false); })
			$body.find('tr').each(function(){ $(this).removeClass("tr_clr_2"); })
			
			if($chkbox.is(":checked")){
				$chkbox.prop("checked", false);
				$tr.removeClass("tr_clr_2");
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
		
		$listtable.on("dblclick", function(){
			if(typeof $.dblClickEvt != "undefined" ) $.dblClickEvt();
		})
	}
	
	$.CheckedResearchChk = function(){
		var sessionStorageKey = "researchChkArr";
		var researchChkStorage = $.getSessionStorage(sessionStorageKey) != null ? $.getSessionStorage(sessionStorageKey) : "";
		var seqArr = researchChkStorage.split(",");
		$(".researchChk").each(function(index){
			var researchRegistSet = $(this).val();
			if(seqArr.includes(researchRegistSet)){
				$(this).prop("checked", true);
			}
		})
	}

	$.initView = function(){
		var pagingClickAt = "<c:out value='${param.pagingClickAt }'/>";
		if(pagingClickAt == ""){	//페이징 클릭 아닐 경우
			var sessionStorageKey = "researchChkArr";
			$.removeSessionStorage(sessionStorageKey);
		}
		
		$.onClickTableTr();
		$.addSearchResetBtnControl();
		$.baseInfoOnSettings();
		$.CheckedResearchChk();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
		//$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("body").targetPagingBtnOnClickEvt();
		$("body").closeBtnOnClickEvt();
		$(".msgSendBtn").msgSendBtnOnClickEvt();
		$("#realTimeSearchBtn").realTimeSearchBtnOnClickEvt();
		$("body").pdfSendBtnOnClickEvt();
		$("body").searchDetailBtnOnClickEvt();
		$("body").searchDetailButtonOnClickEvt();
		$("#batchTestBtn").researchBatchTest();
		$("#allCheck").allCheckOnChangeEvt();
		$(".excelDown").excelDownOnClickEvt();
		$(".groupDown").groupDownOnClickEvt();
		$("#downInsertBtn").downInsertBtnOnClick(baseInfo.insertKey);
		$(".allResearchChk").allResearchChk();
		
		$("body").on("keydown", function(e){
	        $.loadingBarKeyDown(e, excelPg);
        })
        
        $("#buttonMap .wp25").removeClass("wp25");
		if("<c:out value='${RESEARCH_REGIST_GUBUN}'/>" == "1" || "<c:out value='${RESEARCH_REGIST_GUBUN}'/>" == "3") {
			$(".other").hide();
			$(".recvry").show();
		}
		else {
			$(".other").show();
			$(".recvry").hide();
		}
		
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
		<%-- <c:if test="${paginationInfo.userId eq 'master' }">
			<button type="button" id="batchTestBtn" class="btn fR">TEST</button>
		</c:if> --%>
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="researchRegistSeq" id="researchRegistSeq" value="">
				<input type="hidden" name="researchRegistSet" id="researchRegistSet" value="">
				<input type="hidden" name="researchRegistNewUrl" id="researchRegistNewUrl" value="">
				<input type="hidden" name="researchRegistTitle" id="researchRegistTitle" value="">
				<input type="hidden" name="cudAuth" id="cudAuth" value="">
				<input type="hidden" name="sDate03" value="">
				<input type="hidden" name="sDate04" value="">
				<input type="hidden" name="allCheck" value="">
				<input type="hidden" name="excelPageNm" value="">
				<input type="hidden" name="researchRegistGubun" id="researchRegistGubun" value="<c:out value='${empty RESEARCH_REGIST_GUBUN ? param.researchRegistGubun : RESEARCH_REGIST_GUBUN}'/>">
                <input type="hidden" name="orderSeq" value="<c:out value='${param.orderSeq }'/>">
                <input type="hidden" name="orderVal" value="<c:out value='${param.orderVal }'/>">
                <input type="hidden" name="recordCountPerPage" id="recordCountPerPage" value="<c:out value='${empty param.recordCountPerPage ? '10':param.recordCountPerPage }'/>">
                <input type="hidden" name="researchRegistSeqs" value="">	
                <input type="hidden" name="pagingClickAt" value="">	
                			
				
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
										<select name="centerCd" class="form-control" id="roleCheck" data-role-check="true">
											<option value="">전체</option>
											<c:forEach var="center" items="${centerList }" varStatus="idx">
												<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="${center.GROUP_ID }" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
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
									<option value="<c:out value='${list.SURVEY_SEQ }'/>" <c:out value="${param.searchCondition1 eq list.SURVEY_SEQ ? selected : ''}"/>><c:out value="${list.SURVEY_NM }"/></option>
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
					<div class="w80 mt5 mb5 fR">
						<select name="recordCountPerPage" class="form-control recvry">
							<option value="10"   <c:out value="${param.recordCountPerPage eq '10'  ?'selected=selected':''}>"/>>10</option>
							<option value="20"   <c:out value="${param.recordCountPerPage eq '20'  ?'selected=selected':''}"/>>20</option>
							<option value="50"   <c:out value="${param.recordCountPerPage eq '50' ?'selected=selected':'' }"/>>50</option>
							<option value="100"  <c:out value="${param.recordCountPerPage eq '100'?'selected=selected':'' }"/>>100</option>
							<option value="150"  <c:out value="${param.recordCountPerPage eq '150'?'selected=selected':'' }"/>>150</option>
							<option value="200"  <c:out value="${param.recordCountPerPage eq '200'?'selected=selected':'' }"/>>200</option>
						</select> <i></i> 
					</div>					
					<table class="table table-bordered tb_type01 listtable">
						<colgroup class="other">
							<col width="10%">
							<col width="30%">
							<col width="25%">
							<col width="15%">
							<col width="10%">
							<col width="10%">
						</colgroup>
						<colgroup class="recvry">
							<col width="10%">
							<col width="6%">
							<col width="25%">
							<col width="25%">
							<col width="14%">
							<col width="10%">
							<col width="10%">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th>no</th>
								<th class="recvry"><input type="checkbox" class="allResearchChk" value="Y"/></th>
								<th>글 제목</th>
								<th>평가지 종류</th>
								<th>기간</th>
								<th>문자발송</th>
								<th>참여인원</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr><td colspan="6">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="status">
								<tr class="tr_clr_2">
									<td class="invisible">
										<input type="checkbox" class="index" value="<c:out value='${list.RESEARCH_REGIST_SEQ }'/>" data-date-start-yn="<c:out value='${list.DATE_UD_START_YN  }'/>" data-sms-yn="<c:out value='${list.SMS_UD_YN }'/>" data-set="<c:out value='${list.RESEARCH_REGIST_SET }'/>" data-title="<c:out value='${list.RESEARCH_REGIST_TITLE }'/>" data-url="<c:out value='${list.RESEARCH_REGIST_NEW_URL }'/>">
										<input type="hidden" name="researchRegistNmpr" value="<c:out value='${list.RESEARCH_REGIST_NMPR }'/>">
									</td>
									<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage+ status.index)}"/></td>
									<td class="recvry">
										<input type="checkbox" class="researchChk" name="researchList.researchRegistSeq" value="<c:out value='${list.RESEARCH_REGIST_SEQ }'/>" />
										<input type="hidden" name="researchList.researchRegistSet" value="<c:out value='${list.RESEARCH_REGIST_SET }'/>" />
										<input type="hidden" name="researchList.researchRegistTitle" value="<c:out value='${list.RESEARCH_REGIST_TITLE }'/>" />
									</td>
									<td><c:out value="${list.RESEARCH_REGIST_TITLE}"/></td>
									<td><c:out value="${list.RESEARCH_REGIST_SET_NM}"/></td>
									<td><c:out value="${list.RESEARCH_REGIST_START_YMD }"/> ~ <c:out value="${list.RESEARCH_REGIST_END_YMD }"/></td>
									<td>
										<c:if test="${list.DATE_UD_END_YN eq 'Y' and list.MAIL_AT eq 'Y' }">
											<button type="button" class="btn btn-primary ml2 mb5 msgSendBtn">
												문자발송
											</button>
										</c:if>
									</td>
									<td>
										<c:out value="${list.RESEARCH_REGIST_NMPR }"/>명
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
							<button type="button" class="btn btn-default ml2 mb5 invisible groupDown fL" id="groupDown"><i class="fa fa-print" title="그룹다운로드"></i> 그룹다운로드</button>
							<button type="button" class="btn btn-default ml2 invisible excelDown fR" type="button"><i class="fa fa-print" title="엑셀다운로드"></i> 엑셀다운로드</button>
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
						
						<div id="targetList">
						</div>
					</form>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

	
</div>
<!-- END MAIN CONTENT -->
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/downloadReasonPopup.jsp" flush="false" />

<script id="detail-template" type="text/x-handlebars-template">
<tr>
	<th>글 제목</th>
	<td colspan="4" class="tb_word">{{RESEARCH_REGIST_TITLE}}</td>
</tr>
{{#notempty RESEARCH_REGIST_CHARGER_TEL1}}
	<tr>
		<th>담당자 번호</th>
		<td colspan="4">{{RESEARCH_REGIST_CHARGER_TEL1}}-{{RESEARCH_REGIST_CHARGER_TEL2}}-{{RESEARCH_REGIST_CHARGER_TEL3}}</td>
	</tr>
{{/notempty}}
<tr>
	<th>평가지 종류</th>
	<td colspan="4">{{RESEARCH_REGIST_SET_NM}}</td>
</tr>
<tr>
	<th scope="row">평가기간</th>
	<td>{{RESEARCH_REGIST_START_YMD}} {{RESEARCH_REGIST_START_H}}:{{RESEARCH_REGIST_START_I}} ~ {{RESEARCH_REGIST_END_YMD}} {{RESEARCH_REGIST_END_H}}:{{RESEARCH_REGIST_END_I}}</td>
	<th scope="row">평가지 url</th>
	<td style="font-family:times new Roman">
		{{#ifeq LOCATION_HOST 'd-mhis.nct.go.kr'}}http://survey.nct.go.kr{{/ifeq}}{{#ifeq LOCATION_HOST 'test.nct.go.kr'}}http://survey.nct.go.kr{{/ifeq}}{{RESEARCH_REGIST_NEW_URL}}
	</td>
</tr>
<tr>
	<th scope="row">평가지 그룹</th>
	<td>{{RESEARCH_REGIST_GRP_GUBUN_NM}}</td>
	<th scope="row">평가상태</th>
	<td>
		{{#ifeq RESEARCH_REGIST_ACTVT "N"}}평가 비활성화{{/ifeq}}
		{{#ifeq RESEARCH_REGIST_ACTVT "Y"}}{{RESEARCH_STATUS}}{{/ifeq}}
	</td>
</tr>
<tr>
	<th scope="row">활성화 여부</th>
	<td>{{RESEARCH_REGIST_ACTVT}}</td>
	<th scope="row">참여인원</th>
	<td>
		{{RESEARCH_REGIST_NMPR}}명
	</td>
</tr>
<tr>
	<th>발송등록 글</th>
	<td colspan="4">{{REGIST_TITLE}}</td>
</tr>
<tr>
	<th scope="row">센터명</th>
	<td>{{CENTER_NM}}</td>
	<th scope="row">등록일시</th>
	<td>{{FRST_REGIST_PNTTM}}</td>
</tr>
<tr>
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
    			<label class="label">일시</label>
			</li>
			<li class="w110">
				<input type="text" id="searchKeyword5" name="searchKeyword5" class="form-control inputcal" value="{{searchKeyword5}}">
			</li>
	{{else}}
		{{#ifeq RESEARCH_REGIST_SET '18'}}
			<li class="smart-form ml5">
    			<label class="label">일시</label>
			</li>
			<li class="w110">
				<input type="text" id="searchKeyword5" name="searchKeyword5" class="form-control inputcal" value="{{searchKeyword5}}">
			</li>
	{{else}}
		{{#ifeq RESEARCH_REGIST_SET '20'}}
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

			<li class="smart-form ml5">
    			<label class="label">일시</label>
			</li>
			<li class="w110">
				<input type="text" id="searchKeyword5" name="searchKeyword5" class="form-control inputcal" value="{{searchKeyword5}}">
			</li>
	{{else}}
		{{#ifeq RESEARCH_REGIST_SET '21'}}
			<li class="smart-form ml5">
    			<label class="label">일시</label>
			</li>
			<li class="w110">
				<input type="text" id="searchKeyword5" name="searchKeyword5" class="form-control inputcal" value="{{searchKeyword5}}">
			</li>
	{{else}}
		{{#ifeq RESEARCH_REGIST_SET '29'}}
			<li class="smart-form ml5">
    			<label class="label">일시</label>
			</li>
			<li class="w110">
				<input type="text" id="searchKeyword5" name="searchKeyword5" class="form-control inputcal" value="{{searchKeyword5}}">
			</li>
	{{else}}
		{{#ifeq RESEARCH_REGIST_SET '30'}}
			<li class="smart-form ml5">
    			<label class="label">일시</label>
			</li>
			<li class="w110">
				<input type="text" id="searchKeyword5" name="searchKeyword5" class="form-control inputcal" value="{{searchKeyword5}}">
			</li>
		{{else}}
			{{#ifeq RESEARCH_REGIST_SET '15'}}
				<li class="smart-form ml5">
    				<label class="label">아동∙청소년 이름</label>
				</li>
				<li class="w100">
					<input type="text" id="searchKeyword2" name="searchKeyword2" class="form-control" value="{{searchKeyword2}}">
				</li>
				<li class="smart-form ml5">
    				<label class="label">설문지 수령 연락처</label>
				</li>
				<li class="w110">
					<input type="text" id="searchKeyword4" name="searchKeyword4" class="form-control" value="{{searchKeyword4}}">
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
						<option value="P" <c:out value="${searchCondition2 eq 'P' ? selected : ''}"/>>P(발송준비중)</option>
						<option value="R" <c:out value="${searchCondition2 eq 'R' ? selected : ''}"/>>R(발송준비)</option>
						<option value="I" <c:out value="${searchCondition2 eq 'I' ? selected :'' }"/>>I(발송중)</option>
						<option value="S" <c:out value="${searchCondition2 eq 'S' ? selected :''}"/>>S(발송성공)</option>
						<option value="F" <c:out value="${searchCondition2 eq 'F' ? selected : ''}"/>>F(발송실패)</option>
						<option value="U" <c:out value="${searchCondition2 eq 'U' ? selected : ''}"/>>U(수신거부)</option>
						<option value="C" <c:out value="${searchCondition2 eq 'C' ? selected : ''}"/>>C(발송취소)</option>
						<option value="PF" <c:out value="${searchCondition2 eq 'PF' ? selected : ''}"/>>PE(일부실패)</option>
					</select>
				</li>
				{{/ifeq}}
			{{/ifeq}}
			{{/ifeq}}
			{{/ifeq}}
			{{/ifeq}}
			{{/ifeq}}
		{{/ifeq}}
{{/ifeq}}
</script>
