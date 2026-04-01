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
			pUrl : "/ncts/sms/sndng/sndngRegistProcess.do",
			pop01: "/ncts/dist/common/distListPopup01.do"
	}
		
	$.onClickWordsTableTr = function($this){
		if($this != undefined) {
			var $listtable = $(".listtable > tbody > tr");
			
			var $body = $this.parent();
			var $chkbox = $this.find("td.invisible:first > input[type=checkbox]");
			var $hidden = $this.find("td.invisible:first > input[type=hidden]");
			var $tr = $this.closest('tr');
			var obj = {};  
			
			$body.find('input[type=checkbox]').each(function(){ $(this).prop("checked", false); })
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
				
			}
			
			$listtable.on("dblclick", function(){
				if(typeof $.dblClickEvt != "undefined" ) $.dblClickEvt();
			})
			$.selectWordsDetail("change");
		}
	}
	
	$.fn.saveBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.saveProc();	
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
        }, 400);
    }
	
	$.saveProc = function(){
		var type = $("#registMsgType").val();
		var byteNum = $("input[name='byteNum']").val();
		var checkbox = $("#registSendType:checked");
		var iForm = document.iForm;
		
		if(iForm.centerCd.value.length == 0) {
			alert("센터명을(를) 입력해주세요.");
			return false;
		}
		
		if(iForm.registTitle.value.length == 0) {
			alert("글 제목을(를) 입력해주세요.");
			return false;
		}
		
		if(iForm.registTitle.value.length > 70) {
			alert("70자리 이하로 입력하세요.");
			return false;
		}
		
		if(iForm.registCallFrom.value.length == 0) {
			alert("발신번호을(를) 입력해주세요.");
			return false;
		}
		
		if(iForm.registCallFrom.value.length < 9) {
			alert("9자리 이상으로 입력하세요.");
			return false;
		}
		
		if(iForm.registCallFrom.value.length > 13) {
			alert("13자리 이하로 입력하세요.");
			return false;
		}
		
		if(checkbox.length == 0) {
			if($("#registReqDateYmd").val().length == 0) {
				alert("발송예약(일)을(를) 입력해주세요");
				return false;
			}
			if($("#registReqDateH").val().length == 0) {
				alert("발송예약(시간)을(를) 입력해주세요");
				return false;
			}
			if($("#registReqDateI").val().length == 0) {
				alert("발송예약(분)을(를) 입력해주세요");
				return false;
			}
		}
		
		if($("textarea").val().trim().length == 0) {
			$("textarea").focus();
			alert("문자메시지 내용을(를) 입력해주세요.");
			return false;
		}
		
		if($("#researchRegistNewUrl").length > 0) {
			var url = $("#researchRegistNewUrl").val();
			if($("textarea").val().match(url) == null) {
				alert("문자메시지 내용에 평가지 url은 필수로 들어가야 합니다.");
				return false;
			}
		}
		
		if(type == "6") {
			if(byteNum < 91) {
				$("textarea").focus();
				alert("LMS는 91byte 이상 작성하셔야 합니다.");
				return false;
			}
			if($("#mmsSubject").val().trim().length == 0) {
				$("#mmsSubject").focus();
				alert("문자메시지 제목을(를) 입력해주세요.");
				return false;
			}
		}
		
		if($("#targetModify").val() == "Y" && $("input[type='file']").val() == "") {
			var inputInsertYn = $("#inputInsertYn").val();
			if(inputInsertYn == "Y" && $("#layer3").find("input").length == 0) {
				$("#targetModify").val("N");
			} 
			else if(inputInsertYn != "Y" || (inputInsertYn == "Y" && $("#targetTmpYn").val() == "")) {
				alert("대상자 등록을 해주세요.");
				return false;
			}
		}
		
		if($("#risk2Yn:checked").length == 1) {
			if($("#distNm").val() == "") {
				alert("재난명을 선택해주세요.");
				return false;
			}
			if($("input[name='registerRel']:checked").length == 0) {
				alert("경험자 구분을 선택해주세요.");
				return false;
			}
		}
		
		if(!confirm("저장하시겠습니까?")) return;

		document.iForm.registMsgType.value = type;
		
		
		excelPg = 1;
		
		$.setCookie("fileDownloadToken","false");
        $.loadingBarStart();
        $.checkDownloadCheck();
		
		$("#iForm").ajaxForm({
			type: 'POST',
			url: baseInfo.pUrl,
			dataType: "json",
			success: function(result) {
				if(result.success == "success") {
					var rs = result.rs;
					var msg = "";
					msg = rs.TARGET_CNT + "명이 정상 등록 되었습니다.<br>발송은 " + rs.REGIST_REQ_DATE_DETAIL2 + " 입니다.";
					$("#layer1 .tit").html(msg);
					$("#layer1 .sub").hide();
					$("#layer1 button").addClass("goList");
					$("#layer1").show();
				} else {
					alert(result.msg);
					
				}
			}
	    });
	    $("#iForm").submit();
	}
	
	$.byteCheck = function($this){
		var val = $this.val();
		$("textarea").val(val);
		val = val.replace(/\r\n/g,'\n');
		var val_length = val.length;
		var li_byte = 0;
		var one_char = "";
		
		for(var i=0; i<val_length; i++) {
			one_char = val.charAt(i);
			if(escape(one_char).length > 4) {
				li_byte = li_byte+2; 
			} else {
				li_byte++;
			}
		}
		
		$(".byteNum").html(li_byte);
		$("input[name='byteNum']").val(li_byte);
		$.getByteCheck($this);
	}
	
	$.getByteCheck = function($this){
		var str = $this.val().substring(0);
		val = $this.val().replace(/\r\n/g,'\n');
		var length = 0;
		var lengths = 0;
		var overlength = false;
		var msgType = $("#registMsgType").val();
		var msg = "";
		
		for(var i=0; i<str.length; i++) {
			var one_char = escape(str.charAt(i));
			if(one_char.length == 1) length++;
			else if(one_char.indexOf("%u") != -1) length += 2;
			else if(one_char.indexOf("%") != -1) length += one_char.length / 3;
			
	        if (length <= 2000) {
	            lengths = i;
	            if (one_char.indexOf("%u") != -1) lengths = lengths + 1;
	        } else {
	            overlength = true;
	            if (one_char.length == 1) length--;
	            else if (one_char.indexOf("%u") != -1) length -= 2;
	            else if (one_char.indexOf("%") != -1) length -= one_char.length / 3;
	        }
		}
		if(overlength) {
			alert("LMS는 2000byte까지 작성 가능합니다.");
			$this.val($this.val().substring(0, lengths)); 
			
			length = $.byteLength($this);
		}
		
		if(length < 91) {
			type = "SMS";
			typeNum = "4";
		}
		else if(length > 90 && length < 2001) {
			type = "LMS";
			typeNum = "6";
		}
		
		$(".byteNum").html(length);
		$("input[name='byteNum']").val(length);
		$("#registMsgType").val(typeNum);
		$.msgTypeOnSettings($(".tab-content ." + typeNum).find("a"));
	}
	
	$.byteLength = function($this) {
	    var str = $this.val().substring(0).trim();
	    var len = 0;
	    for (i = 0; i < str.length; i++) {
	        var one_char = escape(str.charAt(i));
	        if (one_char.length == 1) len++;
	        else if (one_char.indexOf("%u") != -1) len += 2;
	        else if (one_char.indexOf("%") != -1) len += one_char.length / 3;
	    }
	    return len;
	}
	
	$.tmpUploadProc = function(type){
		excelPg = 1;
		
		$.setCookie("fileDownloadToken","false");
        $.loadingBarStart();
        $.checkDownloadCheck();
		
		$("#iForm").ajaxForm({
			type: 'POST',
			url: "/ncts/sms/sndng/sndngRegistTargetTmpUpload.do",
			dataType: "json",
			success: function(result) {
				$("#currentPageNo").val("1");
				if(result.success == "success") {
					$("#targetTmpYn").val("Y");
					
					if(type == "reset") {
						$("#layer3").hide();
						$(".targetBtn").hide();
						$("#atchFileId").val("");
						$("#div_file_pack1").hide();
					}
					$.dataDetail("/ncts/sms/sndng/sndngTargetTmpList.do");
				} else {
					alert(result.msg);
					$(".targetDiv").html("");
					$("#inputInsertYn").val("");
					$("#targetTmpYn").val("");
				}
			}
	    });
	    $("#iForm").submit();
	}
	
	$.fn.fileOnChangeEvt = function(){
		$(this).on("change", "input[type='file']", function(){
			var $this = $(this);
			var inputVal = $this.val();
			
			if(inputVal.slice(inputVal.lastIndexOf(".") + 1).toLowerCase() != 'csv') {
				alert("파일은 CSV 형식만 등록 가능합니다.");
				$this.val("");
				return false;
			}
			$("#inputInsertYn").val("");
			$("#targetTenAddBtn").remove();
			$.tmpUploadProc();
		})
	}
	
	$.dataDetail = function(url){
		var pageNo = $("#currentPageNo").val();
		if(pageNo == undefined) pageNo = "1";
		
		if(url == undefined) {
			var pageId = $(".pagenavi").find("ul").prop("id");
			if(pageId == "trgterPage") url = "/ncts/sms/trgterExtrc/trgterResultList.do";
			else if(pageId == "tmpPage") url = "/ncts/sms/sndng/sndngTargetTmpList.do";
			else url = "/ncts/sms/sndng/sndngTargetList.do";
		}

		$.ajax({
			type : "GET",
			url: url,
			data: {
				"targetTmpSeq" : $("#targetTmpSeq").val(),
				"registSeq" : $("#registSeq").val(),
				"trgterGrpSeq" : $("#trgterGrpSeq").val(),
				"trgterGrpGubun" : $("#trgterGrpGubun").val(),
				"currentPageNo" : pageNo,
				"processingYn" : $("#processingYn").val(),
				"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType : "html",
			contentType: "text/html;charset=UTF-8",
			success: function(result) {
				var substring = result.substring(result.indexOf('<form'), result.indexOf('</body>'));
				$(".targetDiv").html(substring);
			},
		})
	}
	
	$.extend({
		linkPage2 : function(no){
			$("#currentPageNo").val(no);
		}
	})
	
	$.fn.targetPagingBtnOnClickEvt = function(){
		$(this).on("click", ".targetDiv .pagination a", function(){
			var $this = $(this);
			$.dataDetail();
		})
	}
	
	$.fn.tabOnClickEvt = function(){
		$(this).on("click", function(){
			$.msgTypeOnSettings($(this));
		})
	}
	
	$.msgTypeOnSettings = function($this){
		var type = $this.data("type");
		var name = "";
		
		$("input[name='registMsgType']").val(type);
		$("#wordsType").val(type);
		$(".tab-content li").removeClass("active");
		$this.closest("li").addClass("active");
		
		if(type == "4") {
			$(".lms").hide();			
			name = "registSmsText";	
			document.iForm.contSeq.value = 0;
		} else {
			$(".lms").show();			
			name = "mmsBody";
			document.iForm.contSeq.value = "<c:out value='${result.CONT_SEQ}'/>";
		}
		
		$("textarea").prop("name", name);
		$("textarea").prop("id", name);
	}
	
	$.searchAction = function(){
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.fUrl;
            target = '';
            submit();
        }
	}
	
	$.listAction = function(){
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
            target = '';
            submit();
        }
	}
	
	$.fn.targetBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var id = $this.prop("id");
			if(id == "modifyBtn") {
				$("#div_file_pack1 img").show();
				$(".fileupload").show();
				$this.html("<i class='fa fa-edit' title='대상자 수정 취소'></i> 대상자 수정 취소");
				$this.prop("id", "cancelBtn");
				$("#targetModify").val("Y");
			} else {
				$("#div_file_pack1 img").hide();
				$(".fileupload").hide();
				$("input[type='file']").val("");
				$this.html("<i class='fa fa-edit' title='대상자 수정'></i> 대상자 수정");
				$this.prop("id", "modifyBtn");
				$("#targetModify").val("N");
			}
		})
	}
	
	$.fn.layer1BtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			if($this.hasClass("goList")) location.replace(baseInfo.lUrl);	
			else $("#layer1").hide();
		})		
	}
	
	$.fn.layer2BtnOnClickEvt = function(){
		$(this).on("click", function(){
			$("#layer2").hide();
		})		
	}
	
	$.fn.layer3BtnOnClickEvt = function(){
		$(this).on("click", function(){
			$("#layer3").hide();
		})		
	}
	
	$.selectWordsDetail = function(evtType, wordsSendYn){
		var wordsSeq = "";
		if($("input.index:checked").val() == undefined) wordsSeq = "<c:out value='${param.wordsSeq}'/>";
		else wordsSeq = $("input.index:checked").val();
		
		document.sForm.wordsSeq.value = wordsSeq;
		$.ajax({
			type: 'POST',
			url: "/ncts/sms/sndng/sndngRegistFormWordsDetail.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				if(data.success == "success"){
					$("#wordsTable").handlerbarsCompile($("#words-list-template"), data.rslist);
					if(data.rs != null) {
						if(evtType != "load" || (evtType == "load" && wordsSendYn == "Y")) {
							$("#phoneDiv").handlerbarsCompile($("#words-template"), data.rs);
							$("textarea").val(data.rs.WORDS_BODY);
							$.byteCheck($("textarea"));
						}
					}
				}
			}
		})
	}
	
	$.datepickerOnSettings = function(){
		var now = moment(new Date());
		var minDate = now.add('days', 1).format("YYYY.MM.DD");
		$("#registReqDateYmd").datepicker("option", "minDate", minDate);
	}
	
	$.checkboxOnSettings = function(){
		var checkbox = $("#registSendType");
		var checkboxLen = $("#registSendType:checked").length;
		
		if(checkboxLen == 1) checkbox.closest("div").find("input[type='text']").prop("disabled", true);
		else checkbox.closest("div").find("input[type='text']").prop("disabled", false);
	}
	
	$.fn.formCheck = function(){
		$(this).on("change keyup keypress", "input", function(){
			var $this = $(this);
			var name = $this.prop("name");
			var inputVal = $this.val();
			
			if(name.match("targetNm") != null) $this.val(inputVal.replace(/[^\ㄱ-ㅎ|ㅏ-ㅣ|가-힣|a-zA-Z|\s]/g,""));
			if(name.match("targetHp") != null) $.phoneNumCheck($this);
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
    	_this.find("input[type='text']").each(function(i){
    		var $this = $(this);
    		var name = $this.prop("name");
    		
    		if(name.match("targetHp") == null || name.match("targetNm") == null) {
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
	
	$.fn.targetTenAddBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var $div = $("#targetData");
			
			$div.html("");
			
			if($("#targetTmpYn").val() == "Y" || $("#allCnt").val() <= 10) {
				var url = "";
				if($("#targetTmpYn").val() == "Y") url = "/ncts/sms/sndng/selectSndngTargetTmpInputList.do";
				else url = "/ncts/sms/sndng/selectSndngTargetList.do";
				
				$.ajax({
					type: 'POST',
					url: url,
					data: $("#iForm").serialize(),
					dataType: "json",
					success: function(data) {
						if(data.success == "success"){
							$div.handlerbarsCompile($("#target-add-list-template"), data.rslist);
						}
					}
				})
			} 
			else $div.handlerbarsCompile($("#target-add-template"));
			$("#layer3").show();
		})
	}
	
	$.fn.targetInputAddBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var $div = $("#targetData");		
			
			if($div.find(".targetBox").length >= 10) {
				alert("추가는 10개까지 가능합니다.");
				return false;
			}
			$div.handlerbarsAppendCompile($("#target-add-template"));
		})
	}
	
	$.fn.targetAddBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var isChk = $.validationCheck($("#targetData"));
			if(isChk) {
				if(!confirm("저장하시겠습니까?")) return;
				$.beforSubmitRenameForModelAttribute();
				if($("#targetModify").length > 0) $("#targetModify").val("Y");
				else $("#inputInsertYn").after('<input type="hidden" id="targetModify" name="targetModify" value="Y">');
				$("#inputInsertYn").val("Y");
				$.tmpUploadProc("reset");
			}
		})
	}
	
	$.beforSubmitRenameForModelAttribute = function() {
    	var div = $("#targetData");
		div.find("input[name='targetList.targetNm']").each(function(index){$(this).attr("name","targetList["+index+"].targetNm");});
		div.find("input[name='targetList.targetHp']").each(function(index){$(this).attr("name","targetList["+index+"].targetHp");});
	}
	
	$.risk2YnOnSettings = function(){
		var risk2Yn = $("#risk2Yn:checked");
		var $risk2Tr = $(".risk2Tr");
		
		if(risk2Yn.length > 0) $risk2Tr.eq(0).show();
		else {
			$risk2Tr.hide();
			$risk2Tr.find("input[type='text'], input[type='hidden']").val("");
			$risk2Tr.find("input[type='radio']").prop("checked", false);
		}
	}
	
	$.fn.risk2YnOnChangeEvt = function(){
		$(this).on("change", function(){
			$.risk2YnOnSettings();
		})
	}
	
	$.fn.distSearchBtnOnClickEvt = function(){
		$(this).on("click", function(){
			if($("#centerCd").val() == "") {
				alert("센터명을 선택해주세요.");
				return false;
			}
			
			document.rForm.centerCd.value = $("#centerCd").val();
			
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop01;
			$.popAction.form = document.rForm;
			$.popAction.init();
		})
	}
	
	$.popDistSeqChange = function(obj){
		var centerCd;
		var distSeq;
		var distNm;
		var distType;
		var distTypeFrm;
		var $registerRel = $("#risk2RegisterRel");
		
		if(typeof obj == "undefined") {
			centerCd = $("#risk2CenterCd").val();
			distSeq = $("#risk2DistSeq").val();
			distNm = $("#risk2DistNm").val();
			distType = $("#risk2DistType").val();
			distTypeFrm = $("#risk2DistTypeFrm").val();
		} else {
			centerCd = obj.centerCd;
			distSeq = obj.distSeq;
			distNm = obj.distNm;
			distType = obj.distType;
			distTypeFrm = obj.distTypeFrm;
		}
		
		$("#distSeq").val(distSeq);
		$("#distNm").val(distNm);
		
		var distVal;
		if(distType == "4" && distTypeFrm == "3") distVal = 0;
		else distVal = 1;
		
		$(".registerRelTr div").hide();
		$(".registerRelTr div").eq(distVal).show();
		
		if($("#centerCd").val() != centerCd) $("#centerCd option[value="+ centerCd +"]").prop("selected", true);
		
		if(typeof obj == "undefined" && $registerRel.val() != "") $(".registerRelTr div:eq("+ distVal +") [value="+ $registerRel.val() +"]").prop("checked", true);
		else $(".registerRelTr div input[type='radio']").prop("checked", false);
		
		$(".registerRelTr").show();
	}
	
	$.initView = function(){
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$.onClickTableTr();
		
		$("#saveBtn").saveBtnOnClickEvt();
		if($("#registSeq").val() != "") {
			$("#div_file_pack1 img").hide();
			$.dataDetail("/ncts/sms/sndng/sndngTargetList.do");
		}
		if("${param.trgterGrpSeq}" != "") {
			$("#trgterGrpSeq").val("<c:out value='${param.trgterGrpSeq}'/>");
			$("#trgterGrpGubun").val("<c:out value='${param.trgterGrpGubun}'/>");
			$.dataDetail("/ncts/sms/trgterExtrc/trgterResultList.do");
		}
		$(".onlyNum").onlyNumber(6);
		$(".onlyPhoneNum").on("change keyup keypress", function(){$.phoneNumCheck($(this))});
		$(".onlyHiNum").onlyNumber(2);
		$("body").fileOnChangeEvt();
		$.byteCheck($("textarea"));
		$("body").on("change keyup keypress", "textarea", function(){$.byteCheck($(this), "Y");})
		$(".targetBtn").targetBtnOnClickEvt();
		$("#listBtn").goBackList($.listAction);
		$.msgTypeOnSettings($(".tab-content li.active a"));
		$("#layer1 button").layer1BtnOnClickEvt();
		$("#layer2 button").layer2BtnOnClickEvt();
		$("#layer3 #closeBtn").layer3BtnOnClickEvt();
		if("<c:out value='${result.REGIST_REQ_DATE_YMD}'/>" == "" || "<c:out value='${result.UPDATE_TIME_YN}'/>" == "Y") $.datepickerOnSettings();
		if(document.querySelector(".listtable")){$(document.querySelector(".listtable")).find("tbody tr:first").off();}	
		if("<c:out value='${result.UPDATE_TIME_YN}'/>" != "N") $("body").on("click", "#wordsTable tr", function(){$.onClickWordsTableTr($(this));})
		if("<c:out value='${result.UPDATE_TIME_YN}'/>" == "Y") $.checkboxOnSettings();
		$.selectWordsDetail("load", "<c:out value='${param.wordsSendYn}'/>");
		$("#registSendType").on("click", function(){$.checkboxOnSettings();})
		$("body").targetPagingBtnOnClickEvt();
		$("#targetData").formCheck();
		
		$("#manualBtn").on("click", function(e){
			var $this = $(this);
			$("#layer2").show();
			with(document.sForm){
				action = "/ncts/sms/sndng/sndngTargetManual.do";
				submit();
			}
		});
		
		$("body").on("keydown", function(e){
	        $.loadingBarKeyDown(e, excelPg);
        })
		
		$("#targetTenAddBtn").targetTenAddBtnOnClickEvt();
		$("#targetInputAddBtn").targetInputAddBtnOnClickEvt();
		$("#targetAddBtn").targetAddBtnOnClickEvt();
		
		$.risk2YnOnSettings();
		if("${result.RISK2_YN}" == "Y") $.popDistSeqChange();
		$("#risk2Yn").risk2YnOnChangeEvt();
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		if(location.host == 'd-mhis.nct.go.kr' || location.host == 'test.nct.go.kr') $("#researchRegistNewUrl").val("http://survey.nct.go.kr" + $("#researchRegistNewUrl").val());
	}
	
	$.initView();
})
</script>

		
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />

