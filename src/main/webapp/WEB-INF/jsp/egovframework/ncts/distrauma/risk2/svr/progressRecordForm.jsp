<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/JavaScript" src="<c:url value='/html/com/cmm/utl/ckeditor/ckeditor.js' />?<c:out value='${currentTimeMillis}'/>"></script>
<script type="text/JavaScript" src="<c:url value='/js/egovframework/ckeditFun.js' />"></script>
<script type="text/javascript">
$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
			pop01: "/ncts/distrauma/dist/common/distListPopup01.do",
			pop02: "/ncts/distrauma/risk2/common/registerListPopup.do",
			pop03: "/ncts/distrauma/risk2/common/noticePopup03.do",
			pop04 : "/ncts/distrauma/risk2/research/researchRegistPopup.do",
			pop05: "/ncts/distrauma/risk2/common/importListPopup.do",
			eval01: "/ncts/distrauma/risk2/eval/risk2EvalProgress.do",
			eval02: "/ncts/distrauma/risk2/eval/risk2EvalResult.do",
			evalInsertPop: "/ncts/distrauma/research/evl/evlProgress.do"
	}
	// ckEditor Height 설정
	CKEDITOR.replace('cstiCn1',{height : 200});
	
	$.setValidation = function(){
		validator = $("#iForm").validate({
			ignore : "",
			rules: {
				registerSeq    			: {required       : ['경험자 번호']},
                distSeq    				: {required       : ['재난seq']},
                cstiDe    				: {required       : ['상담일자(시작일)']},
                cstiEndDe    			: {required       : ['상담일자(종료일)']},
                cstiBeginTimeHour    	: {required       : ['상담시간']},
                cstiBeginTimeMin    	: {required       : ['상담시간']},
                cstiEndTimeHour    		: {required       : ['상담시간']},
                cstiEndTimeMin    		: {required       : ['상담시간']},
                counType    			: {required       : ['상담자']},
                counTypeDetail    		: {required       : ['상담자 상세']},
                reqestCours    		: {required       : ['유입경로']},
                counsultingType    		: {required       : ['상담방법']},
                cstiCl    				: {required       : ['분류']},
                offerType    			: {required       : ['정보제공자']},
                continuAt    			: {required       : ['지속 상담 동의']},
                cstiResult    			: {required       : ['심리지원 결과']},
                cgiS    			: {required       : ['CGI-S']}
                
			}
		});
	}
	
	$.fn.noticeBtnBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			
			$.popAction.width = 1500;
			$.popAction.height = 900;
			$.popAction.target = "popup03";
			$.popAction.url = baseInfo.pop03;
			$.popAction.form = document.popForm;
			$.popAction.init();
			
		})
	}
	
	$.fn.saveBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			if(!$("#iForm").valid()) {
				validator.focusInvalid();
				return false;
			}
			if($.saveItem()) $.saveProc();	
		})
	}
	
	$.fn.importBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.popAction.width = 1200;
			$.popAction.height = 720;
			$.popAction.target = "popup05";
			$.popAction.url = baseInfo.pop05;
			$.popAction.form = document.sForm;
			$.popAction.init();
		})
	}
	
	$.saveItem = function(){
		var isCheck = true;
		
		var cstiDe = $(".cstiDe").val();
		var cstiEndDe = $(".cstiEndDe").val();
		
		var cstiBeginTimeHour = $("#cstiBeginTimeHour").val();
		var cstiEndTimeHour = $("#cstiEndTimeHour").val();
		
		if(cstiDe > cstiEndDe){
			alert("상담시작일자가 상담종료일자보다 이후입니다.");
			return;
		}else if(cstiDe == cstiEndDe){
			if(cstiBeginTimeHour > cstiEndTimeHour){
				alert("상담시작시간이 상담종료시간보다 이후입니다.");
				return;
			}
		}
		
		/* if($(".reqestCours input[type='checkbox']:checked").length <= 0) {
			alert("유입경로를 선택하시기 바랍니다.");
			$(".reqestCours>label>input:first").focus();
			return false;
		} */
		
		if($("input[name ='cognitiveAt1']:checked").val() == "Y") {
			if($.isNullStr($("input[name='suicideThinkAt']:checked").val())){
				alert("자살생각여부를 선택하시기 바랍니다.");
				$("input[name='suicideThinkAt']:first").focus();
				return;
			}
			if($.isNullStr($("input[name='suicidePlanAt']:checked").val())){
				alert("자살계획여부를 선택하시기 바랍니다.");
				$("input[name='suicidePlanAt']:first").focus();
				return;
			}
			if($.isNullStr($("input[name='suicideTryAt']:checked").val())){
				alert("자살시도여부를 선택하시기 바랍니다.");
				$("input[name='suicideTryAt']:first").focus();
				return;
			}
		}
				
	 if($("input[name='cstiResult']:checked").val()!="0"){
			if($.isNullStr($("input[name='mntrngAt']:checked").val())){
				alert("모니터링 동의 여부를 선택하시기 바랍니다.");
				isCheck = false;
				$(".mntrngAt:first").focus();
				return false;
			}
		} 
		
		var continuAt = $("input[name='continuAt']:checked").val();
		
		if(continuAt == "Y"){
			if($.isNullStr($("#continuDe").val())){
				alert("다음 상담일자를 지정해주세요.");
				isCheck = false;
				$("#continuDe:first").focus();
				return false;
			}
		}
		
		return isCheck;
	}
	
	$.saveProc = function(){
		var searchSeq = $("#searchCondition1").val();
 
		if(!confirm("저장하시겠습니까?")) return false;

		$("#inspecResult").prop("disabled",false);
		$("#mntrngAt").prop("disabled",false);
		$("#cstiRound").prop("disabled",false);
		$(".stressCk").prop("disabled", false);
		$(".resetCure").prop("disabled", false);
		$(".radioCheck").prop("disabled", false);
		$(".newUnknown").find("input").prop("disabled", false);
		$(".newUnknown").find("select").prop("disabled", false);
		
		makeSnapshot(document.iForm, "cstiCn1");
		
		$("#iForm").ajaxForm({
			type: 'POST',
			url: '/ncts/distrauma/risk2/svr/initialConsultProcess.do',
			dataType: "json",
			async : false,
			success: function(data) {
				if(data.success == "rcept02") alert("의뢰접수 처리된 경험자는 등록/수정/삭제가 불가능합니다.");
				else {
					alert(data.msg);
					if(data.success == "success"){
						$.searchAction();
					}
				}
			}
        });

        $("#iForm").submit();
		
	}
	
	$.searchAction = function(){
		with(document.sForm){
			action = baseInfo.lUrl;
			target='';
			submit();
		}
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
		$("#searchCondition1").val(obj.distSeq);
		$("#distSeq").val(obj.distSeq);
		$("#seSeq").val(obj.seSeq);
		$("#se").val(obj.se);
		$("#searchKeyword1").val(obj.distNm);
		$("#infectious").val(obj.infectious);
		
		$.searchAction();
				
	}
	
	$.fn.registerSearchBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			if($("#searchKeyword1").val()=="" ){
				alert("재난명을 먼저 검색해주세요.")
				return;
			}
			document.sForm.type.value=$(this).data("target");
			$.popAction.width = 1200;
			$.popAction.height = 700;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.sForm;
			$.popAction.init();			
		})
	}
	
	$.cstiResultSettings = function(){
		var continuAt = $("input[name='continuAt']:checked").val();
		var cstiResult = $("input[name='cstiResult']:checked").val();
		var cgiS = $("input[name='cgiS']:checked").val();
		
		var cstiResult01 = $("input[name='cstiResult01']:checked").val();
		if(continuAt == "Y") {
			$(".continuAtN").prop("disabled", true).prop("checked", false);
			$(".continuAtY").prop("disabled", false).prop("checked", true);			
		} else if(continuAt == "N") {
			$(".continuAtY").prop("disabled", true).prop("checked", false);
			$(".continuAtN").prop("disabled", false);			
		    if(cstiResult == '01'){
		    	if(cstiResult01 == 1){
		    		$("#cstiResult1Text").prop("disabled",false);
		    		$("#cstiResult2Text").val("");
					$("#cstiResult2Text").prop("disabled",true);
		    	}else if (cstiResult01 == 2){
		    		$("#cstiResult2Text").prop("disabled",false);
		    		$("#cstiResult1Text").val("");
					$("#cstiResult1Text").prop("disabled",true);
		    	}
		    	$(".cstiResultDetail").val("");
				$(".cstiResultDetail").prop("disabled",true);
		    }else if(cstiResult == '99'){
		    	$(".cstiResult01").prop("disabled", true).prop("checked", false);
				$("#cstiResult1Text").val("");
				$("#cstiResult1Text").prop("disabled",true);
				$("#cstiResult2Text").val("");
				$("#cstiResult2Text").prop("disabled",true);
		    } else {
		    	$(".cstiResult01").prop("disabled", true).prop("checked", false);
				$("#cstiResult1Text").val("");
				$("#cstiResult1Text").prop("disabled",true);
				$("#cstiResult2Text").val("");
				$("#cstiResult2Text").prop("disabled",true);
				$(".cstiResultDetail").val("");
				$(".cstiResultDetail").prop("disabled",true);
		    } 
			 if(cgiS > 3){
				$("input[name='cstiResult'][value='03']").prop("checked", false);
				$("input[name='cstiResult'][value='03']").prop("disabled", true);
			}
		}  else {
			if(!(cstiResult == null || cstiResult == 0)) {
				$(".mntrngAt").prop("disabled", false);
			} else {
				$(".mntrngAt").prop("disabled", true).prop("checked", false);
			}
		}
	}

	$.fn.cstiResultOnChangeEvt = function(){
		var _this = $(this);
		
		_this.on("change", function(){
			var continuAt = $("input[name='continuAt']:checked").val();
			
			if(continuAt == "Y") {
				$(".cstiResultDetail").prop("readonly", true);
				$(".cstiResultDetail").val("");
			} 
			
			$.cstiResultSettings();
		})
	}
	
	$.fn.evalStartBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			if($.isNullStr($("#registerSeq").val())){
				alert("경험자를 검색하시기 바랍니다.");
				return;
			}
			$.popAction.width = 1500;
			$.popAction.height = 900;
			$.popAction.target = "popup01";
			$.popAction.url = baseInfo.eval01;
			$.popAction.form = document.popForm;
			$.popAction.init();
			
		})
	}
	

	$.fn.evalStartBtnEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			if($.isNullStr($("#registerSeq").val())){
				alert("경험자를 검색하시기 바랍니다.");
				return;
			}
			if(baseInfo.updateKey != $("input[name='procType']").val()){
				if(confirm("평가지는 상담지 등록후 진행이 가능합니다.\n저장하시겠습니까?")){
					//저장후 수정 모드 변경
					$("#inspecResult").prop("disabled",false);
					$("#mntrngAt").prop("disabled",false);
					$("#cstiRound").prop("disabled",false);
					makeSnapshot(document.iForm, "cstiCn1");
					$("#iForm").ajaxForm({
						type: 'POST',
						url: '/ncts/distrauma/risk2/svr/initialConsultProcess.do',
						dataType: "json",
						async : false,
						success: function(data) {
							if(data.success == "success"){
								if(! $.isNullStr(data.paramVO.cstiSeq)){
									$("input[name='procType']").val(baseInfo.updateKey);
									$("input[name='cstiSeq']").val(data.paramVO.cstiSeq);
									$(".evalProcess").show();
								}
							}
						}
			        });
			        $("#iForm").submit();
				}else{
					return;
				}
			}else{
				$(".evalProcess").toggle();
			}
		})
	}
	
	$.popRegisterSeqChange = function(obj){
		$("#registerSeq").val(obj.registerSeq);
		$("#searchKeyword2").val(obj.registerNm);
		
		$.searchAction();
	}
	
	$.loadCnncEvlResult = function(){
		$.ajax({
			type: 'POST',
			url: "/ncts/distrauma/risk2/svr/selectCnncEvlDetail.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			async: false,
			success: function(data) {
				if(data.success == "success"){
					if(data.rs != null && data.rs.CNNC_SEQ != undefined) {
						$("input[name='cnncSeq']").val(data.rs.CNNC_SEQ);
						$(".evalSum, .evlItem input[type='radio']").prop("checked", false).prop("disabled", true);
/* 						if(data.rs.STRESS_RESPONSE_AT == "N") {
							$("[name='historyAt7']").prop("checked", true);
						} else {
							$("[name='historyAt7']").prop("checked", false);
						} */
						
						var p4 = data.rs.P4_G == undefined ? "" : data.rs.P4_G;
						var pcPtsd = data.rs.PCPTSD_ALL_TOTAL == undefined ? "" : data.rs.PCPTSD_ALL_TOTAL;
						var phq9 = data.rs.PHQ9_ALL_TOTAL == undefined ? "" : data.rs.PHQ9_ALL_TOTAL;
						var gad7 = data.rs.GAD7_ALL_TOTAL == undefined ? "" : data.rs.GAD7_ALL_TOTAL;
						var phq15 = data.rs.PHQ15_ALL_TOTAL == undefined ? "" : data.rs.PHQ15_ALL_TOTAL;
						
						if(p4 == "" && data.rs.P4_ALL_TOTAL != "") $("#p4").val(1);
						else if(p4 == "") $("#p4").val("");
						else if(p4==2) $("#p4").val(3);
						else if(p4<=1) $("#p4").val(1);
						
						if(pcPtsd == "") $("#evalRs02").val("");
						else if(pcPtsd> 2) $("#evalRs02").val(2);
						else if(pcPtsd<=2) $("#evalRs02").val(1);
						
						if(phq9 == "") $("#evalRs03").val("");
						else if(phq9> 9) $("#evalRs03").val(2);
						else if(phq9<=9) $("#evalRs03").val(1);
						
						if(gad7 == "") $("#evalRs04").val("");
						else if(gad7> 9) $("#evalRs04").val(2);
						else if(gad7<=9) $("#evalRs04").val(1);
						
						if(phq15 == "") $("#evalRs05").val("");
						else if(phq15> 9) $("#evalRs05").val(2);
						else if(phq15<=9) $("#evalRs05").val(1);
	
						$("#pcPtsd").val(data.rs.PCPTSD_ALL_TOTAL);
						$("#gad7").val(data.rs.GAD7_ALL_TOTAL);
						$("#phq9").val(data.rs.PHQ9_ALL_TOTAL);
						$("#phq15").val(data.rs.PHQ15_ALL_TOTAL);
						
						if(data.rs.VAS != undefined && data.rs.VAS != "") $("input[name='vas'][value="+data.rs.VAS+"]").prop("checked", true);
						if( !$.isNullStr($("#p4").val()) && !$.isNullStr($("#evalRs02").val()) && !$.isNullStr($("#evalRs03").val()) && !$.isNullStr($("#evalRs04").val()) && !$.isNullStr($("#evalRs05").val()) ){
							$.inspecResult();
						}
						
						$("input[type='checkbox'][name^='stress']").each(function(){
							var $element = $(this);
							var inputName = $element.prop("name").toUpperCase();
							if(data.rs[inputName] == 1) $element.prop("checked", true);
							else $element.prop("checked", false);
						})
						$("input[name='stress10Detail']").val(data.rs.STRESS_AT_DETAIL);
						
					} else {
						$.loadEvalResult();
					}
				}
			}
		})
		
	}

	$.loadEvalResult = function(){
		$.ajax({
			type: 'POST',
			url: "/ncts/distrauma/risk2/svr/selectEvalResult.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			async : false,
			success: function(data) {
				if(data.success == "success"){
					var p4 = data.rs.P4 == undefined ? "" : data.rs.P4;
					var pcPtsd = data.rs.PC_PTSD == undefined ? "" : data.rs.PC_PTSD;
					var phq9 = data.rs.PHQ_9 == undefined ? "" : data.rs.PHQ_9;
					var gad7 = data.rs.GAD_7 == undefined ? "" : data.rs.GAD_7;
					var phq15 = data.rs.PHQ_15 == undefined ? "" : data.rs.PHQ_15;					
					
					//P4수정
					if(p4 == "") $("#p4").val("");
					else if(p4==3) $("#p4").val(3);
					else if(p4<=2) $("#p4").val(1);
					
					if(pcPtsd == "") $("#evalRs02").val("");
					else if(pcPtsd> 2) $("#evalRs02").val(2);
					else if(pcPtsd<=2) $("#evalRs02").val(1);
					
					if(phq9 == "") $("#evalRs03").val("");
					else if(phq9> 9) $("#evalRs03").val(2);
					else if(phq9<=9) $("#evalRs03").val(1);
					
					if(gad7 == "") $("#evalRs04").val("");
					else if(gad7> 9) $("#evalRs04").val(2);
					else if(gad7<=9) $("#evalRs04").val(1);
					
					if(phq15 == "") $("#evalRs05").val("");
					else if(phq15> 9) $("#evalRs05").val(2);
					else if(phq15<=9) $("#evalRs05").val(1);
					

					$("#pcPtsd").val(data.rs.PC_PTSD);
					$("#gad7").val(data.rs.GAD_7);
					$("#phq9").val(data.rs.PHQ_9);
					$("#phq15").val(data.rs.PHQ_15);
					
					if(data.rs.VAS != undefined && data.rs.VAS != "") $("input[name='vas'][value="+data.rs.VAS+"]").prop("checked", true);
					/* 고위험군 – P4 ‘임상군’ (다른조건무관) OR 3개 척도 이상 ‘임상군’
					관심군 – 1개 척도 이상 ‘임상군‘
					정상군 – 모든척도에서 정상 */
					if( !$.isNullStr($("#p4").val()) && !$.isNullStr($("#evalRs02").val()) && !$.isNullStr($("#evalRs03").val()) && !$.isNullStr($("#evalRs04").val()) && !$.isNullStr($("#evalRs05").val()) ){
						$.inspecResult();
					}
				}
			}
		})
	}
	
	$.inspecResult = function(){
		var p4 = $("#p4").val();
		var pcPtsd = $("#evalRs02").val();
		var phq9 = $("#evalRs03").val();
		var gad7 = $("#evalRs04").val();
		var phq15 = $("#evalRs05").val();
		var highCnt = 0;
		
		if(pcPtsd==2) highCnt++;
		if(phq9==2) highCnt++;
		if(gad7==2) highCnt++;
		if(phq15==2) highCnt++;
		
		if(p4 == 3 || highCnt >= 3) $("input[name='inspecResult'][value='3']").prop("checked",true);
		else if(highCnt >= 1) $("input[name='inspecResult'][value='2']").prop("checked",true);
		else $("input[name='inspecResult'][value='1']").prop("checked",true);
	}
	
	$.fn.p4OnChangeEvt = function(){
		$(this).on("change", function(){
			if(!$.isNullStr($("#p4").val()) && !$.isNullStr($("#evalRs02").val()) && !$.isNullStr($("#evalRs03").val()) && !$.isNullStr($("#evalRs04").val()) && !$.isNullStr($("#evalRs05").val()) ){
				$.inspecResult();
			}
		})
	}
	
	$.fn.riskSumOnChangeEvt = function(){
		var _this = $(this);
		_this.on("change", function(){
			var sum=0;
			$(".riskSum").each(function(){
				var $this = $(this);
				if($this.val()=='1') sum++;
			})
			$("#inspecSum").val(sum);
			$(".inspecSum").html(sum);
			/* if( !$.isNullStr($("#p4").val()) && !$.isNullStr($("#evalRs02").val()) && !$.isNullStr($("#evalRs03").val()) && !$.isNullStr($("#evalRs04").val()) && !$.isNullStr($("#evalRs05").val()) ){
				$.inspecResult();
			} */
		})
	}
	
	$.fn.evalSumOnChangeEvt = function(){
		var _this = $(this);
		_this.on("change", function(){
			var $this = $(this);
			var type=$(this).data('type');
			var regexp = /^[0-9]*$/
			if( !regexp.test($this.val()) ) {
				alert("숫자만 입력해주세요.")
				$this.val("");
				return false;
			}
			
			if(type=="PC_PTSD"){
				if($this.val()>5){
					alert("0~5로 입력해주세요.");
					$this.val("");
					return false;
				}
				if($this.val()>2) $("#evalRs02").val(2);
				else if($this.val()<=2) $("#evalRs02").val(1);
			}
			
			if(type=="PHQ_9"){
				if($this.val()>27){
					alert("0~27로 입력해주세요.");
					$this.val("");
					return false;
				}
				if($this.val()>9) $("#evalRs03").val(2);
				else if($this.val()<=9) $("#evalRs03").val(1);
			}
			
			if(type=="GAD_7"){
				if($this.val()>21){
					alert("0~21로 입력해주세요.");
					$this.val("");
					return false;
				}
				if($this.val()>9) $("#evalRs04").val(2);
				else if($this.val()<=9) $("#evalRs04").val(1);
			}
			
			if(type=="PHQ_15"){
				if($this.val()>30){
					alert("0~30로 입력해주세요.");
					$this.val("");
					return false;
				}
				if($this.val()>9) $("#evalRs05").val(2);
				else if($this.val()<=9) $("#evalRs05").val(1);
			}
			
			if( !$.isNullStr($("#p4").val()) && !$.isNullStr($("#evalRs02").val()) && !$.isNullStr($("#evalRs03").val()) && !$.isNullStr($("#evalRs04").val()) && !$.isNullStr($("#evalRs05").val()) ){
				$.inspecResult();
			}
		})
	}
	
	
	$.fn.unKnownOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			var checked = $this.is(":checked");
			var type = $this.data("type");
			var target;
			if(type=='addr'){
				target = ".resetAddr";
			}else if(type=='fam'){
				target = ".resetFam";
			}else if(type=='after'){
				target = ".resetAfter";
			}else if(type=='need'){
				target = ".resetNeed";
			}else if(type=='support'){
				target = ".resetSupport";
			}else if(type=='cure'){
				target = ".resetCure";
			}else if(type=='supportAgency'){
				target = ".resetSupportAgency";
			}
			
			if(checked){
				$(target).each(function(){
					var $this =$(this);
					var type = $this.attr("type");
					if(type=="radio"){
						$this.prop("checked",false);
						if(target != ".resetAfter") $this.prop("disabled",true);
					}else if(type=="text"){
						$this.val("");
						$this.prop("readonly", true);
					}else if(type=="checkbox"){
						$this.prop("checked",false);
						if(target != ".resetAfter") $this.prop("disabled",true);
					}else{
						$this.find("option:eq(0)").prop("selected",true);
						if(target != ".resetAfter") $this.prop("disabled",true);
					}
				})
			} else {
				$(target).each(function(){
					var $this =$(this);
					var type = $this.attr("type");
					if(type=="radio"){
						$this.prop("disabled",false);
					}else if(type=="text"){
						$this.not(".radioInput").prop("readonly",false);
					}else if(type=="checkbox"){
						$this.prop("disabled",false);
					}else{
						$this.prop("disabled",false);
					}
				})
			}
		})
	}
	
	$.stressUnKnownOnSetting = function(){
		var $stressUnKnown = $(".stressUnknown:checked"); // 코로나 - 스트레스
		var $historyUnknown = $(".historyUnknown:checked"); // 재난 전 치료력
		var $defaultStressUnknown = $(".defaultStressUnknown:checked"); // 표준 - 스트레스
		
		$stressUnKnown.each(function(){
			$(".stressCk").prop("disabled", true);
			$(".stressCk").prop("readonly", true);
		})
		
		$historyUnknown.each(function(){
			$(".resetCure").prop("disabled", true);
			$(".resetCure").prop("readonly", true);
		})
		
		$defaultStressUnknown.each(function(){
			$(".defaultStress").find("input[type='checkbox']").prop("disabled", true);
			$(".defaultStress").find("input[type='text']").prop("readonly", true);
		})
	}
	
	$.fn.stressUnKnownOnClickEvt = function(){
		$(this).on("click", function(){
			var $stressUnknown = $(".stressUnknown:checked");
			var $historyUnknown = $(".historyUnknown:checked");
			var $defaultStressUnknown = $(".defaultStressUnknown:checked"); // 표준 - 스트레스
			var stressCnt = 0;
			var historyCnt = 0;
			var defaultStressCnt = 0;
			
			$stressUnknown.each(function(){
				stressCnt++;
			})
			if(stressCnt > 0) {
				$(".stressCk").prop("disabled", true).prop("checked", false);
				$(".stressCk:input[type='text']").prop("readonly", true);
				$(".stressCk:input[type='text']").val("");
			} else {
				$(".stressCk").prop("disabled", false);
				$(".stressCk").not(".radioInput").prop("readonly", false);
			}
			
			$historyUnknown.each(function(){
				historyCnt++;
			})
			if(historyCnt > 0) {
				$(".resetCure").prop("disabled", true).prop("checked", false);
				$(".resetCure:input[type='text']").prop("readonly", true);
				$(".resetCure:input[type='text']").val("");
			} else {
				$(".resetCure").prop("disabled", false);
				$(".resetCure").prop("readonly", false);
			}
			
			$defaultStressUnknown.each(function(){
				defaultStressCnt++;
			})
			if(defaultStressCnt > 0) {
				$(".defaultStress").find("input[type='checkbox']").prop("disabled", true).prop("checked", false);
				$(".defaultStress").find("input[type='text']").prop("readonly", true);
				$(".defaultStress").find("input[type='text']").val("");
			} else {
				$(".defaultStress").find("input[type='checkbox']").prop("disabled", false);
				$(".defaultStress").find("input[type='text']").not(".radioInput").prop("readonly", false);
			}
		})
	}
	
	$.saveCstiProc = function(){
		var flag = false;
		if($.saveItem()) {
			//저장후 수정 모드 변경
			$("#inspecResult").prop("disabled",false);
			$("#mntrngAt").prop("disabled",false);
			$("#cstiRound").prop("disabled",false);
			$(".stressCk").prop("disabled", false);
			$(".resetCure").prop("disabled", false);
			$(".radioCheck").prop("disabled", false);
			$(".newUnknown").find("input").prop("disabled", false);
			$(".newUnknown").find("select").prop("disabled", false);
			makeSnapshot(document.iForm, "cstiCn1");
			$("#iForm").ajaxForm({
				type: 'POST',
				url: '/ncts/distrauma/risk2/svr/initialConsultProcess.do',
				dataType: "json",
				async: false,
				success: function(data) {
					if(data.success == "success"){
						if(! $.isNullStr(data.paramVO.cstiSeq)){
							$("input[name='procType']").val(baseInfo.updateKey);
							$("input[name='cstiSeq']").val(data.paramVO.cstiSeq);
							flag = true;
						}
					}
				}
	        });
	        $("#iForm").submit();
		}		
		
		return flag;
	}
	
	$.fn.evalBtnOnClickEvt = function(){
		$(this).on("click", function(){
			if($.isNullStr($("#registerSeq").val())){
				alert("경험자를 검색하시기 바랍니다.");
				return;
			}
			if(baseInfo.updateKey != $("input[name='procType']").val()){
				if(confirm("평가지는 상담지 등록후 진행이 가능합니다.\n저장하시겠습니까?")){
					if($.saveCstiProc()) $.evalPopupOpen($(this).prop("id"));
				}else{
					return;
				}
			} else {
				$.evalPopupOpen($(this).prop("id"));
			}
		})		
	}
	
	$.evalPopupOpen = function(id){
		if(id == "evalImport") {
			document.sForm.sGubun.value = "1";
			document.sForm.searchKeyword6.value = "<c:out value='${register.REGISTER_NM}'/>";
		}
		
		$.popAction.width = 1200;
		$.popAction.height = 700;
		$.popAction.target = id == "evalImport" ? "popup04" : "evlInsertPop";
		$.popAction.url = id == "evalImport" ? baseInfo.pop04 : baseInfo.evalInsertPop;
		$.popAction.form = document.sForm;
		$.popAction.init();
		
	}
	
	// 방법-전화(핫라인) / 경험자 구분-피해자-유(중상,경상)
	$.fn.checkboxControlOnChangeEvt = function(){
		$(this).on("change", function(){
			var $this = $(this);
			var $radioCheck = $this.closest("td").find(".radioCheck");
			if($this.hasClass("checkOpen")) {
				$radioCheck.prop("disabled", false);
			} else {
				$radioCheck.prop("checked", false);
				$radioCheck.prop("disabled", true);
			}
		})
	}
	
	$.fn.textControlOnChangeEvt = function(){
		$(this).on("change", function(){
			var $this = $(this);
			var $td = $this.closest("td");
			var type = $this.prop("type");
			var name = $this.prop("name");
			
			if(type == "select-one") $this = $this.find("option:checked");
			
			if(name == "supportAgency") {
				$td = $this.closest("label").next("label");
				$td.find(".radioInput").prop("readonly", false);
				$(".supportAgencyDetail").not($td.find(".radioInput")).prop("readonly", true);
				$(".supportAgencyDetail").not($td.find(".radioInput")).val("");
			} else if(name == "cstiResult") {
				$this.closest("div").find(".radioInput").prop("readonly", false);
				$(".cstiResultDetail").not($this.closest("div").find(".radioInput")).prop("readonly", true);
				$(".cstiResultDetail").not($this.closest("div").find(".radioInput")).val("");
			} else {
				if($this.hasClass("open") && $this.is(":checked")) $td.find(".radioInput").prop("readonly", false);
				else {
					$td.find(".radioInput").prop("readonly", true);
					$td.find(".radioInput").val("");
				}
			}
		})
	}
	
	$.fn.newUnknownOnChangeEvt = function(){
		$(this).on("change", function(){
			var $this = $(this);
			var $target = $this.closest("th").next(".newUnknownTarget");
			//var $td = $this.closest("th").next("td");
			
			if($this.is(":checked")) {
				$target.find("input[type='radio']").prop("disabled", true);
				$target.find("input[type='radio']").prop("checked", false);
				$target.find("input[type='checkbox']").prop("disabled", true);
				$target.find("input[type='checkbox']").prop("checked", false);
				$target.find("input[type='text']").prop("readonly", true);
				$target.find("input[type='text']").val("");
				$target.find("select").prop("disabled", true);
			} else {
				$target.find("input[type='radio']").prop("disabled", false);
				$target.find("input[type='checkbox']").prop("disabled", false);
				$target.find("input[type='text']").not(".radioInput").prop("readonly", false);
				$target.find("select").prop("disabled", false);
			}
		})
	}
	
	$.fn.registerRelOnChangeEvt = function(){
		$(this).on("change", function(){
			var $this = $(this);
			var $tr = $this.closest("tr");
			var rowspan = $this.closest("td").prop("rowspan");
			
			for(var i=0; i<rowspan; i++) {
				if(i != 0) $tr = $tr.next("tr"); 
				var $radio = $tr.find("input[type='radio']");
				var $checkbox = $tr.find("input[type='checkbox']");
				var $text = $tr.find("input[type='text']");
				var $select = $tr.find("select");
				
				if($this.is(":checked")) {
					$radio.not(".radioCheck").prop("disabled", false);
					$checkbox.prop("disabled", false);
					$text.not(".radioInput").prop("readonly", false);
					$select.prop("disabled", false);
				} else {
					$radio.prop("disabled", true);
					$radio.prop("checked", false);
					$checkbox.not(".mainRadio").prop("disabled", true);
					$checkbox.not(".mainRadio").prop("checked", false);
					$text.prop("readonly", true);
					$text.val("");
					$select.prop("disabled", true);
					$select.val("");
				}
			}
		})
	}
	
	$.fn.selectOpenOnChangeEvt = function(){
		$(this).on("change", function(){
			var $this = $(this);
			
			if($this.is(":checked")) {
				$this.closest("label").next(".radioSelect").css("display", "block");
			} else {
				$this.closest("label").next(".radioSelect").find("select").val("");
				$this.closest("label").next(".radioSelect").next("label").find(".radioInput").val("");
				$this.closest("label").next(".radioSelect").next("label").find(".radioInput").prop("readonly", true);
				$this.closest("label").next(".radioSelect").css("display", "none");
			}
		})
	}
	
	$.formSetting = function(){
		var $newUnknown = $(".newUnknown");
		var $mainRadio = $(".mainRadio");
		
		$newUnknown.each(function(){
			var $this = $(this);
			var $td = $this.closest("th").next(".newUnknownTarget");
			
			if($this.is(":checked")) {
				$td.find("input[type='radio']").prop("disabled", true);
				$td.find("input[type='text']").prop("readonly", true);
			} 
		})
		
		$mainRadio.each(function(){
			var $this = $(this);
			var $tr = $this.closest("tr");
			var rowspan = $this.closest("td").prop("rowspan");
			
			for(var i=0; i<rowspan; i++) {
				if(i != 0) $tr = $tr.next("tr"); 
				var $radio = $tr.find("input[type='radio']");
				var $checkbox = $tr.find("input[type='checkbox']");
				var $text = $tr.find("input[type='text']");
				var $select = $tr.find("select");
				
				if($this.is(":checked")) {
					$radio.not(".radioCheck, .notRadio").prop("disabled", false);
					$checkbox.not(".mainRadio").prop("disabled", false);
					$text.not(".radioInput, .notText").prop("readonly", false);
					$select.prop("disabled", false);
				} else {
					$radio.prop("disabled", true);
					$radio.prop("checked", false);
					$checkbox.not(".mainRadio").prop("disabled", true);
					$checkbox.not(".mainRadio").prop("checked", false);
					$text.prop("readonly", true);
					$select.prop("disabled", true);
				}
			}
		})
	}
	
	$.fn.onlyNumber2 = function(max){
		var _this = $(this);
		_this.css("IME-MODE","disabled");
		_this.attr("maxlength", max == undefined ? 1 : max );
		_this.on("keydown", function(event){
			if (window.event) // IE코드
		        var code = window.event.keyCode;
		    else // 타브라우저
		        var code = event.which;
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
		}).on("keyup focusout", function(event){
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
				
				$this.val($this.val().replace(/[^0-9]/g,""));
				/* if(code == 229){
			    	$(this).val("");
			    	alert("한글 입력은 불가능합니다.")
				} */
				
				return false;
			}
		})
	}	
	
	$.popCstiSeqChange = function(obj){
		$("#cstiSeq").val(obj.cstiSeq);
		 $.ajax({
			type: 'POST',
			url: "/ncts/distrauma/risk2/svr/selectAllCstiDetail.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			async: false,
			success: function(data) {
				if(data.success == "success"){
					$(".loadvalue").loadvalueOnClickEvt();
					$("input:radio[name='cstiCl']:radio[value='"+data.rs.CSTI_CL+"']").prop('checked', true);
					$("input:radio[name='offerType']:radio[value='"+data.rs.OFFER_TYPE+"']").prop('checked', true);
					$("input[name='offerTypeDetail']").val(data.rs.OFFER_TYPE_DETAIL);
					$("input[name='offerHp']").val(data.rs.OFFER_HP);
					$("input:radio[name='reqestCours']:radio[value='"+data.rs.REQEST_COURS+"']").prop('checked', true);
					if(data.rs.FAM_UNKNOWN == 'Y'){$("input[name='famUnknown']").prop("checked",true);} 
					$("input[name='familyType']").val(data.rs.FAMILY_TYPE).prop("selected",true);
					$("input[name='familyTypeDetail']").val(data.rs.FAMILY_TYPE_DETAIL);
				    if(data.rs.PAST_CRDT_UNKNOWN == 'Y'){$("input[name='pastCrdtUnknown']").prop("checked",true);}
				    $("input:radio[name='pastCrdtAt']:radio[value='"+data.rs.PAST_CRDT_AT+"']").prop('checked', true);
				    $("input[name='pastCrdtDetail']").val(data.rs.PAST_CRDT_DETAIL);
				    $("input:radio[name='afterDistReac']:radio[value='"+data.rs.AFTER_DIST_REAC+"']").prop('checked', true);
				    if(data.rs.MEMTAL_AT1 == 'Y'){$("input[name='memtalAt1']").prop("checked",true);}
				    if(data.rs.MEMTAL_AT2 == 'Y'){$("input[name='memtalAt2']").prop("checked",true);}
				    if(data.rs.MEMTAL_AT3 == 'Y'){$("input[name='memtalAt3']").prop("checked",true);}
				    if(data.rs.MEMTAL_AT4 == 'Y'){$("input[name='memtalAt4']").prop("checked",true);}
				    if(data.rs.MEMTAL_AT5 == 'Y'){$("input[name='memtalAt5']").prop("checked",true);}
				    if(data.rs.MEMTAL_AT6 == 'Y'){$("input[name='memtalAt6']").prop("checked",true);}
				    if(data.rs.MEMTAL_AT7 == 'Y'){$("input[name='memtalAt7']").prop("checked",true);}
				    if(data.rs.MEMTAL_AT8 == 'Y'){$("input[name='memtalAt8']").prop("checked",true);}
				    if(data.rs.MEMTAL_AT9 == 'Y'){$("input[name='memtalAt9']").prop("checked",true);}
				    $("input[name='memtalSeverity1']").val(data.rs.MEMTAL_SEVERITY1).prop("selected",true);
				    $("input[name='memtalSeverity2']").val(data.rs.MEMTAL_SEVERITY2).prop("selected",true);
				    $("input[name='memtalSeverity3']").val(data.rs.MEMTAL_SEVERITY3).prop("selected",true);
				    $("input[name='memtalSeverity4']").val(data.rs.MEMTAL_SEVERITY4).prop("selected",true);
				    $("input[name='memtalSeverity5']").val(data.rs.MEMTAL_SEVERITY5).prop("selected",true);
				    $("input[name='memtalSeverity6']").val(data.rs.MEMTAL_SEVERITY6).prop("selected",true);
				    $("input[name='memtalSeverity7']").val(data.rs.MEMTAL_SEVERITY7).prop("selected",true);
				    $("input[name='memtalSeverity8']").val(data.rs.MEMTAL_SEVERITY8).prop("selected",true);
				    $("input[name='memtalSeverity9']").val(data.rs.MEMTAL_SEVERITY9).prop("selected",true);
				     if(data.rs.EMOTIONAL_AT1 == 'Y'){$("input[name='emotionalAt1']").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT2 == 'Y'){$("input[name='emotionalAt2']").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT3 == 'Y'){$("input[name='emotionalAt3']").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT4 == 'Y'){$("input[name='emotionalAt4']").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT5 == 'Y'){$("input[name='emotionalAt5']").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT6 == 'Y'){$("input[name='emotionalAt6]").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT7 == 'Y'){$("input[name='emotionalAt7']").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT8 == 'Y'){$("input[name='emotionalAt8']").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT9 == 'Y'){$("input[name='emotionalAt9']").prop("checked",true);}
				     if(data.rs.EMOTIONAL_AT10 == 'Y'){$("input[name='emotionalAt10']").prop("checked",true);}
				     $("input[name='emotionalSeverity1']").val(data.rs.EMOTIONAL_SEVERITY1).prop("selected",true);
				     $("input[name='emotionalSeverity2']").val(data.rs.EMOTIONAL_SEVERITY2).prop("selected",true);
				     $("input[name='emotionalSeverity3']").val(data.rs.EMOTIONAL_SEVERITY3).prop("selected",true);
				     $("input[name='emotionalSeverity4']").val(data.rs.EMOTIONAL_SEVERITY4).prop("selected",true);
				     $("input[name='emotionalSeverity5']").val(data.rs.EMOTIONAL_SEVERITY5).prop("selected",true);
				     $("input[name='emotionalSeverity6']").val(data.rs.EMOTIONAL_SEVERITY6).prop("selected",true);
				     $("input[name='emotionalSeverity7']").val(data.rs.EMOTIONAL_SEVERITY7).prop("selected",true);
				     $("input[name='emotionalSeverity8']").val(data.rs.EMOTIONAL_SEVERITY8).prop("selected",true);
				     $("input[name='emotionalSeverity9']").val(data.rs.EMOTIONAL_SEVERITY9).prop("selected",true);
				     $("input[name='emotionalSeverity10']").val(data.rs.EMOTIONAL_SEVERITY10).prop("selected",true);
				     if(data.rs.PHYSICAL_AT1 == 'Y'){$("input[name='physicalAt1']").prop("checked",true);}
				     if(data.rs.PHYSICAL_AT2 == 'Y'){$("input[name='physicalAt2']").prop("checked",true);}
				     if(data.rs.PHYSICAL_AT3 == 'Y'){$("input[name='physicalAt3']").prop("checked",true);}
				     if(data.rs.PHYSICAL_AT4 == 'Y'){$("input[name='physicalAt4']").prop("checked",true);}
				     if(data.rs.PHYSICAL_AT5 == 'Y'){$("input[name='physicalAt5']").prop("checked",true);}
				     if(data.rs.PHYSICAL_AT6 == 'Y'){$("input[name='physicalAt6']").prop("checked",true);}
				     if(data.rs.PHYSICAL_AT7 == 'Y'){$("input[name='physicalAt7']").prop("checked",true);}
				     if(data.rs.PHYSICAL_AT8 == 'Y'){$("input[name='physicalAt8']").prop("checked",true);}
				     if(data.rs.PHYSICAL_AT9 == 'Y'){$("input[name='physicalAt9']").prop("checked",true);}
				     $("input[name='physicalSeverity1']").val(data.rs.PHYSICAL_SEVERITY1).prop("selected",true);
				     $("input[name='physicalSeverity2']").val(data.rs.PHYSICAL_SEVERITY2).prop("selected",true);
				     $("input[name='physicalSeverity3']").val(data.rs.PHYSICAL_SEVERITY3).prop("selected",true);
				     $("input[name='physicalSeverity4']").val(data.rs.PHYSICAL_SEVERITY4).prop("selected",true);
				     $("input[name='physicalSeverity5']").val(data.rs.PHYSICAL_SEVERITY5).prop("selected",true);
				     $("input[name='physicalSeverity6']").val(data.rs.PHYSICAL_SEVERITY6).prop("selected",true);
				     $("input[name='physicalSeverity7']").val(data.rs.PHYSICAL_SEVERITY7).prop("selected",true);
				     $("input[name='physicalSeverity8']").val(data.rs.PHYSICAL_SEVERITY8).prop("selected",true);
				     $("input[name='physicalSeverity9']").val(data.rs.PHYSICAL_SEVERITY9).prop("selected",true);
				     if(data.rs.COGNITIVE_AT1 == 'Y'){$("input[name='cognitiveAt1']").prop("checked",true);}
				     if(data.rs.COGNITIVE_AT2 == 'Y'){$("input[name='cognitiveAt2']").prop("checked",true);}
				     if(data.rs.COGNITIVE_AT3 == 'Y'){$("input[name='cognitiveAt3']").prop("checked",true);}
				     if(data.rs.COGNITIVE_AT4 == 'Y'){$("input[name='cognitiveAt4']").prop("checked",true);}
				     if(data.rs.COGNITIVE_AT5 == 'Y'){$("input[name='cognitiveAt5']").prop("checked",true);}
				     if(data.rs.COGNITIVE_AT6 == 'Y'){$("input[name='cognitiveAt6']").prop("checked",true);}
				     if(data.rs.COGNITIVE_AT7 == 'Y'){$("input[name='cognitiveAt7']").prop("checked",true);}
				     $("input[name='cognitiveSeverity1']").val(data.rs.COGNITIVE_SEVERITY1).prop("selected",true);
				     $("input[name='cognitiveSeverity2']").val(data.rs.COGNITIVE_SEVERITY2).prop("selected",true);
				     $("input[name='cognitiveSeverity3']").val(data.rs.COGNITIVE_SEVERITY3).prop("selected",true);
				     $("input[name='cognitiveSeverity4']").val(data.rs.COGNITIVE_SEVERITY4).prop("selected",true);
				     $("input[name='cognitiveSeverity5']").val(data.rs.COGNITIVE_SEVERITY5).prop("selected",true);
				     $("input[name='cognitiveSeverity6']").val(data.rs.COGNITIVE_SEVERITY6).prop("selected",true);
				     $("input[name='cognitiveSeverity7']").val(data.rs.COGNITIVE_SEVERITY7).prop("selected",true); 
				     $("input:radio[name='vas']:radio[value='"+data.rs.VAS+"']").prop("checked", true);
				     if(data.rs.SUPPORT_UNKNOWN == 'Y'){$("input[name='supportUnknown']").prop("checked",true);}
				     if(data.rs.SUPPORT_TYPE == 'Y'){$("input[name='supportType]']").prop("checked",true);}
				     $("input[name='supportExper']").val(data.rs.SUPPORT_EXPER);
				     if(data.rs.HISTORY_AT1 == 'Y'){$("input[name='historyAt1']").prop("checked",true);}  
				     if(data.rs.HISTORY_AT2 == 'Y'){$("input[name='historyAt2']").prop("checked",true);}
				     if(data.rs.HISTORY_AT3 == 'Y'){$("input[name='historyAt3']").prop("checked",true);}
				     if(data.rs.HISTORY_AT4 == 'Y'){$("input[name='historyAt4']").prop("checked",true);}
				     if(data.rs.HISTORY_AT5 == 'Y'){$("input[name='historyAt5']").prop("checked",true);}
				     if(data.rs.HISTORY_AT6 == 'Y'){$("input[name='historyAt6']").prop("checked",true);}
				     if(data.rs.HISTORY_AT7 == 'Y'){$("input[name='historyAt7']").prop("checked",true);}
				     $("input[name='diseaseNm1']").val(data.rs.DISEASE_NM1);
				     $("input[name='diseaseNm2']").val(data.rs.DISEASE_NM2);
				     $("input[name='diseaseNm3']").val(data.rs.DISEASE_NM3);
				     $("input:radio[name='medicationAt1']:radio[value='"+data.rs.MEDICATION_AT1+"']").prop('checked', true);
				     $("input:radio[name='medicationAt2']:radio[value='"+data.rs.MEDICATION_AT2+"']").prop('checked', true);
				     $("input:radio[name='medicationAt3']:radio[value='"+data.rs.MEDICATION_AT3+"']").prop('checked', true);
				     $("input:radio[name='treatmentAt1']:radio[value='"+data.rs.TREATMENT_AT1+"']").prop('checked', true);
				     $("input:radio[name='treatmentAt2']:radio[value='"+data.rs.TREATMENT_AT2+"']").prop('checked', true);
				     $("input:radio[name='treatmentAt3']:radio[value='"+data.rs.TREATMENT_AT3+"']").prop('checked', true);
				     if(data.rs.STRESS1  == 'Y'){$("input[name='stress1']").prop("checked",true);}
				     if(data.rs.STRESS2  == 'Y'){$("input[name='stress2']").prop("checked",true);}
				     if(data.rs.STRESS3  == 'Y'){$("input[name='stress3']").prop("checked",true);}
				     if(data.rs.STRESS4  == 'Y'){$("input[name='stress4']").prop("checked",true);}
				     if(data.rs.STRESS5  == 'Y'){$("input[name='stress5']").prop("checked",true);}
				     if(data.rs.STRESS6  == 'Y'){$("input[name='stress6']").prop("checked",true);}
				     if(data.rs.STRESS7  == 'Y'){$("input[name='stress7']").prop("checked",true);}
				     if(data.rs.STRESS8  == 'Y'){$("input[name='stress8']").prop("checked",true);}
				     if(data.rs.STRESS9  == 'Y'){$("input[name='stress9']").prop("checked",true);}
				     if(data.rs.STRESS10 == 'Y'){$("input[name='stress10']").prop("checked",true);}
				     if(data.rs.STRESS11 == 'Y'){$("input[name='stress11']").prop("checked",true);}
				     if(data.rs.STRESS12 == 'Y'){$("input[name='stress12']").prop("checked",true);}
				     $("input[name='stress10Detail']").val(data.rs.STRESS10_DETAIL);
				     $("#p4").val(data.rs.P4).prop("selected",true);
				     $("input[name='pcPtsd']").val(data.rs.PC_PTSD);
				     $("#evalRs02").val(data.rs.PC_PTSD).prop("selected",true);
				     $("input[name='phq9']").val(data.rs.PHQ_9);
				     $("#evalRs03").val(data.rs.PHQ_9).prop("selected",true);
				     $("input[name='gad7']").val(data.rs.GAD_7);
				     $("#evalRs04").val(data.rs.GAD_7).prop("selected",true);
				     $("input[name='phq15']").val(data.rs.PHQ_15);
				     $("#evalRs05").val(data.rs.PHQ_15).prop("selected",true);
				     $("#psyHistory").val(data.rs.PSY_HISTORY).prop("selected",true);
				     $("#pastTraExper").val(data.rs.PAST_TRA_EXPER).prop("selected",true);
				     $("#stress").val(data.rs.STRESS).prop("selected",true);
				     $("#supportVulner").val(data.rs.SUPPORT_VULNER).prop("selected",true);
				     $("input:radio[name='inspecResult']:radio[value='"+data.rs.INSPEC_RESULT+"']").prop('checked', true);
				     $("input:radio[name='cgiS']:radio[value='"+data.rs.CGI_S+"']").prop('checked', true);
				     if(data.rs.SUPPORT_AT1 == 'Y'){$("input[name='supportAt1']").prop("checked",true);}
				     if(data.rs.SUPPORT_AT2 == 'Y'){$("input[name='supportAt2']").prop("checked",true);}
				     if(data.rs.SUPPORT_AT3 == 'Y'){$("input[name='supportAt3']").prop("checked",true);}
				     if(data.rs.SUPPORT_AT4 == 'Y'){$("input[name='supportAt4']").prop("checked",true);}
				     if(data.rs.SUPPORT_PROV1 == 'Y'){$("input[name='supportProv1']").prop("checked",true);}
				     if(data.rs.SUPPORT_PROV2 == 'Y'){$("input[name='supportProv2']").prop("checked",true);}
				     if(data.rs.SUPPORT_PROV3 == 'Y'){$("input[name='supportProv3']").prop("checked",true);}
				     if(data.rs.SUPPORT_PROV4 == 'Y'){$("input[name='supportProv4']").prop("checked",true);}
				     $("input[name='supportConn3']").val(data.rs.SUPPORT_CONN3).prop("selected",true);
				     $("input[name='supportConn4']").val(data.rs.SUPPORT_CONN4).prop("selected",true);
				}
			}
		}) 
	}
	
	$.fn.loadvalueOnClickEvt = function(){
		var _this = $(this);
			var $this = $(this);
			var checked = $this.is(":checked");
			var type = $this.attr("type");
			var target;
			if(type=='text'){
				$this.val("")
			}else if(type=='checkbox'){
				$this.prop("checked",false);
			}else if(type=='radio'){
				$this.prop("checked",false);
			}else{
				$this.prop("selected",false);
			}
	}
	
	$.initView = function(){
		$(".noticeBtn").noticeBtnBtnOnClickEvt();
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		var distDate = $("#distDate").val();
		 var cstiDe = $(".cstiDe").val();
		$(".onlyNum").onlyNumber2(2);
		$("#listBtn").goBackList($.searchAction);
		$.onClickTableTr();
		$.setValidation();
		$.cstiResultSettings();
		
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").saveBtnOnClickEvt();	
		$("#importBtn").importBtnOnClickEvt();	
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$("#registerSearchBtn").registerSearchBtnOnClickEvt();	
		//$(".cstiResult").cstiResultOnChangeEvt();
		/* $(".evalStartBtn").evalStartBtnOnClickEvt();
		$("#evalStartBtn").evalStartBtnEvt(); */
		$(".riskSum").riskSumOnChangeEvt();		
		$("#cgisNone").click(function(){if( $(this).is(":checked") ) $("#cgiS").val(0);})
		$(".evalSum").evalSumOnChangeEvt();

		$("#residenceType").change(function(){
			if( $(this).val() == '01') $("#residence2").val($("#residence1").val());
		});
		
		$("[name='cstiResult']").on("change", function(){
			var checkval = $("[name='cstiResult']:checked").val();
			if(checkval == '01'){
				$(".cstiResult01").prop("disabled", false);
				$("#cstiResult1Text").val("");
				$("#cstiResult1Text").prop("disabled",true);
				$("#cstiResult2Text").val("");
				$("#cstiResult2Text").prop("disabled",true);
				$("[name='cstiResultDetail']").attr("disabled",true);
			}else if(checkval == '99'){
				$("#cstiResult1Text").val("");
				$("#cstiResult1Text").prop("disabled",true);
				$("#cstiResult2Text").val("");
				$("#cstiResult2Text").prop("disabled",true);
				$(".cstiResult01").prop("checked", false).prop("disabled", true);
				$("[name='cstiResultDetail']").attr("disabled",false);
			}else {
				$("#cstiResult1Text").val("");
				$("#cstiResult1Text").prop("disabled",true);
				$("#cstiResult2Text").val("");
				$("#cstiResult2Text").prop("disabled",true);
				$(".cstiResult01").prop("checked", false).prop("disabled", true);
				$("[name='cstiResultDetail']").attr("disabled",true);
			}
		})
		
		$("[name='cstiResult01']").on("change", function(){
			var checkval = $("[name='cstiResult01']:checked").val();
			if(checkval == 1){
				$("#cstiResult2Text").val("");
				$("#cstiResult2Text").prop("disabled",true);
				$("#cstiResult1Text").prop("disabled",false);
				$("[name='cstiResultDetail']").attr("disabled",true);
			}else if(checkval == 2){
				$("#cstiResult1Text").val("");
				$("#cstiResult1Text").prop("disabled",true);
				$("#cstiResult2Text").prop("disabled",false);
				$("[name='cstiResultDetail']").attr("disabled",true);
			}
		})

		$(".unknown").unKnownOnClickEvt();
		$(".stressUnknown, .historyUnknown, .defaultStressUnknown").stressUnKnownOnClickEvt();
		$.stressUnKnownOnSetting();
		
		$(".resetAfter").on("change",function(){
			if($(this).val()>="1") $("input[name='afterDistReac']").prop("checked",false);
		});
		
		$("#manualBtn").click(function(){
			location.href = "/downLoad.do?path=file/&fileName=경과기록지(입력안내).pdf";
		})
		
		$.loadCnncEvlResult();
		
		$(".deDel").click(function(){
			var $this = $(this);
			if(!$this.is(":checked")){
				$this.closest("div").find("input[type='text']").val("");
				$this.closest("div").find("input[type='hidden']").val("");
			}
		})
		
		$("input[name='continuAt']").on("change", function(){
			if($(this).val() == "Y"){
				$(".continuAtY").prop("disabled", false);
				$("input[name='cstiResult'][value='0']").prop("checked", true);
				$(".continuAtN").prop("checked", false).prop("disabled", true);
				$(".cstiResultDetail01").val("").prop("disabled", true);
				$(".cstiResultDetail02").val("").prop("disabled", true);
				$(".cstiResultDetail").val("").prop("disabled", true);
				return;
			}else{
				var checkval = $("input[name='cgiS']:checked").val();
				$(".continuAtN").prop("disabled", false);
				$("input[name='cstiResult'][value='03']").prop("checked", true);
				$("input[name='continuType']").prop("checked", false);
				$("#continuTypeDetail").val("");
				$("input[name='mntrngAt']").prop("disabled", false);
				$("#continuDe").val("");
				$("input[name='continuDe']").val("");
				$("input[name='continuDeDetail']").val("");
				if(checkval > 3){
					$("input[name='cstiResult'][value='03']").prop("checked", false);
					$("input[name='cstiResult'][value='03']").prop("disabled", true);
				}
			}
		})
		
		$("input[name='cognitiveAt1']:checked").each(function(index, item){
			$(".sucideY").prop('disabled',false);
		      });
			$("input[name='cognitiveAt1']:not(:checked)").each(function(index, item){
				$(".sucideY").prop("checked", false); 
				$(".sucideY").prop('disabled',true);
		      });
		
		$("input[name='cognitiveAt1']").on("change", function(){
			$("[name='cognitiveAt1']:checked").each(function(index, item){
				$(".sucideY").prop('disabled',false);
				$(".sucideY").prop("checked", false); 
		      });
			$("[name='cognitiveAt1']:not(:checked)").each(function(index, item){
				$(".sucideY").prop("checked", false); 
				$(".sucideY").prop('disabled',true);
		      });
		})
		
		$("[name='continuType']").on("change", function(){
			var checkval = $("[name='continuAt']:checked").val();
			if($.isNullStr(checkval)){
				alert("지속상담동의 여부를 체크하시기 바랍니다.");
				$("[name='continuType']").prop("checked", false);
				return false;
			}else if(checkval == "N"){
				alert("지속상담동의여부가 [아니오] 입니다.");
				$("[name='continuType']").prop("checked", false);
				return false;
			}
			
		})
		
		$("input[name='cgiS']").on("change", function(){
			var checkval = $("input[name='cgiS']:checked").val();
			if(checkval <= 3){
				$("input[name='cstiResult'][value='03']").prop("disabled", false);
				return false;
			}else if(checkval > 3){
				$("[name='cstiResult'][value='03']").prop("checked", false); 
				$("[name='cstiResult'][value='03']").prop("disabled", true); 
				return false;
			}
		})
		
		
		$("#telUpdateBtn").on("click", function(){
			if($.isNullStr($("[name=registerTel1]").val())){
				alert("전화번호를 입력하시기 바랍니다.");
				$("[name=registerTel1]").focus();
				return false;
			}
			
			if($.isNullStr($("[name=registerHp1]").val())){
				alert("휴대폰번호를 입력하시기 바랍니다.");
				$("[name=registerHp1]").focus();
				return false;
			}
			
			if(!confirm("연락처를 수정하시겠습니까?")) return false;
			
			
			$.ajax({
				type: 'POST',
				url: "/ncts/distrauma/risk2/spt/msfrtnRegisterProcess.do",
				data: {
					"registerList[0].registerType1"  : "Y",
					"registerSeq" : $("[name=registerSeq]").val(),
					"registerList[0].registerTel1" : $("[name=registerTel1]").val(),
					"registerList[0].registerHp1" : $("[name=registerHp1]").val(),
					"${_csrf.parameterName}" : "${_csrf.token}",
					procType : baseInfo.updateKey
				},
				dataType: "json",
				async : false,
				success: function(data) {
					alert(data.msg);
					if(data.success == "success"){
					}
				}
			})
		})
		
		$(".counsultingType, .registerRel1InjAt, .registerRel14InjAt").checkboxControlOnChangeEvt();
		$(".textControl input, .textControl select").not(".textControl input[type='text']").textControlOnChangeEvt();
		$(".newUnknown").newUnknownOnChangeEvt();
		$(".mainRadio").registerRelOnChangeEvt();
		$(".selectOpen").selectOpenOnChangeEvt();
		$.formSetting();
		$("#p4").p4OnChangeEvt();
		$(".evalBtn").evalBtnOnClickEvt();		
		
		$(".afterR:checked").each(function(index, item){
			 var checkVal = $(item).val();
			 $(item).parent().parent().next("td").find("select").prop('disabled',false);
	      });
		 $(".afterR:not(:checked)").each(function(index, item){
			 var checkVal = $(item).val();
			 $(item).parent().parent().next("td").find("select").prop('disabled',true);
	      });
		
			 $(".afterR").on("change", function(){
				 $(".afterR:checked").each(function(index, item){
					 var checkVal = $(item).val();
					 $(item).parent().parent().next("td").find("select").prop('disabled',false);
			      });
				 $(".afterR:not(:checked)").each(function(index, item){
					 var checkVal = $(item).val();
					 $(item).parent().parent().next("td").find("select").val(0);
					 $(item).parent().parent().next("td").find("select").prop('disabled',true);
			      });
			}) 
	}
	
	$.initView(); 
	
})
function jusoCallBack(addrInfo){
	var $target = $("."+addrClass).closest("tr").next().find(".addrTxt");
	$target.val(addrInfo.roadAddrPart1+" "+addrInfo.roadAddrPart2+" "+addrInfo.addrDetail+" "+addrInfo.zipNo);
}
function valueChange() {
	var distDate = $("#distDate").val();
	var cstiDe2 = $(".cstiDe2").val();
	if(distDate > cstiDe2){
		alert("시작일시가 재난발생일시 보다 이전입니다.");
		$(".cstiDe").val('');
		$("#cstiDe").val('');
	}
}
$(function(){
	var listtable = document.querySelector(".listtable");
	if(listtable){
		$(listtable).find("tbody tr:first").click();
	}	
})