<!-- MAIN CONTENT -->
<form name="rForm" id="rForm" method="post">
	<input type="hidden" name="centerCd" value="">
	<input type="hidden" name="type" id="type" value="nctsresearch">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />	
</form>
<div id="risk2Detail" style="display:none;">
	<input type="hidden" id="risk2CenterCd" value="<c:out value='${risk2Result.CENTER_CD }'/>">
	<input type="hidden" id="risk2DistSeq" value="<c:out value='${risk2Result.DIST_SEQ }'/>">
	<input type="hidden" id="risk2DistNm" value="<c:out value='${risk2Result.DIST_NM }'/>">
	<input type="hidden" id="risk2DistType" value="<c:out value='${risk2Result.DIST_TYPE }'/>">
	<input type="hidden" id="risk2DistTypeFrm" value="<c:out value='${risk2Result.DIST_TYPE_FRM }'/>">
	<input type="hidden" id="risk2RegisterRel" value="<c:out value='${risk2Result.REGISTER_REL }'/>">
</div>

<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<div id="layer1" class="popup-con">
		<div class="close_box fClr">
			<!-- <a href="javascript:void(0);" class="close_popup fRight" id="closeBtn">닫기</a> -->
		</div>
		<div class="txt_box">
			<p class="tit tLeft">
				해당 양식은 직접 입력 하실 때, 사용을 필수로 합니다. <br>
				<span class="red">확장자는 반드시 *. CSV 형태로 저장이 되어야 합니다.</span> <br>
				<span class="red">발송일시 기준 당일 취소는 불가능합니다.</span>
			</p>
			<p class="sub tLeft mt5 gray">대량메시지(LMS:1만건, SMS:10만건)는 발송 전 관리원(042-250-5537)에 사전 검토 요청이 필요합니다.</p>
		</div>
		<div class="btn_box fClr">
			<button type="button" class="fRight">확인</button>
		</div>
	</div>
	
	<div id="layer2" class="popup-con" style="display:none;">
		<div class="close_box fClr">
			<!-- <a href="javascript:void(0);" class="close_popup fRight" id="closeBtn">닫기</a> -->
		</div>
		<div class="txt_box">
			<p class="tit tLeft">
				예시 데이터는 삭제 후 입력해주세요. <br>
				<span class="red">연락처의 경우, 셀 서식을 '텍스트'로 변경 후 입력하셔야 연락처 그대로 저장됩니다.</span>
			</p>
		</div>
		<div class="btn_box fClr">
			<button type="button" class="fRight">확인</button>
		</div>
	</div>
	
	
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="registSeq" id="registSeq" value='<c:out value="${result.REGIST_SEQ }"/>'>
				<input type="hidden" name="wordsSeq" id="wordsSeq" value="">
				<input type="hidden" name="wordsType" id="wordsType" value="">
				<input type="hidden" name="processingYn" id="processingYn" value="Y">
				<input type="hidden" name="targetTmpSeq" value="<c:out value='${targetTmpSeq.targetTmpSeq }'/>">
				
				<div class="fR wp30">
					<ul class="searchAreaBox fR">						
						<li><button class="btn btn-primary ml2" type="button" id="saveBtn"><i class="fa fa-edit" title="저장"></i> 저장</button></li>
						<li><button class="btn btn-primary ml2" type="button" id="listBtn"><i class="fa fa-edit" title="목록으로"></i> 목록으로</button></li>
						<li><button class="btn btn-default ml2" type="button" id="manualBtn"><i class="fa fa-print" title="양식다운로드"></i> 양식다운로드</button></li>	
						<!-- <li><button class="btn btn-primary ml2" type="button"><i class="fa fa-send-o" title="발송"></i> 발송</button></li> -->
					</ul>
				</div>
				
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<!-- Tab 영역 시작 -->
		<div class="tab-content">
			<div class="jarviswidget-sortable active">
				<ul class="nav nav-tabs">
					<c:if test="${not empty param.wordsSendYn }">
						<li class="<c:out value="${selectWordsDetail.WORDS_TYPE eq '4' ? 'active' : '' }"/> 4"><a href="javascript:void(0)" data-type="4">SMS</a></li>
						<li class="<c:out value="${selectWordsDetail.WORDS_TYPE eq '6' ? 'active' : '' }"/> 6"><a href="javascript:void(0)" data-type="6">LMS</a></li>
					</c:if>
					<c:if test="${empty param.wordsSendYn }">
						<li class="<c:out value="${result.REGIST_MSG_TYPE eq '4' or empty result.REGIST_MSG_TYPE ? 'active' : '' }"/> 4"><a href="javascript:void(0)" data-type="4">SMS</a></li>
						<li class="<c:out value="${result.REGIST_MSG_TYPE eq '6' ? 'active' : '' }"/> 6"><a href="javascript:void(0)" data-type="6">LMS</a></li>
					</c:if>
				</ul>
			</div>
		</div>
		<!-- Tab 영역 끝 -->
		
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-6">
					<form name="iForm" id="iForm" method="post" class="smart-form" enctype="multipart/form-data">
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />	
						<input type="hidden" name="registSeq" value='<c:out value="${result.REGIST_SEQ }"/>'>
						<input type="hidden" name="contSeq" value='<c:out value="${result.CONT_SEQ }"/>'>
						<input type="hidden" name="targetTmpSeq" id="targetTmpSeq" value="<c:out value='${targetTmpSeq.targetTmpSeq }'/>">
						<input type="hidden" name="trgterGrpSeq" id="trgterGrpSeq" value="">
						<input type="hidden" name="trgterGrpGubun" id="trgterGrpGubun" value="">
						<input type="hidden" name="inputInsertYn" id="inputInsertYn" value="<c:out value='${result.INPUT_INSERT_YN }'/>">
						<input type="hidden" name="updateTimeYn" id="updateTimeYn" value="<c:out value='${result.UPDATE_TIME_YN }'/>">
						<input type="hidden" name="risk2Seq" id="risk2Seq" value="<c:out value='${param.risk2Seq }'/>">
						<input type="hidden" name="recvry2Seq" id="recvry2Seq" value="<c:out value='${param.recvry2Seq }'/>">
						<input type="hidden" name="mngrSeq" id="mngrSeq" value="<c:out value='${param.mngrSeq }'/>">
						
						<input type="hidden" name="targetTmpYn" id="targetTmpYn">
						
						<c:if test="${not empty param.trgterGrpSeq }">
							<input type="hidden" id="targetModify" name="targetModify" value="Y">
						</c:if>
						<c:if test="${not empty param.wordsSendYn }">
							<input type="hidden" id="registMsgType" name="registMsgType" value='<c:out value="${selectWordsDetail.WORDS_TYPE}"/>'>
						</c:if>
						<c:if test="${empty param.wordsSendYn }">
							<input type="hidden" id="registMsgType" name="registMsgType" value="<c:out value="${empty result.REGIST_MSG_TYPE ? '4' : result.REGIST_MSG_TYPE}"/>">
						</c:if>
						<input type="hidden" id="atchFileId" name="atchFileId" value='<c:out value="${result.ATCH_FILE_ID }"/>'>
						
						<div id="layer3" class="popup-con" style="display:none;">
							<div class="close_box fClr">
							</div>
							
							<div id="targetData">
								
							</div>
							
							<div class="btn_box fClr">
								<button type="button" class="fCenter" id="targetInputAddBtn">추가</button>
								<button type="button" class="fCenter" id="targetAddBtn">등록</button>
								<button type="button" class="fCenter" id="closeBtn">닫기</button>
							</div>
						</div>
						
						<table class="table table-bordered tb_type03">
							<colgroup>
								<col width="12%">
								<col width="auto%">
							</colgroup>
							<thead>
								<tr>
									<th>센터명</th>
									<th class="tLeft">
										<c:choose>
											<c:when test="${common.baseType[1].key() eq common.procType }">
												<input type="hidden" id="centerCd" name="centerCd" value='<c:out value="${result.CENTER_CD }"/>'>
												<c:out value="${result.CENTER_NM }" />
											</c:when>
											<c:otherwise>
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
											</c:otherwise>
										</c:choose>
									</th>
									<th>
										<label class="checkbox checkboxCenter col"><input type="checkbox" id="risk2Yn" name="risk2Yn" value="Y" <c:out value="${result.RISK2_YN eq 'Y' ? 'checked' :'' }"/> ><i></i></label><span class="col mt7 ml30 mr5">위기대응</span>
									</th>
									
									
									<!-- <th class="tLeft">국가트라우마센터</th> -->
								</tr>
							</thead>
							<tbody>
								<tr class="risk2Tr" style="display:none;">
									<th>재난명</th>
									<td colspan="2">
										<input type="text" id="distNm" name="distNm" value="" readonly="" class="form-control w200 fL">
										<input type="hidden" id="distSeq" name="distSeq" value="" class="form-control">
										<button class="btn btn-default" type="button" id="distSearchBtn">
										    <i class="fa fa-search" title="조회"></i>
										</button>
									</td>
								</tr>
								<tr class="risk2Tr registerRelTr" style="display:none;">
									<th>경험자구분</th>
									<td colspan="19" class="bdr0">
										<div class="inline-group m0">	
											<label class="radio">
												<input type="radio" name="registerRel" value="05" ><i></i>확진자
											</label>
											<label class="radio">
												<input type="radio" name="registerRel" value="06" ><i></i>확진자 가족
											</label>                                               
											<label class="radio">                               
												<input type="radio" name="registerRel" value="02" ><i></i>유가족
											</label>                                            
											<label class="radio">                            
												<input type="radio" name="registerRel" value="07" ><i></i>격리자
											</label>											
											<label class="radio">                            
												<input type="radio" name="registerRel" value="08" ><i></i>재난대응인력
											</label>											
											<label class="radio">                             
												<input type="radio" name="registerRel" value="09" ><i></i>일반인
											</label>	                                         
											<label class="radio">                               
												<input type="radio" name="registerRel" value="04" ><i></i>기타
											</label>
										</div>
										<div class="inline-group m0">
											<label class="radio"><input type="radio" name="registerRel" value="01" ><i></i>피해자</label>
											<label class="radio"><input type="radio" name="registerRel" value="02" ><i></i>유가족</label>
											<label class="radio"><input type="radio" name="registerRel" value="03" ><i></i>생존피해자 가족</label>
											<label class="radio"><input type="radio" name="registerRel" value="04" ><i></i>기타</label>
										</div>
									</td>
								</tr>	
								<tr>
									<th>발송예약</th>
									<td colspan="2">
										<div class="smart-form fClr">
											<label class="input w120 fLeft"><i class="icon-append fa fa-calendar"></i>
												<input type="text" id="registReqDateYmd" name="registReqDateYmd" value="<c:out value='${result.REGIST_REQ_DATE_YMD }'/>" class="date inputcal" <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'disabled' : ''}"/>>
											</label>
											
											<label class="input w40 col ml5 mr5" style="padding: 0;">
												<input type="text" class="onlyHiNum hh" id="registReqDateH" name="registReqDateH" value="<c:out value='${result.REGIST_REQ_DATE_H }'/>" maxlength="2" <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'readonly' : ''}"/>>
											</label>
											<label class="label col" style="padding: 7px 0 0;">:</label>
											<label class="input w40 col ml5 mr5" style="padding: 0;"> 
												<input type="text" class="onlyHiNum mm" id="registReqDateI" name="registReqDateI" value="<c:out value='${result.REGIST_REQ_DATE_I }'/>" maxlength="2" <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'readonly' : ''}"/>>
											</label>
											<!-- 즉시발송만 -->
											<%-- <label class="checkbox checkboxCenter col"><input type="checkbox" id="registSendType" name="registSendType" value="0" ${result.REGIST_SEND_TYPE eq '0' ? 'checked="checked"' :'' } checked disabled><i></i></label><span class="col mt7 ml30 mr5">즉시발송</span> --%>
											<!-- 둘다 -->
											<label class="checkbox checkboxCenter col"><input type="checkbox" id="registSendType" name="registSendType" value="0" <c:out value="${result.REGIST_SEND_TYPE eq '0' ? 'checked=checked' :'' }"/> <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'disabled' : ''}"/>><i></i></label><span class="col mt7 ml30 mr5">즉시발송</span>
										</div>
									</td>
								</tr>
							
								<tr>
									<th>글 제목</th>
									<td colspan="2">
										<label class="input wp100">
	                                    	<input type="text" id="registTitle" name="registTitle" value="<c:out value='${result.REGIST_TITLE }'/>" maxlength="70" />
	                                    </label>
	                                </td>
								</tr>
								
								<tr class="lms" style="${result.REGIST_MSG_TYPE eq '6' ? '' : 'display:none'}">
									<th>문자메시지<br> 제목</th>
									<td colspan="2">
										<label class="input wp100">
	                                    	<input type="text" id="mmsSubject" name="mmsSubject" value="<c:out value='${result.MMS_SUBJECT }'/>" maxlength="15" <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'disabled' : ''}"/>/>
	                                    </label>
	                                </td>
								</tr>
								
								<tr>
									<th>문자메시지<br> 내용</th>
									<td colspan="2">
										<label class="input wp100">
											<textarea id="registSmsText" name="registSmsText" rows="5" cols="33" style="width: 100%;resize: none;" <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'disabled' : ''}"/>><c:out value="${empty result.REGIST_TEXT ? selectWords.WORDS_BODY : result.REGIST_TEXT}"/></textarea>
										</label>
										<p class="byteNum" style="display: inline;">0</p> byte
										<input type="hidden" name="byteNum" class="byteNum" value="">
									</td>
								</tr>
								<c:if test="${empty param.trgterGrpSeq }">
										<tr class="targetInsert">
											<th>대상자등록</th>
											<td colspan="2">
												<div class="fileupload" style="${empty result or (empty param.trgterGrpSeq and result.RISK2_TRGTER_YN eq '0' and result.RECVRY2_TRGTER_YN eq '0' and result.MNGR_TRGTER_YN eq '0' and not empty result.ATCH_FILE_ID) ? '' : 'display:none;'}">
													<c:out value="${markup.markup1}" escapeXml="false"/>
												</div>
												<c:if test="${empty result or (empty param.trgterGrpSeq and result.RISK2_TRGTER_YN eq '0' and result.RECVRY2_TRGTER_YN eq '0' and result.MNGR_TRGTER_YN eq '0' and empty result.INPUT_INSERT_YN)}">
												</c:if>
												<input type="hidden" id="targetModify" name="targetModify" value="<c:out value="${empty result ? 'Y' : 'N'}"/>">
												<c:if test="${not empty result }">
													<button class="btn btn-primary ml2 targetBtn" type="button" id="modifyBtn" <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'disabled' : ''}"/>><i class="fa fa-edit" title="대상자 수정"></i> 대상자 수정</button>
												</c:if>
												
												<%-- <c:if test="${empty result or (result.RISK2_TRGTER_YN eq '0' and result.RECVRY2_TRGTER_YN eq '0' and result.MNGR_TRGTER_YN eq '0')}"> --%>
													<button class="btn btn-primary ml2 mt8" type="button" id="targetTenAddBtn" <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'disabled' : ''}"/>><i class="fa fa-edit" title="10건 이하"></i> 10건 이하</button>
												<%-- </c:if> --%>
											</td>
										</tr>
								</c:if>
								
								<tr>
									<th>발신번호</th>
									<td colspan="2">
	                                    <label class="input w200 dInblock">
											<%-- <input type="text" id="registCallFrom" name="registCallFrom" class="onlyPhoneNum inp_red" placeholder="발신번호를 입력하세요." value="${empty result.REGIST_CALL_FROM ? '02-2204-0068' : result.REGIST_CALL_FROM}" /> --%>
											<input type="text" id="registCallFrom" name="registCallFrom" class="onlyPhoneNum inp_red" placeholder="발신번호를 입력하세요." value="${result.REGIST_CALL_FROM}" ${result.UPDATE_TIME_YN eq 'N' ? 'disabled' : ''}/>
										</label>
										<span class="tRed ml5">발신번호는 필수로 입력하셔야 합니다.</span>
	                                </td>
								</tr>
								
								<c:if test="${not empty param.researchRegistSeq or not empty result.RESEARCH_REGIST_SEQ}">
		                            <input type="hidden" id="researchRegistSeq" name="researchRegistSeq" value="<c:out value='${empty param.researchRegistSeq ? result.RESEARCH_REGIST_SEQ : param.researchRegistSeq}'/>">
									<tr>
										<th>평가지 제목</th>
										<td colspan="2">
		                                    <label class="input w500 dInblock">
												<input type="text" id="researchRegistTitle" value="<c:out value='${empty param.researchRegistTitle ? result.RESEARCH_REGIST_TITLE : param.researchRegistTitle}'/>" readonly/>
											</label>
		                                </td>
									</tr>
									
									<tr>
										<th>평가지 url*</th>
										<td colspan="2">
		                                    <label class="input w500 dInblock">
												<input type="text" id="researchRegistNewUrl" value="<c:out value='${empty param.researchRegistNewUrl ? result.RESEARCH_REGIST_NEW_URL : param.researchRegistNewUrl}'/>" readonly/>
											</label>
		                                </td>
									</tr>
								</c:if>
							</tbody>
						</table>
					</form>
					
					<div class="targetDiv">
<%-- 						<table class="table table-bordered table-hovere" style="margin-top: 18px;">
							<colgroup>
								<col width="12%">
								<col width="38%">
								<col width="12%">
								<col width="38%">
							</colgroup>
							<tbody id="targetTable">
								<tr>
									<th>성명</th>
									<th>연락처</th>
									<th>성명</th>
									<th>연락처</th>
								</tr>
								<c:if test="${empty rslist }">
									<tr><td colspan="4">데이터가 없습니다.</td></tr>
								</c:if>
								<c:if test="${not empty param.trgterGrpSeq }">
									전체 : ${rs.ALL_CNT }명 / 중복 : ${empty rs.OVERLAB_CNT ? '0' : rs.OVERLAB_CNT}명
								</c:if>
								<c:forEach var="list" items="${rslist }">
									<tr>
										<c:if test="${empty param.trgterGrpSeq }">
											<td>${list.TARGET_NM1}</td>
											<td>${list.TARGET_HP1}</td>
											<td>${list.TARGET_NM2}</td>
											<td>${list.TARGET_HP2}</td>
										</c:if>
										<c:if test="${not empty param.trgterGrpSeq }">
											<td>${list.TRGTER_REGISTER_NM1}</td>
											<td>${list.TRGTER_REGISTER_HP1}</td>
											<td>${list.TRGTER_REGISTER_NM2}</td>
											<td>${list.TRGTER_REGISTER_HP2}</td>
										</c:if>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" /> --%>
					</div>
				</article>
				
				<article class="col-md-12 col-lg-6">
					<div class="phoneBox2 fRight" style="margin-top: 5px;" id="phoneDiv">
						<textarea class="message" cols="29" rows="10" placeholder="메시지 내용을 입력하세요." <c:out value="${result.UPDATE_TIME_YN eq 'N' ? 'readonly' : ''}"/>><c:out value="${empty result.REGIST_TEXT ? selectWords.WORDS_BODY : result.REGIST_TEXT}"/></textarea>
						<p class="byteNum" style="display: inline;">0</p> byte
					</div>

					<table class="table table-bordered table-hover scrolltable fLeft listtable">
						<thead>
							<tr>
								<th>문구 가져오기</th>
							</tr>
						</thead>
						<tbody id="wordsTable">
							<%-- <c:if test="${empty wordsList }">
								<tr><td colspan="1">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${wordsList }">
								<tr>
									<td class="invisible"><input type="checkbox" class="index" value="${list.WORDS_SEQ }"></td>
									<td>${list.WORDS_TITLE }</td>
								</tr>
							</c:forEach> --%>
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