$(".table-bordered tbody tr.edge").last().addClass("last-child");
</script>

		
<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />

<form name="popForm" method="post"  class="smart-form"  >
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	<input type="hidden"  name="cstiSeq" value="<c:out value='${result.CSTI_SEQ }'/>"/>
	<input type="hidden"  name="cstiType" value="P"/>
	<input type="hidden"  name="distSeq" value="<c:out value='${param.distSeq}'/>"/>
	<input type="hidden"  id="resultSeq"  name="resultSeq" value="<c:out value='${result.RESULT_SEQ}'/>"/>
	<input type="hidden"  name="registerSeq" value="<c:out value='${register.REGISTER_SEQ }'/>" />
	<input type="hidden"  name="registerNo" value="<c:out value='${register.REGISTER_NO }'/>" />
</form>
<!-- MAIN CONTENT -->
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
                <input type="hidden" name="distPageType" value="B">
				<input type="hidden" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>">
				<input type="hidden" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>">
				<input type="hidden" name="searchKeyword2" value="<c:out value='${param.searchKeyword2}'/>">
				<input type="hidden" name="searchCondition2" value="<c:out value='${param.searchCondition2}'/>">
				<input type="hidden" id="cstiSeq" name="cstiSeq" value="<c:out value='${param.cstiSeq}'/>">
				<input type="hidden" name="cstiType" value="P">
				<input type="hidden" name="se" value="<c:out value='${param.se}'/>">
				<input type="hidden" id="distSeq" name="distSeq" value="<c:out value='${param.distSeq}'/>">
				
				<input type="hidden" id="seSeq" name="seSeq" value="${param.seSeq}'/>">
				<input type="hidden" id="registerSeq" name="registerSeq" value="<c:out value='${param.registerSeq}'/>">
				<input type="hidden" id="registerNo" name="registerNo" value="<c:out value='${register.REGISTER_NO }'/>" />
				<input type="hidden" id="infectious" name="infectious" value="<c:out value='${param.infectious}'/>">
				
				<input type="hidden" id="sGubun" name="sGubun" value="">
				<input type="hidden" name="importSn" value=""/>
				<input type="hidden" name="researchRegistSeq" value=""/>
				<input type="hidden" name="researchRegistSet" value=""/>
				<input type="hidden" name="respondSeq" value=""/>
				<input type="hidden" id="tempSeq" name="tempSeq" value="<c:out value='${tempSeq }'/>">
				<input type="hidden" id="searchKeyword6" name="searchKeyword6" value="">
				<input type="hidden" name="centerCd" value="<c:out value='${register.CENTER_CD }'/>">
				
				<div class="fL wp50">
					<ul class="searchAreaBox">
					</ul>
				</div>
				<div class="fR wp30">
					<ul class="searchAreaBox fR">
						<li><button class="btn btn-warning ml2" type="button" id="importBtn"><i class="fa fa-edit" title="저장"></i>상담기록 불러오기</button></li>	
						<li><button class="btn btn-primary ml2" type="button" id="saveBtn"><i class="fa fa-edit" title="저장"></i> 저장</button></li>
						<li><button class="btn btn-primary ml2" type="button" id="listBtn"><i class="fa fa-edit" title="목록"></i>목록으로</button></li>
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
				<article class="col-md-12 col-lg-12">
					<form name="iForm" id="iForm" method="post" class="smart-form" enctype="multipart/form-data">
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
						<input type="hidden" name="distSeq" value="<c:out value='${param.searchCondition1}'/>">
						<input type="hidden" name="cstiSeq" value="<c:out value='${result.CSTI_SEQ}'/>">
						<input type="hidden" name="cstiType" value="P">
						<input type="hidden" name="cstiCn1Snapshot" value="">
						<input type="hidden"  name="cstiProgress" value="<c:out value='${register.CSTI_PROGRESS }'/>" />
						<input type="hidden" name="registerSeq" value="<c:out value='${register.REGISTER_SEQ}'/>">
						<input type="hidden"  name="registerNo" value="<c:out value='${register.REGISTER_NO }'/>" />
						<input type="hidden"  name="cnsltntType" value="<c:out value='${register.USER_QUALF_CODE }'/>" />
						<input type="hidden" id="distDate" name="distDate" value="<c:out value='${dist.DIST_DATE }'/>" >
						<input type="hidden" class="cstiDe2" id="cstiDe2" name="cstiDe2" value="" onchange="valueChange()">
						<input type="hidden" name="cnncSeq" value="">
						
						<table class="table table-bordered tb_type03" style="width: 100%;table-layout: fixed;">
							<colgroup>
								<col style="width: 8%;">
								<col style="width: 6%;">
								<col style="width: 4%;">
								<col style="width: 6%;">
								<col style="width: 4%;">
								<col style="width: 6%;">
								<col style="width: 4%;">
								<col style="width: 6%;">
								<col style="width: 4%;">
								<col style="width: 6%;">
								<col style="width: 6%;">
								<col style="width: 6%;">
								<col style="width: 6%;">
								<col style="width: 4%;">
								<col style="width: 6%;">
								<col style="width: 6%;">
								<col style="width: 2%;">
								<col style="width: 4%;">
								<col style="width: 2%;">
								<col style="width: 4%;">
							</colgroup>
							<tbody>
								<tr class="edge first-child">
									<th>*일시</th>
									<td colspan="8">
										<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
											<input type="text" class="date inputcal tt" id="cstiDe" name="cstiDe" value="<c:out value='${result.CSTI_DE}'/>">
										</label>
										<label class="input w40 col">
											<input type="text" id="cstiBeginTimeHour" name="cstiBeginTimeHour" value="<c:out value='${result.CSTI_BEGIN_TIME_HOUR }'/>" class="onlyNum hh" maxlength="2">
										</label>
										<span class="col ml5 mr5 mt7">:</span>
										<label class="input w40 col">
											<input type="text" id="cstiBeginTimeMin" name="cstiBeginTimeMin" value="<c:out value='${result.CSTI_BEGIN_TIME_MIN}'/>" class="onlyNum mm" maxlength="2">
										</label>
										<span class="col ml10 mr10 mt7">~</span>
										<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
											<input type="text" class="date inputcal tt" id="cstiEndDe" name="cstiEndDe" value="<c:out value='${result.CSTI_END_DE}'/>">
										</label>
										<label class="input w40 col">
											<input type="text" id="cstiEndTimeHour" name="cstiEndTimeHour" value="<c:out value='${result.CSTI_END_TIME_HOUR }'/>" class="onlyNum hh" maxlength="2">
										</label>
										<span class="col ml5 mr5 mt7">:</span>
										<label class="input w40 col">
											<input type="text" id="cstiEndTimeMin" name="cstiEndTimeMin" value="<c:out value='${result.CSTI_END_TIME_MIN }'/>" class="onlyNum mm" maxlength="2">
										</label>
										<div class="inline-group">
											<label class="checkbox ml5 mr0">
												<input type="checkbox" name="cstiAbsence" value="Y" <c:out value="${result.CSTI_ABSENCE eq 'Y' ? 'checked':''}"/>><i></i>대상자 부재 (연락 안 됨)
											</label>
										</div>
									</td>
									<th>*상담자</th>
									<td>
										<c:choose>
											<c:when test="${empty result.REGISTER_SEQ }">
												<sec:authentication property="principal.userNm"/>
											</c:when>
											<c:otherwise>
												<c:out value="${result.FRST_USER_NM }"/>
											</c:otherwise>
										</c:choose>
									</td>
									<td colspan="3">
										<c:choose>
											<c:when test="${empty register.REGISTER_SEQ }">
												<sec:authentication property="principal.userQualfNm"/>	
											</c:when>
											<c:otherwise>
												<c:out value="${register.USER_QUALF_NM }"/>
											</c:otherwise>
										</c:choose>
									</td>									
									<th>*대상자연번</th>
									<td colspan="2"><c:out value="${register.REGISTER_NO }"/></td>
									<td colspan="3" style="text-align:right;">
										<button class="btn btn-warning" type="button" id="manualBtn"><i class="fa fa-info-circle mr5" title="작성방법"></i>작성방법</button>
									</td>
								</tr>
								<tr class="edge">
									<th>*방법</th>
									<td colspan="8">
										<div class="inline-group col textControl">
											<c:forEach var="cd" items="${codeMap.NCTS40 }">
													<label class="radio">
														<input type="radio" name="counsultingType" value="<c:out value='${cd.CODE }'/>" class="counsultingType <c:out value="${cd.CODE eq '02' ? 'checkOpen':''}"/><c:out value="${cd.CODE eq '05' ? 'open':''}"/>" <c:out value="${result.COUNSULTING_TYPE eq cd.CODE ? 'checked':''}"/>><i></i><c:out value="${cd.CODE_NM }"/>
													</label>
													<c:if test="${cd.CODE eq '02'}">
														<span class="fLeft fs15" style="margin: 5px 2px 5px -8px;">(</span>
														<label class="checkbox">
															<input type="checkbox" name="hotlineAt" class="radioCheck" value="Y" <c:out value="${result.HOTLINE_AT eq 'Y' ? 'checked':'' }"/> <c:out value="${result.COUNSULTING_TYPE eq '02' ? '':'disabled' }"/>><i></i>핫라인
														</label>
														<span class="fLeft fs15" style="margin: 5px 10px 5px -8px;">)</span>
													</c:if>
											</c:forEach>
											<label class="input w150 col ml6">
												<input type="text" id="counsultingTypeDetail" name="counsultingTypeDetail" value="<c:out value='${result.COUNSULTING_TYPE_DETAIL }'/>" class="radioInput" placeholder="방문장소/기타상세">
											</label>
										</div>
									</td>
									<th>*담당기관</th>
									<td colspan="7"><sec:authentication property="principal.centerNm"/></td>
								</tr>
								<tr class="edge">
									<th>*유형</th>
									<td colspan="8">
										<span class="col mt7 mr5 ml6">지속상담</span>
									<label class="input w40 col ml6">
												<input type="text" id="cstiRound" name="cstiRound" value="<c:out value='${result.CSTI_ROUND }'/>" disabled>
											</label>
										<span class="col mt7 mr5 ml6">회기</span>
									</td>
									<th>*분류</th>
									<td colspan="10">
										<div class="inline-group col">
											<label class="radio"><input type="radio" name="cstiCl" value="01" <c:out value="${result.CSTI_CL eq '01' ? 'checked':''}"/>><i></i>심리지원</label>
											<label class="radio"><input type="radio" name="cstiCl" value="02" <c:out value="${result.CSTI_CL eq '02' ? 'checked':''}"/>><i></i>신체적증상문의</label>
											<label class="radio"><input type="radio" name="cstiCl" value="03" <c:out value="${result.CSTI_CL eq '03' ? 'checked':''}"/>><i></i>지원금문의</label>
											<label class="radio"><input type="radio" name="cstiCl" value="04" <c:out value="${result.CSTI_CL eq '04' ? 'checked':''}"/>><i></i>기타민원</label>
										</div>
									</td>
								</tr>
								<tr class="edge">
									<th>*유입경로</th>
									<td colspan="19">
										<div class="inline-group col reqestCours">
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="1" <c:out value="${result.REQEST_COURS eq '1' ? 'checked':''}"/>><i></i>재난현장 초기상담
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="2" <c:out value="${result.REQEST_COURS eq '2' ? 'checked':''}"/>><i></i>핫라인
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="3" <c:out value="${result.REQEST_COURS eq '3' ? 'checked':''}"/>><i></i>마음건강검사
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="4" <c:out value="${result.REQEST_COURS eq '4' ? 'checked':''}"/>><i></i>국가재난주관기관
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="5" <c:out value="${result.REQEST_COURS eq '5' ? 'checked':''}"/>><i></i>지자체 행정기관
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="6" <c:out value="${result.REQEST_COURS eq '6' ? 'checked':''}"/>><i></i>정신건강복지센터
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="7" <c:out value="${result.REQEST_COURS eq '7' ? 'checked':''}"/>><i></i>트라우마센터
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="8" <c:out value="${result.REQEST_COURS eq '8' ? 'checked':''}"/>><i></i>병의원
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="9" <c:out value="${result.REQEST_COURS eq '9' ? 'checked':''}"/>><i></i>마음안심버스
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="10" <c:out value="${result.REQEST_COURS eq '10' ? 'checked':''}"/>><i></i>문자발송
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="reqestCours" value="11" <c:out value="${result.REQEST_COURS eq '11' ? 'checked':''}"/>><i></i>선개입요청
											</label>
											<label class="radio textControl">
												<input type="radio" class="loadvalue" name="reqestCours" value="12" class="open" <c:out value="${result.REQEST_COURS eq '12' ? 'checked':''}"/>><i></i>기타
											</label>
											<label class="input w150 col ml6">
												<input type="text" id="reqestCoursDetail" class="loadvalue" name="reqestCoursDetail" class="radioInput" value="<c:out value='${result.REQEST_COURS_DETAIL }'/>" <c:out value="${result.REQEST_COURS eq '12' ? '':'readonly'}"/>>
											</label>
										</div>
									</td>
								</tr>
								<tr class="edge">
									<th rowspan="5">*대상자</th>
									<th>성명</th>
									<td colspan="3">
										<c:out value="${register.REGISTER_NM}"/>
										<c:out value="${register.FOREIGN_AT eq 'Y' ? '(외국인)':'(내국인)'}"/>
									</td>
									<th>성별</th>
									<td colspan="3">
										<label class="select w60 col">
											<select id="registerGender" name="registerGender" class="">
												<c:forEach var="list" items="${codeMap.SYS02 }" varStatus="idx">
													<option value="<c:out value='${list.CODE }'/>" <c:out value="${register.REGISTER_GENDER eq list.CODE ? 'selected':''}"/> disabled><i></i><c:out value="${list.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<th rowspan="3">거주지<br>
							  <%-- <div class="dInblock">
											<label class="checkbox">
												<input type="checkbox" name="addrUnknown" class="unknown" data-type="addr" value="Y" ${result.ADDR_UNKNOWN eq 'Y' ? 'checked':''}><i></i>미파악
											</label>
										</div> --%>
									</th>
									<th>재난이전</th>
										<td colspan="9">
											<label class="input col" style="width: calc(100% - 100px);float: left;">
												<c:out value="${register.RESIDENCE1}"/>
											</label>
										</td>
								</tr>
								<tr class="edge">
									<th>생년월일</th>
									<td colspan="3">
										<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
											<input type="text" class="date inputcal" id="registerBirthday" value="<c:out value='${register.REGISTER_BIRTHDAY }'/>" disabled>
										</label>
									</td>
									<th>연령</th>
									<td colspan="3">
										<label class="input w80 col">
											<input type="text" value="<c:out value='${register.REGISTER_AGE }'/>" readonly>
										</label>
										<span class="col mt7 mr5 ml6">세</span>
									</td>
									<th rowspan="2">재난이후</th>
										<td rowspan="2" colspan="9">
											<label class="input col" style="width: calc(100% - 100px);float: left;">
												<c:out value="${register.RESIDENCE2}"/>
											</label>
										</td>
								</tr>
								<tr class="edge">
									<th>연락처</th>
									<td colspan="7">
										<span class="col mt7 mr5">전화</span>
										<label class="input w150 col">
											<input type="text" value="<c:out value='${register.REGISTER_TEL1}'/>" readonly>
										</label>
										<span class="col mt7 mr5 ml20">HP</span>
										<label class="input w150 col">
											<input type="text" value="<c:out value='${register.REGISTER_HP1}'/>" readonly>
										</label>
									</td>
								</tr>
								<tr class="edge">
									<th rowspan="2">가족관계</th>
									<td colspan="7">
										<div class="inline-group m0">
											<label class="input w120 col">
												<span>대표피해자 이름</span>
											</label>
											<label class="input w120 col ml6">
												<span>경험자 구분</span>
											</label><br>
											<c:if test="${empty family }">
												데이터가 없습니다.
											</c:if>
											<c:forEach var="list" items="${family }" varStatus="idx">
												<c:choose>
													<c:when test="${list.REGISTER_REL1 eq 'Y'}"><c:set var="relType" value="1차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL2 eq 'Y'}"><c:set var="relType" value="2차 경험자(1차경험자사망)"/></c:when>
													<c:when test="${list.REGISTER_REL3 eq 'Y'}"><c:set var="relType" value="2차 경험자(1차경험자생존)"/></c:when>
													<c:when test="${list.REGISTER_REL21 eq 'Y'}"><c:set var="relType" value="3차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL4 eq 'Y'}"><c:set var="relType" value="4차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL12 eq 'Y'}"><c:set var="relType" value="5차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL5 eq 'Y'}"><c:set var="relType" value="확진자"/></c:when>
													<c:when test="${list.REGISTER_REL6 eq 'Y'}"><c:set var="relType" value="자가격리자"/></c:when>
													<c:when test="${list.REGISTER_REL7 eq 'Y'}"><c:set var="relType" value="밀접접촉자"/></c:when>
													<c:when test="${list.REGISTER_REL8 eq 'Y'}"><c:set var="relType" value="유가족"/></c:when>
													<c:when test="${list.REGISTER_REL9 eq 'Y'}"><c:set var="relType" value="대응인력"/></c:when>
													<c:when test="${list.REGISTER_REL10 eq 'Y'}"><c:set var="relType" value="일반인"/></c:when>
													<c:when test="${list.REGISTER_REL11 eq 'Y'}"><c:set var="relType" value="기타"/></c:when>
												</c:choose>
												<c:if test="${list.FAMILY_TYPE eq '1'}">
													<label class="input w120 col">
														<input type="text" value="<c:out value='${list.REGISTER_NM }'/>" readonly>
													</label>
													<label class="input w150 col ml6">
														<input type="text" value="<c:out value='${relType}'/>" readonly>
													</label>
												</c:if>
											</c:forEach>
										</div>
									</td>
									<th colspan="2">가족형태<br>
										<div class="dInblock">
											<label class="checkbox">
												<input type="checkbox" class="loadvalue" name="famUnknown" class="unknown" data-type="fam" value="Y" <c:out value="${result.FAM_UNKNOWN eq 'Y' ? 'checked':''}"/>><i></i>미파악
											</label>
										</div>
									</th>
									<td colspan="9">
										<label class="select w150 col">
											<select id="familyType" name="familyType" class="resetFam loadvalue">
												<option value="" >선택</option>
												<c:forEach var="cd" items="${codeMap.NCTS70 }">
													<option value="<c:out value='${cd.CODE }'/>" <c:out value="${result.FAMILY_TYPE eq cd.CODE ? 'selected':''}"/>><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select><i></i>
										</label>
										<span class="col mt7 mr5 ml6" style="margin-left: 26px;">관계 : </span>
										<label class="input w150 col ml6">
											<input type="text" class="resetFam loadvalue" id="familyTypeDetail" name="familyTypeDetail" value="<c:out value='${result.FAMILY_TYPE_DETAIL}'/>" >
										</label>
									</td>
								</tr>
								
								<tr class="edge">
									<td colspan="7">
										<div class="inline-group m0">
											<label class="input w120 col">
												<span>이름</span>
											</label>
											<label class="input w120 col ml6">
												<span>경험자 구분</span>
											</label>
											<label class="input w120 col ml6">
												<span>관계</span>
											</label>
										</div>
										<div class="div_scroll" style="height: 80px;overflow-y: auto;">
											<c:if test="${empty family }">
												데이터가 없습니다.
											</c:if>
											<c:forEach var="list" items="${family }" varStatus="idx">
												<c:choose>
													<c:when test="${list.REGISTER_REL1 eq 'Y'}"><c:set var="relType" value="1차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL2 eq 'Y'}"><c:set var="relType" value="2차 경험자(1차경험자사망)"/></c:when>
													<c:when test="${list.REGISTER_REL3 eq 'Y'}"><c:set var="relType" value="2차 경험자(1차경험자생존)"/></c:when>
													<c:when test="${list.REGISTER_REL21 eq 'Y'}"><c:set var="relType" value="3차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL4 eq 'Y'}"><c:set var="relType" value="4차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL12 eq 'Y'}"><c:set var="relType" value="5차 경험자"/></c:when>
													<c:when test="${list.REGISTER_REL5 eq 'Y'}"><c:set var="relType" value="확진자"/></c:when>
													<c:when test="${list.REGISTER_REL6 eq 'Y'}"><c:set var="relType" value="자가격리자"/></c:when>
													<c:when test="${list.REGISTER_REL7 eq 'Y'}"><c:set var="relType" value="밀접접촉자"/></c:when>
													<c:when test="${list.REGISTER_REL8 eq 'Y'}"><c:set var="relType" value="유가족"/></c:when>
													<c:when test="${list.REGISTER_REL9 eq 'Y'}"><c:set var="relType" value="대응인력"/></c:when>
													<c:when test="${list.REGISTER_REL10 eq 'Y'}"><c:set var="relType" value="일반인"/></c:when>
													<c:when test="${list.REGISTER_REL11 eq 'Y'}"><c:set var="relType" value="기타"/></c:when>
												</c:choose>
												<c:if test="${list.FAMILY_TYPE eq '2'}">
													<div class="inline-group m0">
														<label class="input w120 col mt7">
															<input type="text" value="<c:out value='${list.REGISTER_NM }'/>" readonly>
														</label>
														<label class="input w150 col ml6 mt7">
															<input type="text" value="<c:out value='${relType}'/>" readonly>
														</label>
														<label class="input w150 col ml6 mt7">
															<input type="text" value="<c:out value='${list.REL_REGISTER_TYPE_TXT}'/>" readonly>
														</label>
													</div>
												</c:if>
											</c:forEach>
										</div>
									</td>
									<th colspan="2">*정보제공자<br></th>
									<td colspan="9">
										<div class="inline-group col">
											<c:forEach var="cd" items="${codeMap.NCTS47 }">
												<label class="radio">
													<input type="radio" class="loadvalue" name="offerType" value="<c:out value='${cd.CODE }'/>" <c:out value="${result.OFFER_TYPE eq cd.CODE ? 'checked':''}"/>><i></i><c:out value="${cd.CODE_NM }"/>
												</label>
											</c:forEach>
											<label class="input w150 col ml6">
												<input type="text" id="offerTypeDetail" class="loadvalue" name="offerTypeDetail" value="<c:out value='${result.OFFER_TYPE_DETAIL}'/>" placeholder="관계: 직접기입">
											</label>
											<label class="input w120 col ml6">
												<input type="text" class="loadvalue" id="offerHp" name="offerHp" value="<c:out value='${result.OFFER_HP}'/>" placeholder="연락처: 직접기입">
											</label>
										</div>
									</td>
								</tr>
								<tr class="edge">
									<th>*재난유형</th>
									<td colspan="4">
										<span class="col mt7 mr5"><c:out value="${dist.DIST_TYPE_NM}"/></span>
									</td>
									<th colspan="1">*재난명</th>
									<td colspan="3">
										<span><c:out value="${param.searchKeyword1 }"/></span>
									</td>
									<th>*상세내용</th>
									<td colspan="10">
										<label class="input wp100 col">
										${dist.DIST_CN }
											<input type="hidden" value="<c:out value='${dist.DIST_CN }'/>" readonly>
										</label>
									</td>
								</tr>
								<tr class="edge">
									<th>*발생일시</th>
									<td colspan="8">
										<input type="hidden" id="distDate" name="distDate" value="<c:out value='${dist.DIST_DATE }'/>" >
										<c:out value="${dist.DIST_DATE_REAL }"/>
									</td>
									<th>*발생지역<br>및 장소</th>
									<td colspan="10">
										<c:out value="${dist.DIST_PLACE }"/>
									</td>
								</tr>
								<tr class="edge">
									<th rowspan="2">
										*CGI-S
									</th>
									<th colspan="4">정상군</th>
									<th colspan="5">관심군</th>
									<th colspan="10">고위험군</th>
								</tr>
								<tr class="edge">
									<td colspan="4" class="tCenter">
										<div class="dInblock">
											<label class="radio">
												<input type="radio" name="cgiS" value="1" class="loadvalue" <c:out value="${result.CGI_S eq '1' ? 'checked' :'' }"/>i></i>정상
											</label>                                    
										</div>                                          
									</td>                                               
									<td colspan="3" class="tCenter">                    
										<div class="dInblock">                          
											<label class="radio">                       
												<input type="radio" name="cgiS" value="2" class="loadvalue" <c:out value="${result.CGI_S eq '2' ? 'checked' :'' }"/>><i></i>정상~경도
											</label>                                    
										</div>                                          
									</td>                                               
									<td colspan="2" class="tCenter">                    
										<div class="dInblock">                          
											<label class="radio">                       
												<input type="radio" name="cgiS" value="3"  class="loadvalue" <c:out value="${result.CGI_S eq '3' ? 'checked' :'' }"/>><i></i>경도
											</label>                                    
										</div>                                          
									</td>                                               
									<td colspan="3" class="tCenter">                    
										<div class="dInblock">                          
											<label class="radio">                       
												<input type="radio" name="cgiS" value="4" class="loadvalue" <c:out value="${result.CGI_S eq '4' ? 'checked' :'' }"/>><i></i>경도~중등도
											</label>                                    
									</div></td>                                         
									<td colspan="2" class="tCenter">                    
										<div class="dInblock">                          
											<label class="radio">                       
												<input type="radio" name="cgiS" value="5" class="loadvalue" <c:out value="${result.CGI_S eq '5' ? 'checked' :'' }"/>><i></i>중등도
											</label>                                    
										</div>                                          
									</td>                                               
									<td class="tCenter">                    
										<div class="dInblock">                          
											<label class="radio">                       
												<input type="radio" name="cgiS" value="6" class="loadvalue" <c:out value="${result.CGI_S eq '6' ? 'checked' :'' }"/>><i></i>심함
											</label>                                    
										</div>                                          
									</td>                                               
									<td colspan="4" class="tCenter">                    
										<div class="dInblock">                          
											<label class="radio">                       
												<input type="radio" name="cgiS" value="7" class="loadvalue" <c:out value="${result.CGI_S eq '7' ? 'checked' :'' }"/>><i></i>극심함
											</label>
										</div>
									</td>
								</tr>
								<tr class="edge">
									<th colspan="8">*지속 상담 동의</th>
									<th colspan="7">*심리지원 결과</th>
									<th colspan="5">모니터링 동의</th>
								</tr>
								<tr class="edge">
									<td rowspan="2" class="tCenter">
										<div class="dInblock">
											<label class="radio">
												<input type="radio" class="cstiResult"  name="continuAt" value="Y" <c:out value="${result.CONTINU_AT eq 'Y' ?'checked':'' }"/>><i></i>예
											</label>
										</div>
									</td>
									<td colspan="7">
										<div class="inline-group col textControl">
											<c:forEach var="cd" items="${codeMap.NCTS40 }">
												<c:if test="${cd.CODE ne '01'}">
													<label class="radio">
														<input type="radio" name="continuType" value="<c:out value='${cd.CODE }'/>" <c:out value="${result.CONTINU_TYPE eq cd.CODE ? 'checked':''}"/> <c:out value="${cd.CODE eq '05' ? 'class=open':''}"/>><i></i><c:out value="${cd.CODE_NM }"/>
													</label>
												</c:if>
											</c:forEach>
											<label class="input w150 col ml6">
												<input type="text" id="continuTypeDetail" name="continuTypeDetail" class="radioInput" value="<c:out value='${result.CONTINU_TYPE_DETAIL}'/>" placeholder="기타 선택시 입력">
											</label>
										</div>
									</td>
									<%-- 심리지원 결과 > 지속상담 --%>
									<td rowspan="3" colspan="2">
										<div class="inline-group m0">
											<label class="radio">
												<input type="radio" name="cstiResult" class="continuAtY cstiResult" value="0" <c:out value="${result.CSTI_RESULT eq '0' ? 'checked':''}"/>><i></i>지속상담
											</label>
										</div>
									</td>
									<%-- 종결들, 기타 --%>
									<td rowspan="3" colspan="5">
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="cstiResult" class="continuAtN  cstiResult" value="03" <c:out value="${result.CSTI_RESULT eq '03' ? 'checked':''}"/>><i></i>안정종결
											</label>
										</div>
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio"  class="continuAtN cstiResult"  name="cstiResult"  value="01"  <c:out value="${result.CSTI_RESULT eq '01' ? 'checked':''}"/>><i></i>연계종결
											</label>
										</div>
										<div class="inline-group m0 textControl" style="padding-left: 33px;">
											<label class="radio">
												<input type="radio" name="cstiResult01"  id="cstiResult1"  class="continuAtN cstiResult01  open" value="1" <c:out value="${result.CSTI_RESULT01 eq 1 ? 'checked':''}"/>><i></i>서비스연계
											</label>
											<label class="input w180 col ml6">
												<input type="text" id="cstiResult1Text"  name="cstiResultDetail01" class="continuAtN radioInput cstiResultDetail01" value="<c:out value='${result.CSTI_RESULT_DETAIL_01}'/>"  placeholder="서비스연계기관 상세명">
											</label>
										</div>
										<div class="inline-group m0 textControl" style="padding-left: 33px;">
											<label class="radio">
												<input type="radio" name="cstiResult01" id="cstiResult2" class="continuAtN cstiResult01 open" value="2" <c:out value="${result.CSTI_RESULT01 eq 2 ? 'checked':''}"/>><i></i>치료연계
											</label>
											<label class="input w150 col ml6" style="margin-left: 18px;">
												<input type="text" id="cstiResult2Text" name="cstiResultDetail02" class="continuAtN radioInput cstiResultDetail02" value="<c:out value='${result.CSTI_RESULT_DETAIL_02}'/>" placeholder="치료연계기관 상세명">
											</label>
										</div>
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="cstiResult" class="continuAtN cstiResult" value="02" <c:out value="${result.CSTI_RESULT eq '02' ? 'checked':''}"/>><i></i>거부종결
											</label>
										</div>
										<!-- div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="cstiResult" class="continuAtN cstiResult" value="05" <c:out value="${result.CSTI_RESULT eq '05' ? 'checked':''}"/>><i></i>정보제공종결
											</label>
										</div-->
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="cstiResult" class="continuAtN cstiResult  open" value="99" <c:out value="${result.CSTI_RESULT eq '99' ? 'checked':''}"/>><i></i>기타
											</label>
											<label class="input col" style="width:calc(100% - 83px)">
												<input type="text" name="cstiResultDetail" class="continuAtN radioInput cstiResultDetail" value="<c:out value='${result.CSTI_RESULT_DETAIL}'/>" <c:out value="${result.CSTI_RESULT eq '99' ? '':'readonly' }"/>>
											</label>
										</div>
									</td>
									 <td rowspan="3" colspan="5">
										<div class="inline-group m0">
											<label class="radio">
												<input type="radio" name="mntrngAt" class="continuAtN mntrngAt" value="Y" <c:out value="${result.MNTRNG_AT eq 'Y' ?'checked':'' }"/> disabled><i></i>예
											</label>
										</div>
										<div class="inline-group m0">
											<label class="radio">
												<input type="radio" name="mntrngAt" class="continuAtN mntrngAt" value="N" <c:out value="${result.MNTRNG_AT eq 'N' ?'checked':'' }"/> disabled><i></i>파악중
											</label>
										</div>
									</td>
								</tr>
								<tr class="edge">
									<td colspan="7">
										<div class="inline-group col">
											<span class="col mt7 mr5">일자 : </span>
											<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
												<input type="text" class="date inputcal tt" id="continuDe" name="continuDe" value="<c:out value='${result.CONTINU_DE}'/>">
											</label>
											<label class="input w120 col ml6">
												<input type="text" name="continuDeDetail" value="<c:out value='${result.CONTINU_DE_DETAIL}'/>">
											</label>
										</div>
									</td>
								</tr>
								<tr class="edge last-child">
									<td class="tCenter">
										<div class="dInblock">
											<label class="radio">
												<input type="radio" class="cstiResult" name="continuAt" value="N" <c:out value="${result.CONTINU_AT eq 'N' ?'checked':'' }"/>><i></i>아니오
											</label>
										</div>
									</td>
								</tr>
								<tr>
									<th>과거 외상경험
										<div class="dInblock">
											<label class="checkbox">
												<input type="checkbox" name="pastCrdtUnknown" class="pastCrdt unknown newUnknown loadvalue" data-type="pastCrdt" value="Y" <c:out value="${result.PAST_CRDT_UNKNOWN eq 'Y' ? 'checked':''}"/>><i></i>미파악
											</label>
										</div>
									</th>
									<td colspan="8" class="newUnknownTarget">
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="pastCrdtAt" value="Y" class="pastCrdt loadvalue open" <c:out value="${result.PAST_CRDT_AT eq 'Y' ? 'checked':''}"/>><i></i>있음
											</label>
											<label class="input w150 col ml6 mr15">
												<input type="text" id="pastCrdtDetail" name="pastCrdtDetail" class="radioInput loadvalue" value="<c:out value='${result.PAST_CRDT_DETAIL }'/>" placeholder="" maxlength="25" <c:out value="${result.PAST_CRDT_AT eq 'Y' ? '':'readonly' }"/>>
											</label>
											<label class="radio">
												<input type="radio" name="pastCrdtAt" value="N" class="pastCrdt loadvalue"<c:out value="${result.PAST_CRDT_AT eq 'N' ? 'checked':''}"/>><i></i>없음
											</label>
										</div>
									</td>
								</tr>	
										<tr>
											<th rowspan="9">경험자 구분</th>
											<td rowspan="4" colspan="3"><span class="col mt5 ml5 mr20">1차 경험자</span><label class="checkbox checkboxCenter col"><input type="checkbox" class="registerRel registerMainRel mainRadio" name="registerRel1" value="Y" <c:out value="${register.REGISTER_REL1 eq 'Y' ? 'checked':''}"/> disabled><i></i></label></td>
											<td colspan="17">
												<div class="inline-group m0">
													<c:choose>
														<c:when test="${dist.DIST_TYPE eq '4' and dist.DIST_TYPE_FRM ne '1'}">
															<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail" value="01" <c:out value="${register.REGISTER_REL_DETAIL eq '01' ? 'checked':''}"/> disabled><i></i>확진자</label>
															<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail" value="07" <c:out value="${register.REGISTER_REL_DETAIL eq '07' ? 'checked':''}"/> disabled><i></i>밀접접촉자</label>
														</c:when>
														<c:otherwise>
															<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail" value="01" <c:out value="${register.REGISTER_REL_DETAIL eq '01' ? 'checked':''}"/> disabled><i></i>부상/상해 있음</label>
															<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail" value="07" <c:out value="${register.REGISTER_REL_DETAIL eq '07' ? 'checked':''}"/> disabled><i></i>부상/상해 없음</label>
															<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail" value="02" <c:out value="${register.REGISTER_REL_DETAIL eq '02' ? 'checked':''}"/> disabled><i></i>이재민</label>
															<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail" value="03" <c:out value="${register.REGISTER_REL_DETAIL eq '03' ? 'checked':''}"/> disabled><i></i>실종자</label>
															<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail" value="03" <c:out value="${register.REGISTER_REL_DETAIL eq '04' ? 'checked':''}"/> disabled><i></i>기타</label>
														</c:otherwise>
													</c:choose>
												</div>
											</td>
										</tr>
										<tr>
											<td colspan="17">
												<div class="inline-group m0">
													<span class="col mt5 mr10">부상/상해 : </span>
													<label class="radio" style="margin-top:0px;">유<input type="radio" class="registerRel registerRel1InjAt checkOpen" name="registerRel1InjAt" value="Y" <c:out value="${result.REGISTER_REL1_INJ_AT eq 'Y' ?'checked':''}"/>><i></i></label>
													<span class="col mt5 mr5">(중상</span><label class="radio" style="margin-top:0px;"><input type="radio" class="registerRel radioCheck" name="registerRel1InjDetail" value="01" <c:out value="${result.REGISTER_REL1_INJ_DETAIL eq '01' ?'checked':''}"/> <c:out value="${result.REGISTER_REL1_INJ_AT eq 'Y' ? '':'disabled' }"/>><i></i></label>
													<span class="col mt5 mr5">경상</span><label class="radio" style="margin-top:0px;"><input type="radio" class="registerRel radioCheck" name="registerRel1InjDetail" value="02" <c:out value="${result.REGISTER_REL1_INJ_DETAIL eq '02' ?'checked':''}"/> <c:out value="${result.REGISTER_REL1_INJ_AT eq 'Y' ? '':'disabled' }"/>><i></i></label>
													<span class="col mt5 mr10">)</span>
												</div>
											</td>
										</tr>
										<tr>
											<td colspan="17">
												<div class="inline-group m0">
													<span class="col mt7 mr5">진단명 : </span>
													<label class="input col" style="width:calc(100% - 58px);">
														<input type="text" class="" name="registerRel1Dgnss" maxlength="50" value="<c:out value='${result.REGISTER_REL1_DGNSS  }'/>">
													</label>
												</div>
											</td>
										</tr>
										<tr>
											<td colspan="17">
												<div class="inline-group m0">
													<span class="col mt5 mr10">입원 여부: </span>
													<label class="radio" style="margin-top:0px;">입원<input type="radio" class="registerRel" name="registerRel1HsptlzAt" value="Y" <c:out value="${result.REGISTER_REL1_HSPTLZ_AT eq 'Y' ?'checked':''}"/>><i></i></label>
													<label class="radio" style="margin-top:0px;">통원<input type="radio" class="registerRel" name="registerRel1HsptlzAt" value="X" <c:out value="${result.REGISTER_REL1_HSPTLZ_AT eq 'X' ?'checked':''}"/>><i></i></label>
													<label class="radio" style="margin-top:0px;">치료받지 않음<input type="radio" class="registerRel" name="registerRel1HsptlzAt" value="N" $<c:out value="${result.REGISTER_REL1_HSPTLZ_AT eq 'N' ?'checked':''}"/>><i></i></label>
												</div>
											</td>
										</tr>
										<tr>
											<td rowspan="2" colspan="3"><span class="col mt5 ml5 mr20">2차 경험자</span></td>
											<td colspan="3"><span class="col mt5 ml5 mr20">1차경험자 사망</span><label class="checkbox checkboxCenter col"><input type="checkbox" class="registerRel registerMainRel mainRadio" name="registerRel2" value="Y" <c:out value="${register.REGISTER_REL2 eq 'Y' ? 'checked':''}"/> disabled><i></i></label></td>
											<td colspan="17">
												<div class="inline-group m0 textControl">
													<span class="col mt7 mr5">사망자와의 관계 : </span>
													<c:choose>
																<c:when test="${register.REGISTER_REL_DETAIL05 eq '01'}">배우자</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL05 eq '02'}">부모</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL05 eq '03'}">자녀</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL05 eq '04'}">형제/자매</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL05 eq '05'}">(외)조부모</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL05 eq '06'}">친·인척</c:when>
														</c:choose>
												</div>
											</td>
										</tr>	
										<tr>
											<td colspan="3"><span class="col mt5 ml5 mr20">1차경험자 생존</span><label class="checkbox checkboxCenter col"><input type="checkbox" class="registerRel registerMainRel mainRadio" name="registerRel3" value="Y" <c:out value="${register.REGISTER_REL3 eq 'Y' ? 'checked':''}"/> disabled><i></i></label></td>
											<td colspan="17">
												<div class="inline-group m0 textControl">
													<span class="col mt7 mr5">생존자와의 관계 : </span>
													<c:choose>
																<c:when test="${register.REGISTER_REL_DETAIL06 eq '01'}">배우자</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL06 eq '02'}">부모</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL06 eq '03'}">자녀</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL06 eq '04'}">형제/자매</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL06 eq '05'}">(외)조부모</c:when>
																<c:when test="${register.REGISTER_REL_DETAIL06 eq '06'}">친·인척</c:when>
													</c:choose>
												</div>
											</td>
										</tr>
										<tr>
											<td colspan="3"><span class="col mt5 ml5 mr20">3차 경험자 </span><label class="checkbox checkboxCenter col"><input type="checkbox" class="registerRel registerMainRel mainRadio" name="registerRel21" value="Y" <c:out value="${register.REGISTER_REL21 eq 'Y' ? 'checked':''}"/> disabled><i></i></label></td>
											<td colspan="17">
												<div class="inline-group m0">
													<label class="select col w150 mr5">
														<select class="firstGubun" data-main="2"  disabled>
															<option value="">선택</option>
															<option value="01" <c:out value="${register.REGISTER_REL_DETAIL03 eq '01' ? 'selected':''}"/>>경찰</option>
															<option value="02" <c:out value="${register.REGISTER_REL_DETAIL03 eq '02' ? 'selected':''}"/>>소방</option>
															<option value="03" <c:out value="${register.REGISTER_REL_DETAIL03 eq '03' ? 'selected':''}"/>>의료</option>
															<option value="04" <c:out value="${register.REGISTER_REL_DETAIL03 eq '04' ? 'selected':''}"/>>행정</option>
															<option value="05" <c:out value="${register.REGISTER_REL_DETAIL03 eq '05' ? 'selected':''}"/>>기타</option>
														</select> <i></i>
													</label>
													<%-- <label class="input w150 col">
														<input type="text" name="registerRel4BeingSufrerDetail" class="radioInput" data-sub="2" maxlength="25" value="${result.REGISTER_REL3_BEING_SUFRER_DETAIL}" ${result.REGISTER_REL3_BEING_SUFRER_RELATE eq '05' ? '':'readonly' }>
													</label> --%>
												</div>
											</td>
										</tr>
										<tr>
											<td colspan="3"><span class="col mt5 ml5 mr20">4차 경험자</span><label class="checkbox checkboxCenter col"><input type="checkbox" class="registerRel registerMainRel mainRadio" name="registerRel4" value="Y" <c:out value="${register.REGISTER_REL4 eq 'Y' ? 'checked':''}"/> disabled><i></i></label></td>
											<td colspan="17">
												<div class="inline-group m0">
													<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail02" value="04" <c:out value="${register.REGISTER_REL_DETAIL02 eq '04' ? 'checked':''}"/> disabled><i></i>지역주민</label>
													<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail02" value="06" <c:out value="${register.REGISTER_REL_DETAIL02 eq '06' ? 'checked':''}"/> disabled><i></i>기타</label>
													<%-- <label class="input w150 col">
														<input type="text" name="registerRelDetail03" class="notText" maxlength="10" value="${register.REGISTER_REL_DETAIL03 }" ${register.REGISTER_REL4 eq 'Y' ? '':'readonly' } readonly>
													</label> --%>
												</div>
											</td>
										</tr>		
										<tr>
											<td colspan="3"><span class="col mt5 ml5 mr20">5차 경험자</span><label class="checkbox checkboxCenter col"><input type="checkbox" class="registerRel registerMainRel mainRadio" name="registerRel12" value="Y" <c:out value="${register.REGISTER_REL12 eq 'Y' ? 'checked':''}"/> disabled><i></i></label></td>
											<td colspan="17">
												<div class="inline-group m0">
													<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail04" value="05" <c:out value="${register.REGISTER_REL_DETAIL04 eq '05' ? 'checked':''}"/> disabled><i></i>일반국민</label>
													<label class="radio"><input type="radio" class="registerRel notRadio" name="registerRelDetail04" value="06" <c:out value="${register.REGISTER_REL_DETAIL04 eq '06' ? 'checked':''}"/> disabled><i></i>기타</label>
													<%-- <label class="input w150 col">
														<input type="text" name="registerRelDetail05" class="notText" maxlength="10" value="${register.REGISTER_REL_DETAIL05 }" ${register.REGISTER_REL12 eq 'Y' ? '':'readonly' } readonly>
													</label> --%>
												</div>
											</td>
										</tr>							
									<%-- </c:otherwise>
								</c:choose> --%>
								<c:if test="${dist.DIST_TYPE eq '4' and dist.DIST_TYPE_FRM ne '1'}">
								<tr>
									<th rowspan="4">감염현황
									</th>
									<td colspan="4">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" name="infectionStat" value="01" <c:out value="${result.INFECTION_STAT eq '01'? 'checked':'' }"/>><i></i>감염됨
											</label>
										</div>
									</td>
									<td colspan="4">
										<div class="inline-group m0">
											<span class="col mt7 mr5">확진일 : </span>
											<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
												<input type="text" class="date inputcal" name="confirmDe" value="<c:out value='${result.CONFIRM_DE}'/>">
											</label>
											<label class="radio" style="margin-left: 12px;">
												<input type="radio" name="infectionStatDetail" value="01" <c:out value="${result.INFECTION_STAT_DETAIL eq '01'? 'checked':'' }"/>><i></i>완치
											</label>
											<label class="radio">
												<input type="radio" name="infectionStatDetail" value="02" <c:out value="${result.INFECTION_STAT_DETAIL eq '02'? 'checked':'' }"/>><i></i>치료중
											</label>
										</div>
									</td>
									<th rowspan="4">
										격리현황
									</th>
									<td colspan="3">
										<div class="inline-group m0">
											<label class="radio">
												<input type="radio" name="isolationAt" value="Y" <c:out value="${result.ISOLATION_AT eq 'Y'? 'checked':'' }"/>><i></i>유
											</label>
											<span class="col mt7 mr5">시작일 : </span>
											<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
												<input type="text" class="date inputcal" name="isolationDe" value="<c:out value='${result.ISOLATION_DE}'/>">
											</label>
										</div>
									</td>
									<td colspan="7">
										<div class="inline-group m0">
											<label class="checkbox">
												<input type="checkbox" class="deDel" name="releaseAt" value="Y" <c:out value="${result.RELEASE_AT eq 'Y'? 'checked':'' }"/>><i></i>해제
											</label>
											<span class="col mt7 mr5">해제일 : </span>
											<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
												<input type="text" class="date inputcal" name="releaseDe" value="<c:out value='${result.RELEASE_DE }'/>">
											</label>
										</div>
										<div class="inline-group m0">
											<label class="checkbox">
												<input type="checkbox" class="deDel" name="isolProgAt" value="Y" <c:out value="${result.ISOL_PROG_AT eq 'Y'? 'checked':'' }"/>><i></i>격리중
											</label>
											<span class="col mt7 mr5">해제예정일 : </span>
											<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
												<input type="text" class="date inputcal" name="isolProgDe" value="<c:out value='${result.ISOL_PROG_DE }'/>">
											</label>
										</div>
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="isolationStat" value="03" <c:out value="${result.ISOLATION_STAT eq '03'? 'checked':'' }"/>><i></i>시설격리
											</label>
											<label class="radio">
												<input type="radio" name="isolationStat" value="02" <c:out value="${result.ISOLATION_STAT eq '02'? 'checked':'' }"/>><i></i>자가격리
											</label>
											<label class="radio">
												<input type="radio" name="isolationStat" value="01" <c:out value="${result.ISOLATION_STAT eq '01'? 'checked':'' }"/>><i></i>능동감시
											</label>
											<label class="radio">
												<input type="radio" name="isolationStat" value="04" class="open" <c:out value="${result.ISOLATION_STAT eq '04'? 'checked':'' }"/>><i></i>기타
											</label>
											<label class="input w100 col">
												<input type="text" name="isolationStatDetail" class="radioInput" value="<c:out value='${result.ISOLATION_STAT_DETAIL}'/>" <c:out value="${result.ISOLATION_STAT eq '04' ? '':'readonly' }"/> maxlength="100">
											</label>
										</div>
									</td>
								</tr>
								<tr>
									<td colspan="4">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" name="infectionStat" value="02" <c:out value="${result.INFECTION_STAT eq '02'? 'checked':'' }"/>><i></i>감염안됨
											</label>
										</div>
									</td>
									<td colspan="4"></td>
									<td colspan="3">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" name="isolationAt" value="N" <c:out value="${result.ISOLATION_AT eq 'N'? 'checked':'' }"/>><i></i>무
											</label>
										</div>
									</td>
									<td colspan="7"></td>
								</tr>
								<tr>
									<td colspan="4">
										
										<div class="inline-group">
											<label class="radio">
												<input type="radio" name="infectionStat" value="03" <c:out value="${result.INFECTION_STAT eq '03'? 'checked':'' }"/>><i></i>검사중
											</label>
										</div>
									</td>
									<td colspan="4"></td>
									<td colspan="3">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" name="isolationAt" value="99" <c:out value="${result.ISOLATION_AT eq '99'? 'checked':'' }"/>><i></i>기타
											</label>
										</div>
									</td>
									<td colspan="7">
										<label class="input wp100 col">
											<input type="text" name="isolationDetail" value="<c:out value='${result.ISOLATION_DETAIL}'/>">
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="4">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" name="infectionStat" value="04" <c:out value="${result.INFECTION_STAT eq '04'? 'checked':'' }"/>><i></i>해당사항 없음
											</label>
										</div>
									</td>
									<td colspan="4"></td>
									<td colspan="3">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" name="isolationAt" value="999" <c:out value="${result.ISOLATION_AT eq '999'? 'checked':'' }"/>><i></i>해당사항 없음
											</label>
										</div>
									</td>
									<td colspan="7"></td>
								</tr>
								</c:if>
								<!-- //감염병 경우 -->
								<c:if test="${(dist.DIST_TYPE eq '5' or dist.DIST_TYPE eq '6') and dist.DIST_TYPE_FRM eq '2'}">
								<tr>
									<th>노출유형</th>
									<td colspan="5" class="">
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="exposureAt1" value="01" class="exposureAt1 open" <c:out value="${result.EXPOSURE_AT1 eq '01' ? 'checked':''}"/>><i></i>직접노출(오염)
											</label>
											<label class="radio">
												<input type="radio" name="exposureAt1" value="02" class="exposureAt1 open" <c:out value="${result.EXPOSURE_AT1 eq '02' ? 'checked':''}"/>><i></i>단순노출(피폭)
											</label>
											<label class="radio">
												<input type="radio" name="exposureAt1" value="03" class="exposureAt1 open" <c:out value="${result.EXPOSURE_AT1 eq '03' ? 'checked':''}"/>><i></i>미노출
											</label>
										</div>
									</td>
									<th colspan="3">노출 장소</th>
									<td colspan="12" class="newUnknownTarget">
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="occurArea1" value="Y" class="occurArea1 open" <c:out value="${result.OCCUR_AREA1 eq 'Y' ? 'checked':''}"/>><i></i>실내
											</label>
											<label class="radio">
												<input type="radio" name="occurArea1" value="N" class="occurArea1" <c:out value="${result.OCCUR_AREA1 eq 'N' ? 'checked':''}"/>><i></i>실외
											</label>
										</div>
									</td>
								</tr>			
								<tr>
									<th>보호장비</th>
									<td colspan="5" class="">
										<div class="inline-group m0 textControl">
											<label class="radio">
												<input type="radio" name="protctEq1" value="Y" class="protctEq1 open" <c:out value="${result.PROTCT_EQ1 eq 'Y' ? 'checked':''}"/>><i></i>착용
											</label>
											<label class="radio">
												<input type="radio" name="protctEq1" value="N" class="protctEq1" <c:out value="${result.PROTCT_EQ1 eq 'N' ? 'checked':''}"/>><i></i>미착용
											</label>
										</div>
									</td>
									<th colspan="3">즉각적인 후속조치</th>
									<td colspan="12" class="newUnknownTarget">
										<div class="inline-group col textControl">
											<label class="radio">
												<input type="radio" class="directFollow1 open" name="directFollow1" value="Y" <c:out value="${result.DIRECT_FOLLOW1 eq 'Y' ?'checked':''}"/>><i></i>있음
											</label>
											<label class="input w120 col mr20">
												<input type="text" class="directFollow1 radioInput" name="directFollow1Detail"  value="<c:out value='${result.DIRECT_FOLLOW1_DETAIL}'/>" placeholder="종류: 직접기입">
											</label>
											<label class="radio">
												<input type="radio" class="directFollow1" name="directFollow1" value="N" <c:out value="${result.DIRECT_FOLLOW1 eq 'N' ?'checked':''}"/>><i></i>없음
											</label>
										</div>
									</td>
								</tr>	
								<tr>
									<th rowspan="3">노출 후 증상</th>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt1" value="Y" class="physclSympt1 open" <c:out value="${result.PHYSCL_SYMPT1 eq 'Y' ? 'checked':''}"/>><i></i>오심
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt2" value="Y" class="physclSympt2 open" <c:out value="${result.PHYSCL_SYMPT2 eq 'Y' ? 'checked':''}"/>><i></i>구토
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt3" value="Y" class="physclSympt3 open" <c:out value="${result.PHYSCL_SYMPT3 eq 'Y' ? 'checked':''}"/>><i></i>설사
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt4" value="Y" class="physclSympt4 open" <c:out value="${result.PHYSCL_SYMPT4 eq 'Y' ? 'checked':''}"/>><i></i>발열
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt5" value="Y" class="physclSympt5 open" <c:out value="${result.PHYSCL_SYMPT5 eq 'Y' ? 'checked':''}"/>><i></i>피부쓰림
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt6" value="Y" class="physclSympt6 open" <c:out value="${result.PHYSCL_SYMPT6 eq 'Y' ? 'checked':''}"/>><i></i>호흡곤란
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt7" value="Y" class="physclSympt7 open" <c:out value="${result.PHYSCL_SYMPT7 eq 'Y' ? 'checked':''}"/>><i></i>의식혼란
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt8" value="Y" class="physclSympt8 open" <c:out value="${result.PHYSCL_SYMPT8 eq 'Y' ? 'checked':''}"/>><i></i>근육연축
											</label>
										</div>
									</td>
									<td colspan="3" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt9" value="Y" class="physclSympt9 open" <c:out value="${result.PHYSCL_SYMPT9 eq 'Y' ? 'checked':''}"/>><i></i>가래
											</label>
										</div>
									</td>
								</tr>	
								<tr>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt10" value="Y" class="physclSympt10 open" <c:out value="${result.PHYSCL_SYMPT10 eq 'Y' ? 'checked':''}"/>><i></i>기침
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt11" value="Y" class="physclSympt11 open" <c:out value="${result.PHYSCL_SYMPT11 eq 'Y' ? 'checked':''}"/>><i></i>출혈
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt12" value="Y" class="physclSympt12 open" <c:out value="${result.PHYSCL_SYMPT12 eq 'Y' ? 'checked':''}"/>><i></i>멍 잘듦
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt13" value="Y" class="physclSympt13 open" <c:out value="${result.PHYSCL_SYMPT13 eq 'Y' ? 'checked':''}"/>><i></i>홍반
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt14" value="Y" class="physclSympt14 open" <c:out value="${result.PHYSCL_SYMPT14 eq 'Y' ? 'checked':''}"/>><i></i>피부탈락
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt15" value="Y" class="physclSympt15 open" <c:out value="${result.PHYSCL_SYMPT15 eq 'Y' ? 'checked':''}"/>><i></i>괴사/궤양
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt16" value="Y" class="physclSympt16 open" <c:out value="${result.PHYSCL_SYMPT16 eq 'Y' ? 'checked':''}"/>><i></i>탈모
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt17" value="Y" class="physclSympt17 open" <c:out value="${result.PHYSCL_SYMPT17 eq 'Y' ? 'checked':''}"/>><i></i>복통
											</label>
										</div>
									</td>
									<td colspan="3" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt18" value="Y" class="physclSympt18 open" <c:out value="${result.PHYSCL_SYMPT18 eq 'Y' ? 'checked':''}"/>><i></i>혈변
											</label>
										</div>
									</td>
								</tr>	
								<tr>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt19" value="Y" class="physclSympt19 open" <c:out value="${result.PHYSCL_SYMPT19 eq 'Y' ? 'checked':''}"/>><i></i>식욕감소
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt20" value="Y" class="physclSympt20 open" <c:out value="${result.PHYSCL_SYMPT20 eq 'Y' ? 'checked':''}"/>><i></i>피로감
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt21" value="Y" class="physclSympt21 open" <c:out value="${result.PHYSCL_SYMPT21 eq 'Y' ? 'checked':''}"/>><i></i>고열
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt22" value="Y" class="physclSympt22 open" <c:out value="${result.PHYSCL_SYMPT22 eq 'Y' ? 'checked':''}"/>><i></i>두통
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt23" value="Y" class="physclSympt23 open" <c:out value="${result.PHYSCL_SYMPT23 eq 'Y' ? 'checked':''}"/>><i></i>저혈압
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt24" value="Y" class="physclSympt24 open" <c:out value="${result.PHYSCL_SYMPT24 eq 'Y' ? 'checked':''}"/>><i></i>의식소실
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt25" value="Y" class="physclSympt25 open" <c:out value="${result.PHYSCL_SYMPT25 eq 'Y' ? 'checked':''}"/>><i></i>인지기능저하
											</label>
										</div>
									</td>
									<td colspan="2" class="">
										<div class="inline-group m0 textControl">
											<label class="checkbox">
												<input type="checkbox" name="physclSympt26" value="Y" class="physclSympt26 open" <c:out value="${result.PHYSCL_SYMPT26 eq 'Y' ? 'checked':''}"/>><i></i>기타
											</label>
										</div>
									</td>
								</tr>
								</c:if>	
								<tr>
									<th>상담내용</th>
									<td colspan="19"><textarea id="cstiCn1" class="part_long board_contents" style="width: 100%; min-width: 100%;"><c:out value="${result.CSTI_CN1 }"/></textarea></td>
								</tr>
								<tr>
									<th rowspan="11">재난후 반응<br>
										<div class="dInblock">
											<label class="radio">
												<input type="radio" name="afterDistReac" class="loadvalue unknown" data-type="after" value="01" <c:out value="${result.AFTER_DIST_REAC eq '01' ? 'checked':''}"/>><i></i>모두 해당 없음
											</label>
											<label class="radio">
												<input type="radio" name="afterDistReac" class="loadvalue unknown" data-type="after" value="02" <c:out value="${result.AFTER_DIST_REAC eq '02' ? 'checked':''}"/>><i></i>미파악
											</label>
										</div>
									</th>
									<th colspan="3">정신행동</th>
									<th>심각도</th>
									<th colspan="3">정서적</th>
									<th>심각도</th>
									<th colspan="4">신체적</th>
									<th>심각도</th>
									<th colspan="5">인지적</th>
									<th>심각도</th>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt1" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT1 eq 'Y' ? 'checked':''}"/>><i></i>자해
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity1" name="memtalSeverity1" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY1 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt1" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT1 eq 'Y' ? 'checked':''}"/>><i></i>불안
										</label>		
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity1" name="emotionalSeverity1" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY1 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="checkbox">
											<input type="checkbox" name="physicalAt1" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT1 eq 'Y' ? 'checked':''}"/>><i></i>식욕증가/저하
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity1" name="physicalSeverity1" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.PHYSICAL_SEVERITY1 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="cognitiveAt1" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.COGNITIVE_AT1 eq 'Y' ? 'checked':''}"/>><i></i>자살사고
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="cognitiveSeverity1" name="cognitiveSeverity1" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.COGNITIVE_SEVERITY1 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt2" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT2 eq 'Y' ? 'checked':''}"/>><i></i>음주량
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity2" name="memtalSeverity2" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY2 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt2" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT2 eq 'Y' ? 'checked':''}"/>><i></i>우울
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity2" name="emotionalSeverity2" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY2 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="checkbox">
											<input type="checkbox" name="physicalAt2" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT2 eq 'Y' ? 'checked':''}"/>><i></i>불면 (수면문제)
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity2" name="physicalSeverity2" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>>" <c:out value="${result.PHYSICAL_SEVERITY2 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="cognitiveAt2" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.COGNITIVE_AT2 eq 'Y' ? 'checked':''}"/>><i></i>자꾸 떠오르는 끔찍한 장면
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="cognitiveSeverity2" name="cognitiveSeverity2" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.COGNITIVE_SEVERITY2 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt3" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT3 eq 'Y' ? 'checked':''}"/>><i></i>고립
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity3" name="memtalSeverity3" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY3 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt3" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT3 eq 'Y' ? 'checked':''}"/>><i></i>슬픔
										</label>									
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity3" name="emotionalSeverity3" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY3 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="checkbox">
											<input type="checkbox" name="physicalAt3" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT3 eq 'Y' ? 'checked':''}"/>><i></i>긴장
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity3" name="physicalSeverity3" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.PHYSICAL_SEVERITY3 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="cognitiveAt3" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.COGNITIVE_AT3 eq 'Y' ? 'checked':''}"/>><i></i>판단력 저하
										</label>		
									</td>
									<td>
										<label class="select w50 col">
											<select id="cognitiveSeverity3" name="cognitiveSeverity3" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.COGNITIVE_SEVERITY3 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt4" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT4 eq 'Y' ? 'checked':''}"/>><i></i>극도의 혼미
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity4" name="memtalSeverity4" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY4 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt4" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT4 eq 'Y' ? 'checked':''}"/>><i></i>죄책감
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity4" name="emotionalSeverity4" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY4 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="checkbox">
											<input type="checkbox" name="physicalAt4" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT4 eq 'Y' ? 'checked':''}"/>><i></i>가슴이 답답함
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity4" name="physicalSeverity4" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.PHYSICAL_SEVERITY4 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="cognitiveAt4" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.COGNITIVE_AT4 eq 'Y' ? 'checked':''}"/>><i></i>악몽
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="cognitiveSeverity4" name="cognitiveSeverity4" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.COGNITIVE_SEVERITY4 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt5" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT5 eq 'Y' ? 'checked':''}"/>><i></i>폭력적/충동적
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity5" name="memtalSeverity5" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY5 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt5" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT5 eq 'Y' ? 'checked':''}"/>><i></i>두려움
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity5" name="emotionalSeverity5" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY5 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4" class="textControl">
										<label class="checkbox" style="float: left;">
											<input type="checkbox" name="physicalAt5" class="resetAfter afterR open loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT5 eq 'Y' ? 'checked':''}"/>><i></i>통증
										</label>									
										<label class="input w120 col">
											<input type="text" class="resetAfter radioInput" name="physicalSeverity5Detail loadvalue" value="<c:out value='${result.PHYSICAL_SEVERITY5_DETAIL }'/>" maxlength="10" <c:out value="${result.PHYSICAL_AT5 eq 'Y' ? '':'readonly' }"/>>
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity5" name="physicalSeverity5" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.PHYSICAL_SEVERITY5 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="cognitiveAt5" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.COGNITIVE_AT5 eq 'Y' ? 'checked':''}"/>><i></i>집중력 저하
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="cognitiveSeverity5" name="cognitiveSeverity5" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.COGNITIVE_SEVERITY5 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt6" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT6 eq 'Y' ? 'checked':''}"/>><i></i>경계/의심
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity6" name="memtalSeverity6" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY6 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt6" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT6 eq 'Y' ? 'checked':''}"/>><i></i>수치심
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity6" name="emotionalSeverity6" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY6 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="checkbox">
											<input type="checkbox" name="physicalAt6" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT6 eq 'Y' ? 'checked':''}"/>><i></i>메스꺼움
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity6" name="physicalSeverity6" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.PHYSICAL_SEVERITY6 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="cognitiveAt6" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.COGNITIVE_AT6 eq 'Y' ? 'checked':''}"/>><i></i>기억력 저하
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="cognitiveSeverity6" name="cognitiveSeverity6" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.COGNITIVE_SEVERITY6 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt7" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT7 eq 'Y' ? 'checked':''}"/>><i></i>회피/부인
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity7" name="memtalSeverity7" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY7 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt7" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT7 eq 'Y' ? 'checked':''}"/>><i></i>무기력
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity7" name="emotionalSeverity7" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY7 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="checkbox">
											<input type="checkbox" name="physicalAt7" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT7 eq 'Y' ? 'checked':''}"/>><i></i>피로
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity7" name="physicalSeverity7" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.PHYSICAL_SEVERITY7 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="cognitiveAt7" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.COGNITIVE_AT7 eq 'Y' ? 'checked':''}"/>><i></i>중요한 사람의 죽음을 받아들이지 못함
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="cognitiveSeverity7" name="cognitiveSeverity7" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.COGNITIVE_SEVERITY7 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt8" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT8 eq 'Y' ? 'checked':''}"/>><i></i>담배 사용
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity8" name="memtalSeverity8" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY8 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt8" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT8 eq 'Y' ? 'checked':''}"/>><i></i>분노
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity8" name="emotionalSeverity8" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY8 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="checkbox">
											<input type="checkbox" name="physicalAt8" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT8 eq 'Y' ? 'checked':''}"/>><i></i>과호흡
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity8" name="physicalSeverity8" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.PHYSICAL_SEVERITY8 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5"></td>
									<td></td>
								</tr>
								<tr>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="memtalAt9" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.MEMTAL_AT9 eq 'Y' ? 'checked':''}"/>><i></i>약물사용
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="memtalSeverity9" name="memtalSeverity9" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.MEMTAL_SEVERITY9 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt9" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT9 eq 'Y' ? 'checked':''}"/>><i></i>절망
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity9" name="emotionalSeverity9" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY9 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="checkbox">
											<input type="checkbox" name="physicalAt9" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.PHYSICAL_AT9 eq 'Y' ? 'checked':''}"/>><i></i>소화불량
										</label>	
									</td>
									<td>
										<label class="select w50 col">
											<select id="physicalSeverity9" name="physicalSeverity9" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.PHYSICAL_SEVERITY9 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="5"></td>
									<td></td>
								</tr>
								<tr>
									<td colspan="3"></td>
									<td></td>
									<td colspan="3">
										<label class="checkbox">
											<input type="checkbox" name="emotionalAt10" class="resetAfter afterR loadvalue" data-type="" value="Y" <c:out value="${result.EMOTIONAL_AT10 eq 'Y' ? 'checked':''}"/>><i></i>비참함
										</label>
									</td>
									<td>
										<label class="select w50 col">
											<select id="emotionalSeverity10" name="emotionalSeverity10" class="resetAfter loadvalue">
												<c:forEach begin="0" end="3" step="1" varStatus="stat">
													<option value="<c:out value='${stat.index}'/>" <c:out value="${result.EMOTIONAL_SEVERITY10 eq stat.index ? 'selected':''}"/>><c:out value="${stat.index}"/></option>
												</c:forEach>
											</select><i></i>
										</label>
									</td>
									<td colspan="4"></td>
									<td></td>
									<td colspan="5"></td>
									<td></td>
								</tr>
								
								<tr>
									<th>VAS</th>
									<td colspan="19">
										<div class="inline-group m0 evlItem">
											<label class="radio">
												<input type="radio" class="loadvalue" name="vas" value="0" <c:out value="${result.VAS eq '0' ?'checked':''}"/>><i></i>0
											</label>
											<label class="radio">
												<input type="radio" class="loadvalue" name="vas" value="1" <c:out value="${result.VAS eq '1' ?'checked':''}"/>><i></i>1
											</label>                                                       
											<label class="radio">                                          
												<input type="radio" class="loadvalue" name="vas" value="2" <c:out value="${result.VAS eq '2' ?'checked':''}"/>><i></i>2
											</label>                                                       
											<label class="radio">                                          
												<input type="radio" class="loadvalue" name="vas" value="3" <c:out value="${result.VAS eq '3' ?'checked':''}"/>><i></i>3
											</label>                                                       
											<label class="radio">                                          
												<input type="radio" class="loadvalue" name="vas" value="4" <c:out value="${result.VAS eq '4' ?'checked':''}"/>><i></i>4
											</label>                                                       
											<label class="radio">                                          
												<input type="radio" class="loadvalue" name="vas" value="5" <c:out value="${result.VAS eq '5' ?'checked':''}"/>><i></i>5
											</label>                                                       
											<label class="radio">                                          
												<input type="radio" class="loadvalue" name="vas" value="6" <c:out value="${result.VAS eq '6' ?'checked':''}"/>><i></i>6
											</label>                                                       
											<label class="radio">                                          
												<input type="radio" class="loadvalue" name="vas" value="7" <c:out value="${result.VAS eq '7' ?'checked':''}"/>><i></i>7
											</label>                                                       
											<label class="radio">                                          
												<input type="radio" class="loadvalue" name="vas" value="8" <c:out value="${result.VAS eq '8' ?'checked':''}"/>><i></i>8
											</label>                                                       
											<label class="radio">                                          
												<input type="radio" class="loadvalue" name="vas" value="9" <c:out value="${result.VAS eq '9' ?'checked':''}"/>><i></i>9
											</label>                                                                 
											<label class="radio">                                                    
												<input type="radio" class="loadvalue" name="vas" value="10" <c:out value="${result.VAS eq '10' ?'checked':''}"/>><i></i>10
											</label>                                                
										</div>
										<div class="inline-group m0">
											<span class="col mt7 mr5">심리적 고통이 없음</span>
											<span class="col mt7 ml200">심리적 고통이 극심함</span>                                                                                                          
										</div>
									</td>
								</tr>
								<tr>
									<th rowspan="4">
										자살 위험성 평가
									</th>
									<th colspan="2">1)자살생각여부</th>
									<td colspan="2">
										<div class="inline-group col">
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicideThinkAt" value="0" <c:out value="${result.SUICIDE_THINK_AT eq '0' ? 'checked':''}"/>><i></i>아니오
											</label>
											
										</div>
									</td>
									<td colspan="2">
										<div class="inline-group col">
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicideThinkAt" value="1" <c:out value="${result.SUICIDE_THINK_AT eq '1' ? 'checked':''}"/>><i></i>예
											</label>
											
										</div>
									</td>
									<td colspan="13">
										<span class="col mt7 mr10">횟수 :</span>
										<div class="inline-group col">
											<label class="radio">
												<input type="radio"  class="sucideY" name="suicideThinkCntAt" value="1" <c:out value="${result.SUICIDE_THINK_CNT_AT eq '1' ? 'checked':''}"/>><i></i>거의매일
											</label>
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicideThinkCntAt" value="2" <c:out value="${result.SUICIDE_THINK_CNT_AT eq '2' ? 'checked':''}"/>><i></i>주 3~4일
											</label>
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicideThinkCntAt" value="3" <c:out value="${result.SUICIDE_THINK_CNT_AT eq '3' ? 'checked':''}"/>><i></i>주 1~2회
											</label>
										</div>
									</td>
								</tr>
								<tr>
									<th colspan="2">2)자살계획여부</th>
									<td colspan="2">
										<div class="inline-group col">
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicidePlanAt" value="0" <c:out value="${result.SUICIDE_PLAN_AT eq '0' ? 'checked':''}"/>><i></i>아니오
											</label>
											
										</div>
									</td>
									<td colspan="15">
										<div class="inline-group col">
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicidePlanAt" value="1" <c:out value="${result.SUICIDE_PLAN_AT eq '1' ? 'checked':''}"/>><i></i>예
											</label>
											<span class="col mt5 mr5">(</span>
											<label class="radio" style="margin-top:0px;">
												<input type="radio" class="sucideY"  name="suicidePlanDetail" value="1" <c:out value="${result.SUICIDE_PLAN_DETAIL eq '1' ?'checked':''}"/>><i></i>구체적
											</label>
											<label class="radio" style="margin-top:0px;">
												<input type="radio" class="sucideY"  name="suicidePlanDetail" value="2" <c:out value="${result.SUICIDE_PLAN_DETAIL eq '2' ?'checked':''}"/>><i></i>피상적
											</label>
											<span class="col mt5 mr10">)</span>
										</div>
									</td>
								</tr>
								<tr>
									<th colspan="2">3)자살시도여부</th>
									<td colspan="2">
										<div class="inline-group col">
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicideTryAt" value="0" <c:out value="${result.SUICIDE_TRY_AT eq '0' ? 'checked':''}"/>><i></i>아니오
											</label>
											
										</div>
									</td>
									<td colspan="2">
										<div class="inline-group col">
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicideTryAt" value="1" <c:out value="${result.SUICIDE_TRY_AT eq '1' ? 'checked':''}"/>><i></i>예
											</label>
											
										</div>
									</td>
									<td colspan="3">
										<span class="col mt7 mr10">①</span>
										<div class="inline-group col">
											<label class="radio">
												<input type="radio" class="sucideY"  name="suicideAttactAt" value="1" <c:out value="${result.SUICIDE_ATTACT_AT eq '1' ? 'checked':''}"/>><i></i>치명적
											</label>
											<label class="radio">
												<input type="radio"  class="sucideY" name="suicideAttactAt" value="2" <c:out value="${result.SUICIDE_ATTACT_AT eq '2' ? 'checked':''}"/>><i></i>비치명적
											</label>
										</div>
									</td>
									<td colspan="10">
										<span class="col mt7 mr10">②</span>
										<div class="inline-group col">
											<label class="radio">
												<input type="radio"  class="sucideY" name="suicideReplyAt" value="1" <c:out value="${result.SUICIDE_REPLY_AT eq '1' ? 'checked':''}"/>><i></i>반복성 유
											</label>
											<label class="radio">
												<input type="radio"  class="sucideY" name="suicideReplyAt" value="2" <c:out value="${result.SUICIDE_REPLY_AT eq '2' ? 'checked':''}"/>><i></i>반복성 무
											</label>
										</div>
									</td>
								</tr>
								<tr>
									<td colspan="19">※ 시기/장소/방법/도구치명성/반복성/이유 등 탐색</td>
								</tr>
								<tr>
									<th>지지체계<br>
										<div class="dInblock">
											<label class="checkbox">
												<input type="checkbox" name="supportUnknown" class="unknown loadvalue" data-type="support" value="Y" <c:out value="${result.SUPPORT_UNKNOWN eq 'Y' ? 'checked':''}"/>><i></i>미파악
											</label>
										</div>
									</th>
									<td colspan="19">
										<span class="col mt7 mr10">본인에게 도움을 줄 수 있는 사람이 있습니까?</span>
										<div class="inline-group col textControl">
											<label class="radio">
												<input type="radio" class="resetSupport loadvalue open" name="supportType" value="Y" <c:out value="${result.SUPPORT_TYPE eq 'Y' ?'checked':''}"/>><i></i>예
											</label>
											<label class="input w120 col mr20">
												<input type="text" class="resetSupport radioInput loadvalue" name="supportExper" value="<c:out value='${result.SUPPORT_EXPER}'/>" placeholder="관계: 직접기입">
											</label>
											<label class="radio">
												<input type="radio" class="resetSupport loadvalue" name="supportType" value="N" <c:out value="${result.SUPPORT_TYPE eq 'N' ?'checked':''}"/>><i></i>아니오
											</label>
										</div>
									</td>
								</tr>
								
								<tr>
									<th rowspan="4">재난 전 치료력<br>
										<div class="dInblock">
											<label class="checkbox">
												<input type="checkbox" name="historyAt1" class="unknown loadvalue historyUnknown" data-type="cure" value="Y" <c:out value="${result.HISTORY_AT1 eq 'Y' ?'checked':''}"/>><i></i>미파악
											</label>
											<label class="checkbox">
												<input type="checkbox" class="unknown loadvalue historyUnknown" data-type="cure" name="historyAt2" value="Y" <c:out value="${result.HISTORY_AT2 eq 'Y' ?'checked':''}"/>><i></i>없음
											</label>
										</div>
									</th>
									<th colspan="5">구분</th>
									<th colspan="7">질환명</th>
									<th colspan="2">악물복용여부</th>
									<th colspan="5">치료종결여부</th>
								</tr>
								<tr>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" class="resetCure loadvalue" name="historyAt3" value="Y" <c:out value="${result.HISTORY_AT3 eq 'Y' ?'checked':''}"/>><i></i>신체적 치료
										</label>
									</td>
									<td colspan="7">
										<div class="inline-group">
											<label class="input col" style="width:calc(100% - 58px);">
												<input type="text" class="resetCure loadvalue" name="diseaseNm1" value="<c:out value='${result.DISEASE_NM1}'/>">
											</label>
										</div>
									</td>
									<td colspan="2">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" class="resetCure loadvalue" name="medicationAt1" value="Y" <c:out value="${result.MEDICATION_AT1 eq 'Y' ?'checked':''}"/>><i></i>유
											</label>
											<label class="radio">
												<input type="radio" class="resetCure loadvalue" name="medicationAt1" value="N" <c:out value="${result.MEDICATION_AT1 eq 'N' ?'checked':''}"/>><i></i>무
											</label>
										</div>
									</td>
									<td colspan="5">
										<div class="inline-group">
											<c:forEach var="cd" items="${codeMap.NCTS73 }">
												<label class="radio">
													<input type="radio" class="resetCure loadvalue" name="treatmentAt1" value="<c:out value='${cd.CODE }'/>" <c:out value="${result.TREATMENT_AT1 eq cd.CODE ? 'checked':''}"/>><i></i><c:out value="${cd.CODE_NM }"/>
												</label>
											</c:forEach>
										</div>
									</td>
								</tr>
								<tr>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" class="resetCure loadvalue" name="historyAt4" value="Y" <c:out value="${result.HISTORY_AT4 eq 'Y' ?'checked':''}"/>><i></i>정신과적 치료
										</label>
									</td>
									<td colspan="7">
											<div class="inline-group">
											<label class="input col" style="width:calc(100% - 58px);">
												<input type="text" class="resetCure loadvalue" name="diseaseNm2" value="<c:out value='${result.DISEASE_NM2}'/>">
											</label>
										</div>
									</td>
									<td colspan="2">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" class="resetCure loadvalue" name="medicationAt2" value="Y" <c:out value="${result.MEDICATION_AT2 eq 'Y' ?'checked':''}"/>><i></i>유
											</label>
											<label class="radio">
												<input type="radio" class="resetCure loadvalue" name="medicationAt2" value="N" <c:out value="${result.MEDICATION_AT2 eq 'N' ?'checked':''}"/>><i></i>무
											</label>
										</div>
									</td>
									<td colspan="5">
										<div class="inline-group">
											<c:forEach var="cd" items="${codeMap.NCTS73 }">
												<label class="radio">
													<input type="radio" class="resetCure loadvalue" name="treatmentAt2" value="<c:out value='${cd.CODE }'/>" <c:out value="${result.TREATMENT_AT2 eq cd.CODE ? 'checked':''}"/>><i></i><c:out value="${cd.CODE_NM }"/>
												</label>
											</c:forEach>
										</div>
									</td>
								</tr>
								<tr>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" class="resetCure loadvalue" name="historyAt5" value="Y" <c:out value="${result.HISTORY_AT5 eq 'Y' ?'checked':''}"/>><i></i>사례관리 및 심리지원(민간센터, 정신건강복지센터, 복지관, 국가트라우마센터 등)
										</label>
									</td>
									<td colspan="7">
											<div class="inline-group">
												<label class="input col" style="width:calc(100% - 58px);">
													<input type="text" class="resetCure loadvalue" name="diseaseNm3" value="<c:out value='${result.DISEASE_NM3}'/>">
												</label>
											</div>
									</td>
									<td colspan="2">
										<div class="inline-group">
											<label class="radio">
												<input type="radio" class="resetCure loadvalue" name="medicationAt3" value="Y" <c:out value="${result.MEDICATION_AT3 eq 'Y' ?'checked':''}"/>><i></i>유
											</label>
											<label class="radio">
												<input type="radio" class="resetCure loadvalue" name="medicationAt3" value="N" <c:out value="${result.MEDICATION_AT3 eq 'N' ?'checked':''}"/>><i></i>무
											</label>
										</div>
									</td>
									<td colspan="5">
										<div class="inline-group">
											<c:forEach var="cd" items="${codeMap.NCTS73 }">
												<label class="radio">
													<input type="radio" class="resetCure loadvalue" name="treatmentAt3" value="<c:out value='${cd.CODE }'/>>" <c:out value="${result.TREATMENT_AT3 eq cd.CODE ? 'checked':''}"/>><i></i>
													<c:choose>
														<c:when test="${cd.CODE eq '01'}">이용종결</c:when>
														<c:when test="${cd.CODE eq '02'}">이용중</c:when>
													</c:choose>
												</label>
											</c:forEach>
										</div>
									</td>
								</tr>
									<tr>
										<th rowspan="7">현재 생활상의<br>스트레스<br>
											<div>
												<label class="checkbox">
													<input type="checkbox" class="unknown loadvalue stressUnknown evlItem" data-type="stress" name="historyAt7" value="Y" <c:out value="${result.HISTORY_AT7 eq 'Y' ?'checked':''}"/>><i></i>미파악
												</label>
												<label class="checkbox">
													<input type="checkbox" class="unknown loadvalue stressUnknown evlItem" data-type="stress" name="historyAt6" value="Y" <c:out value="${result.HISTORY_AT6 eq 'Y' ?'checked':''}"/>><i></i>해당없음
												</label>
											</div>
										</th>
										<!-- <th colspan="19">
											<button class="noticeBtn btn btn-warning" type="button" id="noticeBtn" style="float: right;"><i class="fa fa-info-circle mr5" title="작성방법"></i>도움말</button>
										</th> -->
									</tr>
									<tr>
										<th colspan="3">
											경제
										</th>
										<td colspan="6">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress1" class="stressCk loadvalue" name="stress1" value="Y" <c:out value="${result.STRESS1 eq 'Y' ?'checked':''}"/>><i></i>경제적 손실 문제(실직,수입감소,개인물품 손망실 등)
												</label>                                                                                    
											</div>                                                                                  
										</td>
										<th colspan="3">
											가족
										</th>
										<td colspan="7">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress2" class="stressCk loadvalue" name="stress2" value="Y" <c:out value="${result.STRESS2 eq 'Y' ?'checked':''}"/>><i></i>재난으로 인한 가족 상실, 갈등, 폭력, 학대, 방임 등
												</label>                                                                                    
											</div>
										</td>
									</tr>
									<tr>
										<th colspan="3">
											지원/보상
										</th>
										<td colspan="6">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress3" class="stressCk loadvalue" name="stress3" value="Y" <c:out value="${result.STRESS3 eq 'Y' ?'checked':''}"/>><i></i>재난 대응·피해 지원 관련 서비스 불만족, 법적 분쟁
												</label>                                                                                    
											</div>                                                                                  
										</td>
										<th colspan="3">
											주변반응
										</th>
										<td colspan="7">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress4" class="stressCk loadvalue" name="stress4" value="Y" <c:out value="${result.STRESS4 eq 'Y' ?'checked':''}"/>><i></i>주변의 부정적인 반응, 낙인, 무관심
												</label>                                                                                    
											</div>
										</td>
									</tr>
									<tr>
										<th colspan="3">
											거주지
										</th>
										<td colspan="6">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress5" class="stressCk loadvalue" name="stress5" value="Y" <c:out value="${result.STRESS5 eq 'Y' ?'checked':''}"/>><i></i>임시대피소 및 거주지 관련 불편사항
												</label>                                                                                    
											</div>                                                                                  
										</td>
										<th colspan="3">
											여가
										</th>
										<td colspan="7">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress6" class="stressCk loadvalue" name="stress6" value="Y" <c:out value="${result.STRESS6 eq 'Y' ?'checked':''}"/>><i></i>여가 및 휴식 활동의 중단 또는 어려움
												</label>                                                                                    
											</div>
										</td>
									</tr>
									<tr>
										<th colspan="3">
											건강
										</th>
										<td colspan="6">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress7" class="stressCk loadvalue" name="stress7" value="Y" <c:out value="${result.STRESS7 eq 'Y' ?'checked':''}"/>><i></i>신체 건강 악화 및 부상 회복 지연 등에 대한 염려
												</label>                                                                                    
											</div>                                                                                  
										</td>
										<th colspan="3">
											인식변화
										</th>
										<td colspan="7">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress8" class="stressCk loadvalue" name="stress8" value="Y" <c:out value="${result.STRESS8 eq 'Y' ?'checked':''}"/>><i></i>자신 및 세상에 대한 비관적인 생각과 전망
												</label>                                                                                    
											</div>
										</td>
									</tr>
									<tr>
										<th colspan="3">
											교육
										</th>
										<td colspan="6">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress9" class="stressCk loadvalue" name="stress9" value="Y" <c:out value="${result.STRESS9 eq 'Y' ?'checked':''}"/>><i></i>학업 중단 및 교육 기회 박탈 관련 문제
												</label>                                                                                    
											</div>                                                                                  
										</td>
										<th colspan="3">
											개인정보
										</th>
										<td colspan="7">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress10" class="stressCk loadvalue" name="stress10" value="Y" <c:out value="${result.STRESS10 eq 'Y' ?'checked':''}"/>><i></i>개인정보 보호 및 유출 관련 문제
												</label>                                                                                    
											</div>
										</td>
									</tr>
									<tr>
										<th colspan="3">
											미디어
										</th>
										<td colspan="6">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress11" class="stressCk loadvalue" name="stress11" value="Y" <c:out value="${result.STRESS11 eq 'Y' ?'checked':''}"/>><i></i>부정적인 언론 및 미디어에 대한 직·간접 노출
												</label>                                                                                    
											</div>                                                                                  
										</td>
										<th colspan="3">
											기타
										</th>
										<td colspan="7">
											<div class="inline-group m0">                                                                                
												<label class="checkbox">                                                                  
													<input type="checkbox" id="stress12" class="stressCk loadvalue" name="stress12" value="Y" <c:out value="${result.STRESS12 eq 'Y' ?'checked':''}"/>><i></i>기타내용 서술
												</label>   
												<label class="input dInblock" style="width:calc(100% - 60px);">
														<input type="text" class="stressCk loadvalue" id="stress10Detail" name="stress10Detail" value="<c:out value='${result.STRESS10_DETAIL}'/>" >
												</label>                                                                                  
											</div>
										</td>
									</tr>
								<tr>
									<th rowspan="6">마음건강평가
										<button class="btn btn-primary evalBtn col" id="evalImport" type="button" style="width:100%; margin-bottom:5px;"><i class="fa fa-info-circle mr5"></i>불러오기</button>
										<button class="btn btn-primary evalBtn col" id="evalInsert" type="button" style="width:100%"><i class="fa fa-info-circle mr5"></i>직접입력</button>
									</th>
									<th>척도</th>
									<th colspan="2">결과</th>
									<th colspan="2">위험요인</th>
									<th colspan="2">여부</th>
									<th rowspan="10" colspan="2">필요한 지원</th>
									<th colspan="5">내용</th>
									<th>정보제공</th>
									<th colspan="4">기관연계</th>
								</tr>	
								<tr>
									<th class="">P4(자살)</th>
									<td colspan="2">
										<label class="select w80 col">
											<select id="p4" name="p4" class="evlItem loadvalue">
												<option value="">선택</option>
												<option value="1" <c:out value="${result.P4 eq '1' or result.P4 eq '2'? 'selected':''}"/>>정상</option>
												<option value="3" <c:out value="${result.P4 eq '3'? 'selected':''}"/>>임상군</option>
											</select><i></i>
										</label>
									</td>
									<th colspan="2">정신과적 과거력</th>
									<td colspan="2">
										<label class="select w60 col">
											<select id="psyHistory" name="psyHistory" class="riskSum loadvalue">
												<option value="">선택</option>
												<option value="1" <c:out value="${result.PSY_HISTORY eq '1'? 'selected':''}"/>>있음</option>
												<option value="2" <c:out value="${result.PSY_HISTORY eq '2'? 'selected':''}"/>>없음</option>
												<option value="3" <c:out value="${result.PSY_HISTORY eq '3'? 'selected':''}"/>>모름</option>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="supportAt1" value="Y" <c:out value="${result.SUPPORT_AT1 eq 'Y' ?'checked':'' }"/>><i></i>
										물질적·경제적 지원<br>(생활 필수품,주거급여,생계급여,의료급여,교육급여 등)
										</label>
									</td>
									<td>
										<label class="checkbox only">
											<input type="checkbox" name="supportProv1" value="Y"<c:out value=" ${result.SUPPORT_PROV1 eq 'Y' ?'checked':'' }"/>><i></i>
										</label>
									</td>
									<td colspan="4"></td>
								</tr>
								
								<tr>
									<th class="">PC-PTSD</th>
									<!-- <th class="evalStartBtn">PC-PTSD</th> -->
									<td colspan="2">
										<label class="input w40 col">
											<input type="text" class="evalSum loadvalue" data-type="PC_PTSD" id="pcPtsd" name="pcPtsd" value="<c:out value='${result.PC_PTSD }'/>" >
										</label>
										<label class="select w80 col ml5">
											<select id="evalRs02" name="evalRs02" class="evlItem loadvalue" disabled>
												<option value="">선택</option>
												<option value="1">정상</option>
												<option value="2">임상군</option>
											</select><i></i>
										</label>
									</td>
									<th colspan="2">과거 외상 경험</th>
									<td colspan="2">
										<label class="select w60 col">
											<select id="pastTraExper" name="pastTraExper" class="riskSum loadvalue">
												<option value="">선택</option>
												<option value="1" <c:out value="${result.PAST_TRA_EXPER eq '1'? 'selected':''}"/>>있음</option>
												<option value="2" <c:out value="${result.PAST_TRA_EXPER eq '2'? 'selected':''}"/>>없음</option>
												<option value="3" <c:out value="${result.PAST_TRA_EXPER eq '3'? 'selected':''}"/>>모름</option>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="supportAt2" class="loadvalue" value="Y" <c:out value="${result.SUPPORT_AT2 eq 'Y' ?'checked':'' }"/>><i></i>
											비정신과적 의료 지원 (신체적 치료, 건강검진 등)
										</label>	
									</td>
									<td>
										<label class="checkbox only">
											<input type="checkbox" name="supportProv2" class="loadvalue" value="Y" <c:out value="${result.SUPPORT_PROV2 eq 'Y' ?'checked':'' }"/>><i></i>
										</label>
									</td>
									<td colspan="4"></td>
								</tr>
								
								<tr>
									<th class="">PHQ-9</th>
									<td colspan="2">
										<label class="input w40 col">
											<input type="text" class="evalSum loadvalue" data-type="PHQ_9" id="phq9" name="phq9" value="<c:out value='${result.PHQ_9 }'/>>" >
										</label>
										<label class="select w80 col ml5">
											<select id="evalRs03" name="evalRs03" class="evlItem loadvalue" disabled>
												<option value="">선택</option>
												<option value="1">정상</option>
												<option value="2">임상군</option>
											</select><i></i>
										</label>
									</td>
									<th colspan="2">현재 생활상의 스트레스</th>
									<td colspan="2">
										<label class="select w60 col">
											<select id="stress" name="stress" class="riskSum loadvalue">
												<option value="">선택</option>
												<option value="1" <c:out value="${result.STRESS eq '1'? 'selected':''}"/>>있음</option>
												<option value="2" <c:out value="${result.STRESS eq '2'? 'selected':''}"/>>없음</option>
												<option value="3" <c:out value="${result.STRESS eq '3'? 'selected':''}"/>>모름</option>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" name="supportAt3" class="loadvalue" value="Y" <c:out value="${result.SUPPORT_AT3 eq 'Y' ?'checked':'' }"/>><i></i>
										정신의학적 지원 (약물치료 등 정신건강의학과 진료)
										</label>	
									</td>
									<td>
										<label class="checkbox only">
											<input type="checkbox" name="supportProv3" class="loadvalue" value="Y" <c:out value="${result.SUPPORT_PROV3 eq 'Y' ?'checked':'' }"/>><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="select w80 col">
											<select id="supportConn3" name="supportConn3" class="loadvalue">
												<option value="">선택</option>
												<option value="99" <c:out value="${result.SUPPORT_CONN3 eq '99' ?'selected':'' }"/>>해당없음</option>
												<option value="01" <c:out value="${result.SUPPORT_CONN3 eq '01' ?'selected':'' }"/>>동의</option>
												<option value="02" <c:out value="${result.SUPPORT_CONN3 eq '02' ?'selected':'' }"/>>비동의</option>
											</select><i></i>
										</label>
									</td>
								</tr>
								
								<tr>
									<th class="">GAD-7</th>
									<!-- <th class="evalStartBtn">GAD-7</th> -->
									<td colspan="2">
										<label class="input w40 col ">
											<input type="text" class="evalSum loadvalue" data-type="GAD_7" id="gad7" name="gad7" value="<c:out value='${result.GAD_7 }'/>>" >
										</label>
										<label class="select w80 col ml5">
											<select id="evalRs04" name="evalRs04" class="evlItem loadvalue" disabled>
												<option value="">선택</option>
												<option value="1">정상</option>
												<option value="2">임상군</option>
											</select><i></i>
										</label>
									</td>
									<th colspan="2">지지체계의 취약성</th>
									<td colspan="2">
										<label class="select w60 col">
											<select id="supportVulner" name="supportVulner" class="riskSum loadvalue">
												<option value="">선택</option>
												<option value="1" <c:out value="${result.SUPPORT_VULNER eq '1'? 'selected':''}"/>>있음</option>
												<option value="2" <c:out value="${result.SUPPORT_VULNER eq '2'? 'selected':''}"/>>없음</option>
												<option value="3" <c:out value="${result.SUPPORT_VULNER eq '3'? 'selected':''}"/>>모름</option>
											</select><i></i>
										</label>
									</td>
									<td colspan="5">
										<label class="checkbox">
											<input type="checkbox" class="loadvalue" name="supportAt4" value="Y" <c:out value="${result.SUPPORT_AT4 eq 'Y' ?'checked':'' }"/>><i></i>
										심리적 지원 (상담, 심리치료, 사례관리 등)
										</label>
									</td>
									<td>
										<label class="checkbox only">
											<input type="checkbox" class="loadvalue" name="supportProv4" value="Y" <c:out value="${result.SUPPORT_PROV4 eq 'Y' ?'checked':'' }"/>><i></i>
										</label>
									</td>
									<td colspan="4">
										<label class="select w80 col">
											<select id="supportConn4" name="supportConn4" class="loadvalue">
												<option value="">선택</option>
												<option value="99" <c:out value="${result.SUPPORT_CONN4 eq '99' ?'selected':'' }"/>>해당없음</option>
												<option value="01" <c:out value="${result.SUPPORT_CONN4 eq '01' ?'selected':'' }"/>>동의</option>
												<option value="02" <c:out value="${result.SUPPORT_CONN4 eq '02' ?'selected':'' }"/>>비동의</option>
											</select><i></i>
										</label>
									</td>
								</tr>
								
								<tr>
									<th class="">PHQ-15</th>
									<td colspan="2">
										<label class="input w40 col">
											<input type="text" class="evalSum loadvalue" data-type="PHQ_15" id="phq15" name="phq15" value="<c:out value='${result.PHQ_15 }'/>>" >
										</label>
										<label class="select w80 col ml5">
											<select id="evalRs05" name="evalRs05" class="evlItem loadvalue" disabled>
												<option value="">선택</option>
												<option value="1">정상</option>
												<option value="2">임상군</option>
											</select><i></i>
										</label>
									</td>
									<th colspan="2">합계</th>
									<td colspan="2" class="inspecSum"><c:out value="${result.INSPEC_SUM }"/></td>
									<td colspan="10"></td>
								</tr>
								
								<tr>
									<th rowspan="4">선별결과</th>
									<td colspan="7">
										<div class="inline-group col evlItem">
											<input type='hidden' id="inspecSum" name="inspecSum"  value="">
											<label class="radio">
												<input type="radio" name="inspecResult" class="loadvalue"  value="1" ><i></i>정상군
											</label>
											<label class="radio">
												<input type="radio" name="inspecResult" class="loadvalue"  value="2" ><i></i>관심군
											</label>
											<label class="radio">
												<input type="radio" name="inspecResult" class="loadvalue"  value="3" ><i></i>고위험군
											</label>
										</div>
									</td>
									<th rowspan="4">연계기관<br>
										<div class="dInblock">
											<label class="radio">
												<input type="radio" name="supportAgency" value="0"  class="loadvalue" data-type="supportAgency" <c:out value="${result.SUPPORT_AGENCY eq '0' ? 'checked' :'' }"/>><i></i>없음
											</label>
										</div></th>
									<td colspan="9">
										<div class="inline-group col textControl">
											<label class="radio w110" >
												<input type="radio" name="supportAgency" value="01"  class="open loadvalue" <c:out value="${result.SUPPORT_AGENCY eq '01' ?'checked':'' }"/>><i></i>정신의료기관
											</label>
											<label class="input w150 col ml6">
												<input type="text" name="supportAgencyDetail01" class="resetSupportAgency loadvalue radioInput supportAgencyDetail" value="<c:out value='${result.SUPPORT_AGENCY_DETAIL_01}'/>>" <c:out value="${result.SUPPORT_AGENCY eq '01' ? '':'readonly' }"/> placeholder="정신의료기관 상세명">
											</label>											
										</div>
									</td>
								</tr>
								
								<tr>
									<th rowspan="3">기준</th>
									<th>고위험군</th>
									<td colspan="5">P4 ‘임상군’ (다른 조건 무관) 또는 3개 척도 이상에서 ‘임상군’</td>
									
									<td colspan="9">
										<div class="inline-group col textControl">
											<label class="radio w110">
												<input type="radio" name="supportAgency" value="04" class="open loadvalue" <c:out value="${result.SUPPORT_AGENCY eq '04' ?'checked':'' }"/>><i></i>트라우마센터
											</label>
											<label class="input w150 col ml6">
												<input type="text" name="supportAgencyDetail02" class="resetSupportAgency loadvalue radioInput supportAgencyDetail" value="<c:out value='${result.SUPPORT_AGENCY_DETAIL_02}'/>" <c:out value="${result.SUPPORT_AGENCY eq '04' ? '':'readonly' }"/> placeholder="트라우마센터 상세명">
											</label>											
										</div>
									</td>
								</tr>	
								
								<tr>
									<th>관심군</th>
									<td colspan="5">1개 척도 이상에서 ‘임상군’</td>
									
									<td colspan="9">
										<div class="inline-group col textControl">
											<label class="radio w110">
												<input type="radio" name="supportAgency" value="02" class="open loadvalue" <c:out value="${result.SUPPORT_AGENCY eq '02' ?'checked':'' }"/>><i></i>정신건강복지센터
											</label>
											<label class="input w150 col ml6">
												<input type="text" name="supportAgencyDetail03" class="resetSupportAgency loadvalue radioInput supportAgencyDetail" value="<c:out value='${result.SUPPORT_AGENCY_DETAIL_03}'/>" <c:out value="${result.SUPPORT_AGENCY eq '02' ? '':'readonly' }"/> placeholder="정신건강복지센터 상세명">
											</label>											
										</div>
									</td>
								</tr>	
								
								<tr>
									<th>정상군</th>
									<td colspan="5">모든 척도에서 정상</td>
									
									<td colspan="9">
										<div class="inline-group col textControl">
											<label class="radio w110">
												<input type="radio" name="supportAgency" value="03" class="open loadvalue" <c:out value="${result.SUPPORT_AGENCY eq '03' ?'checked':'' }"/>><i></i>기타
											</label>
											<label class="input w150 col ml6">
												<input type="text" name="supportAgencyDetail" class="resetSupportAgency loadvalue radioInput supportAgencyDetail" value="<c:out value='${result.SUPPORT_AGENCY_DETAIL}'/>>" placeholder="연계기관 상세명">
											</label>
										</div>
									</td>
								</tr>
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