<script id="words-list-template" type="text/x-handlebars-template">
{{#if .}}
{{#each .}}
<tr>
	<td class="invisible"><input type="checkbox" class="index" value="{{WORDS_SEQ }}"></td>
	<td>{{#ifeq WORDS_TYPE "4"}}[SMS]{{else}}[LMS]{{/ifeq}} {{WORDS_TITLE }}</td>
</tr>
{{/each}}
{{else}}
	<tr><td colspan="1">데이터가 없습니다.</td></tr>
{{/if}}
</script>

<script id="words-template" type="text/x-handlebars-template">
<textarea class="message" cols="29" rows="10" placeholder="메시지 내용을 입력하세요.">{{WORDS_BODY}}</textarea>
<p class="byteNum" style="display: inline;">0</p> byte
</script>

<script id="target-add-list-template" type="text/x-handlebars-template">
{{#each .}}
<div class="fClr mt20 targetBox">
	<div class="tit_box tit_box2 pl20 pr5" style="width:45% !important;">
		<p class="tit fLeft">성&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;명 : </p>
		<input type="text" class="fLeft" name="targetList.targetNm" placeholder="성명" data-title="성명" value="{{TARGET_NM}}" maxlength="50" style="width:67% !important;">
	</div>
	<div class="tit_box tit_box2 pr20 pl5" style="width:45% !important;">
		<p class="tit fLeft">연락처 : </p>
		<input type="text" class="fLeft" name="targetList.targetHp" placeholder="연락처" data-title="연락처" value="{{TARGET_HP}}" maxlength="13" style="width:67% !important;">
	</div>
</div>
{{/each}}
</script>

<script id="target-add-template" type="text/x-handlebars-template">

<div class="fClr mt20 targetBox">
	<div class="tit_box tit_box2 pl20 pr5" style="width:45% !important;">
		<p class="tit fLeft">성&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;명 : </p>
		<input type="text" class="fLeft" name="targetList.targetNm" placeholder="성명" data-title="성명" value="" maxlength="50" style="width:67% !important;">
	</div>
	<div class="tit_box tit_box2 pr20 pl5" style="width:45% !important;">
		<p class="tit fLeft">연락처 : </p>
		<input type="text" class="fLeft" name="targetList.targetHp" placeholder="연락처" data-title="연락처" value="" maxlength="13" style="width:67% !important;">
	</div>
</div>
</script>


