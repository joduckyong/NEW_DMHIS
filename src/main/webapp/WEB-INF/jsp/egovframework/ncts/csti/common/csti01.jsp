<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/JavaScript" src="<c:url value='/html/com/cmm/utl/ckeditor/ckeditor.js'/>?<c:out value='${currentTimeMillis}'/>"></script>
<script type="text/JavaScript" src="<c:url value='/js/egovframework/ckeditFun.js'/>"></script>
<script>
$(function(){
	// ckEditor Height 설정
	CKEDITOR.replace('cstiCn',{height : 200});
	
	var baseInfo = {
			lUrl : "/ncts/recvry2/itrvw/itrvwList.do",	
	}	
	
	var mntrngAtClear = function(){
		$("input[name='mntrngAt']").prop("checked",false);
		$("input[name='mntrngAt']").val("");
		$("input[name='mntrngAt']").val("");
		$("input[name='mntrngAt']").val("0")
	}
	
	$.saveLoadProc = function(){
		if(!confirm("저장하시겠습니까?")) return;
		
		makeSnapshot(document.iForm, "cstiCn");
		
		$("#iForm").ajaxForm({
			type: 'POST',
			url: "/ncts/recvry2/itrvw/itrvwProcess.do",
			dataType: "json",
			success: function(result) {
				alert(result.msg);
				if(result.success == "success") $.searchAction();
			}
        });
        $("#iForm").submit();
	}

	$.searchAction = function(){
		with(document.sForm){
			action = baseInfo.lUrl;
			submit();
		}
	}
	
	$.setValidation = function(){
		validator = $("#iForm").validate({
			ignore : "",
			rules: {
                cstiDe    				: {required       : ['상담일자']},
                cstiBeginTimeHour    	: {required       : ['상담시작시간']},
                cstiBeginTimeMin    	: {required       : ['상담시작분']},
                cstiEndTimeHour    		: {required       : ['상담종료시간']},
                cstiEndTimeMin    		: {required       : ['상담종료분']},
                cstiType    			: {required       : ['상담 형태']},
                counType    			: {required       : ['상담자 유형']},
                counTypeDetail   	 	: {required       : ['상담자 이름']},
                cstiCn    				: {required       : ['상담내용']},
				dgstType    			: {required       : ['재난유형']},
			    dgstDe    				: {required       : ['발생일시']},
                timeStage    			: {required       : ['시기단계']},
                experType    			: {required       : ['경험자구분']},
                registerAddress			: {required       : ['주소']},
                counPath				: {required       : ['상담경로']},
                supportType    			: {required       : ['지지체계']},
                cgiS 					: {required       : ['CGI-S']}
			}
		});
	}
	
	$.fn.dgstTypeClickEvt = function(){
		$(this).on("click",function(){
			var $this = $(this);
			var text = $("#dgstTable").find("input[name='dgstTypeDetail']");
			var gubun = $("#dgstGubun");
			if($("#dgstTable").find("input[name='dgstTypeDetail']").size() > 0){
				$("#dgstTable").find("input[name='dgstTypeDetail']").attr("name","");	
			}
			
			if($this.data("type")==="etc"){
				$this.closest("td").find("input[type='text']").attr("name","dgstTypeDetail");
				$this.closest("td").find("input[type='text']").rules("add", {required       : ['기타']});
			}
			
			if($this.hasClass("dgst01")===true) gubun.val("01");
			else if($this.hasClass("dgst02")===true) gubun.val("02");
			else if($this.hasClass("dgst03")===true) gubun.val("03");
			
		})
	}
	
	$.fn.evalStartBtnBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){	
			$.popAction.width = 1500;
			$.popAction.height = 900;
			$.popAction.target = "popup01";
			$.popAction.url = "/ncts/eval/evalProgress.do";
			$.popAction.form = document.popForm;
			$.popAction.init();
		})
	}
	
	$.fn.riskSumOnChangeEvt = function(){
		var _this = $(this);
		_this.on("change", function(){
			var sum=0;
			$(".riskSum").each(function(){
				var $this = $(this);
				if($this.is(":checked")==true){
					if($this.val()=='1') sum++;
				}
			})
			$("#inspecSum").val(sum);
			if($("input[name='p4']").is(":checked") && $("input[name='pcPtsd']").is(":checked") && $("input[name='phq9']").is(":checked") && $("input[name='phq15']").is(":checked") && $("input[name='gad7']").is(":checked")){
				$.inspecResult();
			}
		})
	}
	
	$.loadEvalResult = function(){
		$.ajax({
			type: 'POST',
			url: "/ncts/csti/selectEvalResult.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				if(data.success == "success"){
					
					if(data.rs.P4_SCORE==4)             $(".inspecChk_0 input[id=p4]").val(4);
					else if(data.rs.P4_SCORE==2)        $(".inspecChk_0 input[id=p4]").val(2);
					else if(data.rs.P4_SCORE==1)        $(".inspecChk_0 input[id=p4]").val(1);
					else if(data.rs.P4_SCORE==null || data.rs.P4_SCORE==0)     $(".inspecChk_0 input[id=p4]").val(0);
					
					if(data.rs.PHQ_9_SCORE==4)          $(".inspecChk_0 input[id=phq9]").val(4);
					else if(data.rs.PHQ_9_SCORE==3)     $(".inspecChk_0 input[id=phq9]").val(3);
					else if(data.rs.PHQ_9_SCORE==2)     $(".inspecChk_0 input[id=phq9]").val(2);
					else if(data.rs.PHQ_9_SCORE==1)     $(".inspecChk_0 input[id=phq9]").val(1);
					else if(data.rs.PHQ_9_SCORE==null || data.rs.PHQ_9_SCORE==0)  $(".inspecChk_0 input[id=phq9]").val(0);
					
					if(data.rs.PG_13_SCORE==4)          $(".inspecChk_0 input[id=pg13]").val(4);
					else if(data.rs.PG_13_SCORE==1)     $(".inspecChk_0 input[id=pg13]").val(1);
					else if(data.rs.PG_13_SCORE==null || data.rs.PG_13_SCORE==0)  $(".inspecChk_0 input[id=pg13]").val(0);
					
					if(data.rs.IES_R_SCORE==4)          $(".inspecChk_0 input[id=ies_r]").val(4);
					else if(data.rs.IES_R_SCORE==2)     $(".inspecChk_0 input[id=ies_r]").val(2);
					else if(data.rs.IES_R_SCORE==1)     $(".inspecChk_0 input[id=ies_r]").val(1);
					else if(data.rs.IES_R_SCORE==null || data.rs.IES_R_SCORE==0)  $(".inspecChk_0 input[id=ies_r]").val(0);
					
					if(data.rs.GAD_7_SCORE == 4)      $(".inspecChk_0 input[id=gad7]").val(4);
					else if(data.rs.GAD_7_SCORE == 3) $(".inspecChk_0 input[id=gad7]").val(3);
					else if(data.rs.GAD_7_SCORE ==2)  $(".inspecChk_0 input[id=gad7]").val(2);
					else if(data.rs.GAD_7_SCORE ==1)  $(".inspecChk_0 input[id=gad7]").val(1);
					else if(data.rs.GAD_7_SCORE==null || data.rs.GAD_7_SCORE==0)  $(".inspecChk_0 input[id=gad7]").val(0);
					
					if(data.rs.ISI_SCORE == 4)      $(".inspecChk_0 input[id=isi]").val(4);
					else if(data.rs.ISI_SCORE == 3) $(".inspecChk_0 input[id=isi]").val(3);
					else if(data.rs.ISI_SCORE == 2)  $(".inspecChk_0 input[id=isi]").val(2);
					else if(data.rs.ISI_SCORE == 1)  $(".inspecChk_0 input[id=isi]").val(1);
					else if(data.rs.ISI_SCORE==null || data.rs.ISI_SCORE==0)  $(".inspecChk_0 input[id=isi]").val(0);
					
					if(data.rs.PSS_SCORE == 4)      $(".inspecChk_0 input[id=pss]").val(4);
					else if(data.rs.PSS_SCORE == 3) $(".inspecChk_0 input[id=pss]").val(3);
					else if(data.rs.PSS_SCORE == 2) $(".inspecChk_0 input[id=pss]").val(2);
					else if(data.rs.PSS_SCORE == 1)  $(".inspecChk_0 input[id=pss]").val(1);
					else if(data.rs.PSS_SCORE==null || data.rs.PSS_SCORE==0)  $(".inspecChk_0 input[id=pss]").val(0);
					
					if(data.rs.PHQ_15_SCORE == 4)      $(".inspecChk_0 input[id=phq15]").val(4);
					else if(data.rs.PHQ_15_SCORE == 3) $(".inspecChk_0 input[id=phq15]").val(3);
					else if(data.rs.PHQ_15_SCORE == 2)  $(".inspecChk_0 input[id=phq15]").val(2);
					else if(data.rs.PHQ_15_SCORE == 1)     $(".inspecChk_0 input[id=phq15]").val(1);
					else if(data.rs.PHQ_15_SCORE == null || data.rs.PHQ_15_SCORE==0)     $(".inspecChk_0 input[id=phq15]").val(0);
					
					if(data.rs.AUDIT_C_SCORE == 4)      $(".inspecChk_0 input[id=audit_c]").val(4);
					else if(data.rs.AUDIT_C_SCORE == 3)  $(".inspecChk_0 input[id=audit_c]").val(3);
					else if(data.rs.AUDIT_C_SCORE == 2)  $(".inspecChk_0 input[id=audit_c]").val(2);
					else if(data.rs.AUDIT_C_SCORE == 1)  $(".inspecChk_0 input[id=audit_c]").val(1);
					else if(data.rs.AUDIT_C_SCORE==null || data.rs.AUDIT_C_SCORE==0)  $(".inspecChk_0 input[id=audit_c]").val(0);
					
					if(data.rs.FSSQ_SCORE>=30)      $(".inspecChk_0 input[id=fssq]").val(1);
					else if(data.rs.FSSQ_SCORE>=0)  $(".inspecChk_0 input[id=fssq]").val(2);
					else if(data.rs.FSSQ_SCORE==null)  $(".inspecChk_0 input[id=fssq]").val(0);
					
					if(data.rs.CD_RISC_SCORE>=70)      $(".inspecChk_0 input[id=cd_risc]").val(1);
					else if(data.rs.CD_RISC_SCORE>=0)  $(".inspecChk_0 input[id=cd_risc]").val(2);
					else if(data.rs.CD_RISC_SCORE==null)  $(".inspecChk_0 input[id=cd_risc]").val(0);
					
					
					
				}                              
			}                                 
		})                                  
	}                                      
	
	$.fn.reginoUpdate = function(){
		var _this=$(this);
		_this.on("click", function(){
			var $this=$(this);
			$(".registerNo").removeAttr("readonly");
			$("#reginoChk").css("display","block");
			$("#reginoUpdate").css("display","none");
			$("#reginoCancel").css("display","block"); 
			$("#reginoCancel").reginoCancel();
		});
	}
	
	$.fn.reginoCancel = function(){
		var _this=$(this);
		_this.on("click", function(){
			var $this=$(this);
			$(".registerNo").prop('readonly', true);
			$("#reginoChk").css("display","none");
			$("#reginoUpdate").css("display","block");
			$("#reginoCancel").css("display","none");
			$(".registerNo").val($("#registerNo2").val());
		});
	}
	
	$.fn.reginoChkBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			$.ajax({
				type: 'POST',
				url: "/ncts/recvry2/regist/selectreginoDupChk.do",
				data: $("#iForm").serialize(),
				dataType: "json",
				success: function(data) {
					if(data.success == "success"){
						if($(".onlyNum2").val().length == 15){
						 if(data.rsType == "01"){
							 alert("중복된 식별코드가 없습니다.");
							$("#dupChk").val("Y");
						}else if(data.rsType == "02"){
							if(!confirm("기존에 등록된 식별코드가 있습니다.\n 새로 등록하시겠습니까?")) return;
							$(".registerNo").val("");
						} 							
						}else{
							alert("15자리의 식별코드를 입력해주세요");
							return;
						}
					}
				}
			})
		})
	}
	
	$.fn.closingTypeChkBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click",function(){
			if($('input:radio[name=closingType]:checked').val() == 01 || $('input:radio[name=closingType]:checked').val() == 02 || $('input:radio[name=closingType]:checked').val() == 03){
				$('input:radio[name=cstiGroupType]').prop("checked",false);
				$("input[name='mntrngAt'][value='Y']").prop("checked", true);
			}
		})
	}
	
	$.fn.cstiGroupTypeChkBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click",function(){
			if($('input:radio[name=cstiGroupType]:checked').val() == 1 || $('input:radio[name=cstiGroupType]:checked').val() == 2){
				$('input:radio[name=closingType]').prop("checked",false);
				$('input:radio[name=mntrngAt]').prop("checked",false);
			}
		})
	}
	
	$.fn.CheckListChkBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click",function(){
			if($("input[name=psyHistory]:checked").val() == 3){
				   $("input[name='inspecResult']").attr("checked",false);
				}
		})
	}
	
	$.fn.CheckListChkBtnOnClickEvt2 = function(){
		var _this = $(this);
		_this.on("click",function(){
			if($("input[name=pastTraExper]:checked").val() == 3){
				   $("input[name='inspecResult']").attr("checked",false);
				}
		})
	}
	
	$.fn.CheckList1ChkBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click",function(){
			if($("input[name=psyHistory]:checked").val() != 3 && $("input[name=psyHistory]:checked").val() != ""){
					$.loadEvalResult();
				}
		})
	}
	
	$.fn.CheckList2ChkBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click",function(){
			if($("input[name=pastTraExper]:checked").val() != 3 && $("input[name=psyHistory]:checked").val() != ""){
					$.loadEvalResult();
				}
		})
	}
	
	
	$.fn.medicalEquipment02ChkBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click",function(){
			if($('input:checkbox[name=medicalEquipment02]:checked').val() == 'Y' ){
				$(".medicalEquipment02Num").css("display","block");
			}else{
				$(".medicalEquipment02Num").css("display","none");
				//$(".medicalEquipment02Num #progrsSn").val(0);
			}
		})
	}
	
	$.initLoadView = function(){
		
		$.setValidation();
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });	
		$("input[name='dgstType']").dgstTypeClickEvt();
		$(".onlyNum").onlyNumber(2);
		$(".onlyNum2").onlyNumber(15);
		$(".evalStart").evalStartBtnBtnOnClickEvt();
		$(".riskSum").riskSumOnChangeEvt();
		$("#reginoUpdate").reginoUpdate();
		$("#reginoChk").reginoChkBtnOnClickEvt();
		$.loadEvalResult();
		$('input:radio[name=closingType]').closingTypeChkBtnOnClickEvt();
		$('input:radio[name=cstiGroupType]').cstiGroupTypeChkBtnOnClickEvt();
		 if($('input:radio[name=closingType]:checked').val() == 01 || $('input:radio[name=closingType]:checked').val() == 02){
			$('input:radio[name=cstiGroupType]').prop("checked",false);
			$("input[name='mntrngAt'][value='Y']").prop("checked", true);
		}else if($('input:radio[name=cstiGroupType]:checked').val() == 1 || $('input:radio[name=cstiGroupType]:checked').val() == 2){
			$('input:radio[name=closingType]').prop("checked",false);
			$('input:radio[name=mntrngAt]').prop("checked",false);
		} 
		 $("input[name=psyHistory]").CheckListChkBtnOnClickEvt();
		 $("input[name=pastTraExper]").CheckListChkBtnOnClickEvt2();
		 
		 $("input[name=psyHistory]").CheckList1ChkBtnOnClickEvt();
		 $("input[name=pastTraExper]").CheckList2ChkBtnOnClickEvt();
		 
		 if($("input[name=psyHistory]").val() == 3 || $("input[name=pastTraExper]").val() == 3){
			   $("input[name='inspecResult']").attr("checked",false);
			}
		
		 $('input:checkbox[name=medicalEquipment02]').medicalEquipment02ChkBtnOnClickEvt();
		 if($('input:checkbox[name=medicalEquipment02]:checked').val() == 'Y' ){
				$(".medicalEquipment02Num").css("display","block");
			}else{
				$(".medicalEquipment02Num").css("display","none");
				$(".medicalEquipment02Num #progrsSn").val(0);
			}
		 
		 $(".limitLength").on("keyup",function(){
			 console.log($(this).val().length);
			 if ($(this).val().length == $(this).attr("maxlength")) {
				 alert($(this).attr("maxlength")+"자 이하로 입력해주길 바랍니다."); 
				 }
			 });
	}
	
	$.initLoadView(); 
})
</script>
<form name="popForm" method="post"  class="smart-form"  >
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	<input type="hidden"  name="tmeSeq" value="<c:out value='${common.tmeSeq }'/>"/>
	<input type="hidden" id="centerCd" name="centerCd" value="<sec:authentication property="principal.centerId"/>" >
	<input type="hidden" id="resultSeq" name="resultSeq" value="<c:out value='${param.resultSeq }'/>" />
	<input type="hidden" id="registerSeq" name="registerSeq" value="<c:out value='${result.REGISTER_SEQ}'/>">
	<input type="hidden" id="registerNo" name="registerNo" value="<c:out value='${result.REGISTER_NO }'/>" />
	<input type="hidden" id="cstiSeq" name="cstiSeq" value="<c:out value='${param.cstiSeq }'/>" />
	<input type="hidden"  name="pageType" value="B"/>
</form>

<form name="iForm" id="iForm" method="post"  class="smart-form"  >
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	<input type="hidden" id="cstiCnSnapshot" name="cstiCnSnapshot">
	<input type="hidden" id="cstiSeq" name="cstiSeq" value="<c:out value='${param.cstiSeq }'/>" />
	<input type="hidden" id="tmeSeq" name="tmeSeq" value="<c:out value='${common.tmeSeq }'/>"/>
	<input type="hidden" id="centerCd" name="centerCd" value="<sec:authentication property="principal.centerId"/>" >
	<input type="hidden" id="resultSeq" name="resultSeq" value="<c:out value='${param.resultSeq }'/>" />
	<input type="hidden" id="registerSeq" name="registerSeq" value="<c:out value='${result.REGISTER_SEQ}'/>">
	<input type="hidden" id="registerNo2" value="<c:out value='${result.REGISTER_NO }'/>">
	<input type="hidden" id="sn" name="sn" value="<c:out value='${param.sn }'/>" />
	<input type="hidden" id="pageType" name="pageType" value="B"/>
	<input type="hidden" id="dupChk" value="N">
	<input type="hidden" name="atchFileId" value="<c:out value='${result.ATCH_FILE_ID }'/>">
	
	<table class="table table-bordered tb_type03 ev_table">
        <colgroup> 
			<col width="10%">
			<col width="20%">
			<col width="10%">
			<col width="25%">
			<col width="10%">
			<col width="25%">
		</colgroup>
        <tbody>
          <tr>
            <th>상담일자</th>
            <td>
            	<label class="input w120 col ml6"><i class="icon-append fa fa-calendar"></i>
					<input type="text" id="cstiDe" name="cstiDe" value="<c:out value='${result.CSTI_DE }'/>" class="date inputcal tt">
				</label>
            </td>
            <th>상담시간</th>
            <td colspan="3">
            	<label class="input w40 col ml6 mr5">
					<input type="text" class="onlyNum hh" id="cstiBeginTimeHour" name="cstiBeginTimeHour" value="<c:out value='${result.CSTI_BEGIN_TIME_HOUR }'/>" class="part_time" maxlength="2">
				</label>
				<label class="label col">:</label>
				<label class="input w40 col ml6 mr5"> 
					<input type="text" class="onlyNum mm" id="cstiBeginTimeMin" name="cstiBeginTimeMin"   value="<c:out value='${result.CSTI_BEGIN_TIME_MIN }'/>" class="part_time" maxlength="2">
				</label>
				<label class="label col">-</label>
				<label class="input w40 col ml6 mr5">
					<input type="text" class="onlyNum hh" id="cstiEndTimeHour" name="cstiEndTimeHour"     value="<c:out value='${result.CSTI_END_TIME_HOUR }'/>" class="part_time" maxlength="2">
				</label> 
				<label class="label col">:</label>
				<label class="input w40 col ml6 mr5">
					<input type="text" class="onlyNum mm" id="cstiEndTimeMin" name="cstiEndTimeMin"       value="<c:out value='${result.CSTI_END_TIME_MIN }'/>" class="part_time" maxlength="2">
				</label>
            </td>
          </tr>
          <tr>
            <th>상담형태</th>
            <td>
           		<div class="inline-group col">
					<label class="radio">
						<input type="radio" id="cstiType01" name="cstiType" value="01" <c:out value="${result.CSTI_TYPE eq 01 ? 'checked=checked':''}"/>><i></i>내소
					</label>
					<label class="radio">
						<input type="radio" id="cstiType02" name="cstiType" value="02" <c:out value="${result.CSTI_TYPE eq 02 ? 'checked=checked':''}"/>><i></i>전화
					</label>
					<label class="radio">
						<input type="radio" id="cstiType03" name="cstiType" value="03" <c:out value="${result.CSTI_TYPE eq 03 ? 'checked=checked':''}"/>><i></i>방문
					</label>
					<label class="radio">
						<input type="radio" id="cstiType04" name="cstiType" value="04" <c:out value="${result.CSTI_TYPE eq 04 ? 'checked=checked':''}"/>><i></i>간접상담
					</label>
					<label class="radio">
						<input type="radio" id="cstiType05" name="cstiType" value="05" <c:out value="${result.CSTI_TYPE eq 05 ? 'checked=checked':''}"/>><i></i>미접촉
					</label>
				</div>
			</td>
            <th>상담자</th>
            <td colspan="3">
            	<div class="inline-group col">
						<c:forEach var="list" items="${codeMap.NCTS10 }" varStatus="idx">
							<c:if test="${list.CODE ne '03' }">
							<label class="radio">
								<input type="radio" id="counType<c:out value='${list.CODE }'/>" name="counType" value="<c:out value='${list.CODE }'/>" <c:out value="${result.COUN_TYPE eq list.CODE ? 'checked=checked':''}"/>><i></i><c:out value="${list.CODE_NM }"/>
							</label>
							</c:if>
						</c:forEach>
						<label class="input w100 col">
							<input type="text" id="counTypeDetail2" class="limitLength" maxlength="6" name="counTypeDetail2" value="<c:out value='${result.COUN_TYPE_DETAIL2 }'/>">
						</label>
				<span class="mt7 ml5 col">성명 : </span>
				<label class="input w150 col ml6">
					<%-- <input type="text" id="counTypeDetail" name="counTypeDetail" value="${result.FRST_USER_NM }"> --%>
					<input type="text" id="counTypeDetail" name="counTypeDetail" value="<c:out value='${result.COUN_TYPE_DETAIL }'/><c:if test="${empty result.COUN_TYPE_DETAIL }"><sec:authentication property="principal.userNm"/></c:if>" readonly/>
				</label>
				</div>
            </td>
          </tr>
        </tbody>
    </table>
    <table class="table table-bordered tb_type03 ev_table mt7">
        <colgroup>
			<col width="10%">
			<col width="20%">
			<col width="10%">
			<col width="25%">
			<col width="10%">
			<col width="25%">
		</colgroup>
        <tbody>
          <tr>
            <th>이름</th>
            <td>
				<label class="input w150 col">
					<input type="text" id="registerNm" name="registerNm" value="<c:out value='${result.REGISTER_NM }'/>" readonly>
				</label>
            </td>
            <th>성별</th>
            <td>
           		<div class="inline-group col">
           			<c:forEach var="list" items="${codeMap.SYS02 }" varStatus="idx">
						<label class="radio">
							<input type="radio" id="registerGender<c:out value='${list.CODE }'/>" name="registerGender" value="<c:out value='${list.CODE }'/>" <c:out value="${result.REGISTER_GENDER eq list.CODE ? 'checked=checked':''}"/>csti01.jsp disabled><i></i><c:out value="${list.CODE_NM }"/>
						</label>
					</c:forEach>
				</div>
			</td>
			<th>생년월일</th>
            <td>
				<label class="input w150 col">
					<input type="text" id="registerBirthday" name="registerBirthday" value="<c:out value='${result.REGISTER_BIRTHDAY }'/>" readonly>
				</label>
			</td>
          </tr>
          <tr>
          	<th>식별코드</th>
            <td>
				<label class="input w150 col">
					<input type="text" class="registerNo onlyNum2" id="registerNo" name="registerNo"  value="<c:out value='${result.REGISTER_NO }'/>" readonly>
				</label>
				<button class="btn btn-primary fL" type="button" id="reginoChk" style="display:none;" readonly> <i> class="fa fa-search"></i> 중복확인</button>
					<button class="btn btn-primary fL" id="reginoUpdate" type="button">수정하기</button>
					<button class="btn btn-primary fL" id="reginoCancel" type="button" style="display:none">수정취소</button>
            </td>
            <th>연락처</th>
            <td colspan="3">
				<label class="input w200 col">
					<input type="text" id="registerHp1" name="registerHp1" value="<c:out value='${result.REGISTER_HP1 }'/>" readonly>
				</label>
            </td>
          </tr>
          <tr>
            <th>이메일</th>
            <td>
				<label class="input w100 col ml6 mr5">
					<input type="text" id="registerEmail1" name="registerEmail1" value="<c:out value='${result.REGISTER_EMAIL1 }'/>">
				</label>
				<label class="label col">@</label>
				<label class="input w100 col ml6 mr5">
					<input type="text" id="registerEmail2" name="registerEmail2" value="<c:out value='${result.REGISTER_EMAIL2 }'/>">
				</label>
            </td>
            <th>의료보장</th>
            <td colspan="3">
           		<div class="inline-group col">
           			<c:forEach var="list" items="${codeMap.NCTS28 }" varStatus="idx">
						<label class="radio">
							<input type="radio" id="medicalSupport<c:out value='${list.CODE }'/>" name="medicalSupport" value="<c:out value='${list.CODE }'/>" <c:out value="${result.MEDICAL_SUPPORT eq list.CODE ? 'checked=checked':''}"/>><i></i><c:out value="${list.CODE_NM }"/>
						</label>
					</c:forEach>
					<label class="input w300 col">
						<input type="text" class="limitLength" id="medicalSupportDetail" name="medicalSupportDetail" maxlength="20" value="<c:out value='${result.MEDICAL_SUPPORT_DETAIL }'/>">
					</label>
				</div>
			</td>
          </tr>
          <tr>
           <th>주소</th>
            <td>
				<label class="input w100 col">
					<select name="registerAddress" id="registerAddress" class="form-control">
					    <option value="">선택</option>
					    <option value="서울" <c:out value="${result.REGISTER_ADDRESS eq '서울'? 'selected=selected':''}"/>>서울</option>
					    <option value="경기" <c:out value="${result.REGISTER_ADDRESS eq '경기'? 'selected=selected':''}"/>>경기</option>
					    <option value="인천" <c:out value="${result.REGISTER_ADDRESS eq '인천'? 'selected=selected':''}"/>>인천</option>
					    <option value="대전" <c:out value="${result.REGISTER_ADDRESS eq '대전'? 'selected=selected':''}"/>>대전</option>
					    <option value="세종" <c:out value="${result.REGISTER_ADDRESS eq '세종'? 'selected=selected':''}"/>>세종</option>
					    <option value="대구" <c:out value="${result.REGISTER_ADDRESS eq '대구'? 'selected=selected':''}"/>>대구</option>
					    <option value="부산" <c:out value="${result.REGISTER_ADDRESS eq '부산'? 'selected=selected':''}"/>>부산</option>
					    <option value="울산" <c:out value="${result.REGISTER_ADDRESS eq '울산'? 'selected=selected':''}"/>>울산</option>
					    <option value="광주" <c:out value="${result.REGISTER_ADDRESS eq '광주'? 'selected=selected':''}"/>>광주</option>
					    <option value="강원" <c:out value="${result.REGISTER_ADDRESS eq '강원'? 'selected=selected':''}"/>>강원</option>
					    <option value="충북" <c:out value="${result.REGISTER_ADDRESS eq '충북'? 'selected=selected':''}"/>>충북</option>
					    <option value="충남" <c:out value="${result.REGISTER_ADDRESS eq '충남'? 'selected=selected':''}"/>>충남</option>
					    <option value="전북" <c:out value="${result.REGISTER_ADDRESS eq '전북'? 'selected=selected':''}"/>>전북</option>
					    <option value="전남" <c:out value="${result.REGISTER_ADDRESS eq '전남'? 'selected=selected':''}"/>>전남</option>
					    <option value="경북" <c:out value="${result.REGISTER_ADDRESS eq '경북'? 'selected=selected':''}"/>>경북</option>
					    <option value="경남" <c:out value="${result.REGISTER_ADDRESS eq '경남'? 'selected=selected':''}"/>>경남</option>
					    <option value="제주" <c:out value="${result.REGISTER_ADDRESS eq '제주'? 'selected=selected':''}"/>>제주</option>
					    <option value="해외" <c:out value="${result.REGISTER_ADDRESS eq '해외'? 'selected=selected':''}"/>>해외</option>
					</select>
				</label>
				<label class="input w100 col ml15">
					<input type="text" id="registerAddress2" name="registerAddress2" value="<c:out value='${result.REGISTER_ADDRESS2}'/>">
				</label>
            </td>
            <th>상담경로</th>
            <td colspan="3">
           		<div class="inline-group col">
           			<c:forEach var="list" items="${codeMap.NCTS29 }" varStatus="idx">
						<label class="radio">
							<input type="radio" id="counPath<c:out value='${list.CODE }'/>" name="counPath" value="<c:out value='${list.CODE }'/>" <c:out value="${result.COUN_PATH eq list.CODE ? 'checked=checked':''}"/>><i></i><c:out value="${list.CODE_NM }"/>
						</label>
					</c:forEach>
					<label class="input w100 col">
						<input type="text" class="limitLength" id="counPathDetail" name="counPathDetail" maxlength="20" value="<c:out value='${result.COUN_PATH_DETAIL }'/>">
					</label>
				</div>
			</td>
          </tr>
        </tbody>
    </table>
    <table class="table table-bordered tb_type03 ev_table mt7" id="dgstTable">
        <colgroup>
			<col width="10%">
			<col width="20%">
			<col width="10%">
			<col width="25%">
			<col width="10%">
			<col width="25%">
		</colgroup>
        <tbody>
          <tr>
            <th rowspan="4">재난유형</th>
            <td colspan="5">
            	<input type="hidden" id="dgstGubun" name="dgstGubun" value="<c:out value='${result.SE_SEQ}'/>">
            	<span class="col mr5 mt7">사회재난 : </span>
           		<div class="inline-group col">
					<label class="radio">
						<input type="radio" class="dgst01" id="dgstType01" name="dgstType" value="1" <c:out value="${result.SE_SEQ eq '1'? 'checked=checked':''}"/> disabled><i></i>화재
					</label>                              
					<label class="radio">                 
						<input type="radio" class="dgst01" id="dgstType02" name="dgstType" value="2" <c:out value="${result.SE_SEQ eq '2'? 'checked=checked':''}"/> disabled><i></i>교통사고
					</label>                              
					<label class="radio">                 
						<input type="radio" class="dgst01" id="dgstType03" name="dgstType" value="3" <c:out value="${result.SE_SEQ eq '3'? 'checked=checked':''}"/> disabled><i></i>붕괴
					</label>                              
					<label class="radio">                 
						<input type="radio" class="dgst01" id="dgstType04" name="dgstType" value="4" <c:out value="${result.SE_SEQ eq '4'? 'checked=checked':''}"/> disabled><i></i>감염병
					</label>
					<label class="radio">
						<input type="radio" class="dgst01" id="dgstType05" name="dgstType" value="5" <c:out value="${result.SE_SEQ eq '5'? 'checked=checked':''}"/> disabled><i></i>방사능
					</label>
					<label class="radio">                 
						<input type="radio" class="dgst01" id="dgstType06" name="dgstType" value="6" <c:out value="${result.SE_SEQ eq '6'? 'checked=checked':''}"/> disabled><i></i>유해화학
					</label>
					<label class="radio">
						<input type="radio" class="dgst01" id="dgstType07" name="dgstType" value="7" <c:out value="${result.SE_SEQ eq '7'? 'checked=checked':''}"/> disabled><i></i>기타
					</label>
					<c:if test="${result.SE_SEQ eq '7'}">
						<label class="input w150 col ml6">
							<input type="text" name="dgstTypeDetail" value="<c:out value='${result.SE_SEQ_DETAIL}'/>" readonly>
						</label>                              
					</c:if>
				</div>
			</td>
          </tr>
          <tr>
          	<td colspan="5">
          		<span class="col mr5 mt7 col">자연재난 : </span>
           		<div class="inline-group col">
					<label class="radio">
						<input type="radio" class="dgst02" id="dgstType08" name="dgstType" value="8" <c:out value="${result.SE_SEQ eq '8'? 'checked=checked':''}"/> disabled><i></i>지진
					</label>                             
					<label class="radio">                
						<input type="radio" class="dgst02" id="dgstType09" name="dgstType" value="9" <c:out value="${result.SE_SEQ eq '9'? 'checked=checked':''}"/> disabled><i></i>풍수해
					</label>
					<label class="radio">                
						<input type="radio" class="dgst02" id="dgstType10" name="dgstType" value="10" <c:out value="${result.SE_SEQ eq '10'? 'checked=checked':''}"/> disabled><i></i>기타
					</label> 
					<c:if test="${result.SE_SEQ eq '10'}">
						<label class="input w150 col ml6">
							<input type="text" name="dgstTypeDetail02" value="<c:out value='${result.SE_SEQ_DETAIL2}'/>" readonly>
						</label>      
					</c:if>                      
				</div>
          	</td>
          </tr>
          <tr>
          	<td colspan="5">
          		<span class="col mr5 mt7">기타재난 : </span>
           		<div class="inline-group col">
					<label class="radio">
						<input type="radio" class="dgst03" id="dgstType11" name="dgstType" value="11" data-type="etc"<c:out value="${result.SE_SEQ eq '11'? 'checked=checked':''}"/> disabled><i></i>기타
					</label>
				</div>
				<c:if test="${result.SE_SEQ eq '11'}">
				<label class="input w150 col ml6">
					<input type="text" name="dgstTypeDetail03" value="<c:out value='${result.SE_SEQ_DETAIL3}'/>" readonly>
				</label>
				</c:if>
         	</td>
          </tr>
          <tr>
          	<td colspan="5">
          		<span class="col mr5 mt7">상세내용: </span>
				<label class="input w400 col ml6">
					<input type="text" name="dgstTypeDetail04" class="limitLength" maxlength="50" value="<c:out value='${result.DGST_TYPE_DETAIL04}'/>">
				</label>
         	</td>
          </tr>
          <tr>
            <th>발생일시</th>
            <td>
            	<label class="input w120 col ml6"><i class="icon-append fa fa-calendar"></i>
					<input type="text" id="dgstDe" name="dgstDe" value="<c:out value='${result.DGST_DE }'/>" class="date inputcal tt">
				</label>
            </td>
            <th>발생지역 및 장소</th>
            <td>
				<label class="input w500 col ml6">
					<input type="text" id="dgstAreaPlace" name="dgstAreaPlace" value="<c:out value='${result.DGST_AREA_PLACE }'/>">
				</label>
            </td>
            
          </tr>
          <tr>
            <th>시기단계</th>
            <td colspan="5">
				<div class="inline-group col">
					<label class="radio">
						<input type="radio" id=timeStage01" name="timeStage" value="1"<c:out value="${result.TIME_STAGE eq '1'? 'checked=checked':''}"/>><i></i>급성기(1개월 이내)
					</label>                              
					<label class="radio">                 
						<input type="radio" id=timeStage02" name="timeStage" value="2"<c:out value="${result.TIME_STAGE eq '2'? 'checked=checked':''}"/>><i></i>아급성기(3개월 이내)
					</label>                              
					<label class="radio">                 
						<input type="radio" id=timeStage03" name="timeStage" value="3"<c:out value="${result.TIME_STAGE eq '3'? 'checked=checked':''}"/>><i></i>만성기(3개월 이후)
					</label>
				</div>
            </td>
          </tr>
          <tr>
            <th rowspan="2">경험자구분</th>
            <td colspan="5">
				<div class="inline-group col">
					<label class="radio">
						<input type="radio" id="experType01" name="experType" value="1"<c:out value="${result.REGISTER_REL1 eq '1'? 'checked=checked':''}"/>><i></i>본인
					</label>                               
					<label class="radio">                  
						<input type="radio" id="experType02" name="experType" value="2"<c:out value="${result.REGISTER_REL1 eq '2'? 'checked=checked':''}"/>><i></i>가족ㆍ지인
					</label>                               
					<label class="radio">                  
						<input type="radio" id="experType03" name="experType" value="3"<c:out value="${result.REGISTER_REL1 eq '3'? 'checked=checked':''}"/>><i></i>관련종사자
					</label>                               
					<label class="radio">                  
						<input type="radio" id="experType04" name="experType" value="4"<c:out value="${result.REGISTER_REL1 eq '4'? 'checked=checked':''}"/>><i></i>지역주민
					</label>                               
					<label class="radio">                  
						<input type="radio" id="experType05" name="experType" value="5"<c:out value="${result.REGISTER_REL1 eq '5'? 'checked=checked':''}"/>><i></i>기타
					</label>
					<label class="input w300 col">
						<input type="text" id="experTypeDetail2" class="limitLength" maxlength="30" name="experTypeDetail2" value="<c:out value='${result.REGISTER_REL_DETAIL01 }'/>">
					</label>
				</div>
            </td>
          </tr>
          <tr>
            <td colspan="5">
				<span class="mt7 mr5 col">상세내용 : </span>
				<label class="input w500 col">
					<input type="text" id="experTypeDetail" class="limitLength" maxlength="50" name="experTypeDetail" value="<c:out value='${result.EXPER_TYPE_DETAIL }'/>">
				</label>
            </td>
          </tr>
        </tbody>
    </table>
	<table class="table table-bordered tb_type03 ev_table mt7">
        <colgroup>
			<col width="20%">
			<col width="7%">
			<col width="13%">
			<col width="20%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
		</colgroup>
        <tbody>
          <tr>
            <th rowspan="2">트라우마<br>반 응</th>
            <th colspan="2">정신행동</th>
            <th>정서적</th>
            <th colspan="2">신체적</th>
            <th colspan="2">인지적</th>
          </tr>
          <tr>
            <td colspan="2">
            	<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction01" <c:out value="${result.MENTAL_REACTION01 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">극도의 혼미</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction02" <c:out value="${result.MENTAL_REACTION02 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">자해</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction07" <c:out value="${result.MENTAL_REACTION07 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">폭력적/충동적</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction03" <c:out value="${result.MENTAL_REACTION03 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">고립</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction08" <c:out value="${result.MENTAL_REACTION08 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">경계/의심</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction09" <c:out value="${result.MENTAL_REACTION09 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">회피/부인</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction04" <c:out value="${result.MENTAL_REACTION04 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">술을 이전보다 더 마심</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction05" <c:out value="${result.MENTAL_REACTION05 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">담배가 늘었음</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="mentalReaction06" <c:out value="${result.MENTAL_REACTION06 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">약물 사용이 늘었음</span><br><br>
			</td>
            <td>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction01" <c:out value="${result.EMOTIONAL_REACTION01 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">슬픔</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction06" <c:out value="${result.EMOTIONAL_REACTION06 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">죄책감</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction02" <c:out value="${result.EMOTIONAL_REACTION02 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">두려움</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction07" <c:out value="${result.EMOTIONAL_REACTION07 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">수치심</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction03" <c:out value="${result.EMOTIONAL_REACTION03 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">무기력</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction08" <c:out value="${result.EMOTIONAL_REACTION08 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">분노</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction04" <c:out value="${result.EMOTIONAL_REACTION04 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">절망</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction09" <c:out value="${result.EMOTIONAL_REACTION09 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">비참함</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction05" <c:out value="${result.EMOTIONAL_REACTION05 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">불안</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="emotionalReaction10" <c:out value="${result.EMOTIONAL_REACTION10 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">우울</span>
            </td>
            <td colspan="2">
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction01" <c:out value="${result.PHYSICAL_REACTION01 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">통증</span>
				<label class="input w200 col">
					<input type="text" id="physicalReaction01Detail" class="limitLength" maxlength="10" name="physicalReaction01Detail" value="<c:out value='${result.PHYSICAL_REACTION01_DETAIL}'/>">
				</label><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction02" <c:out value="${result.PHYSICAL_REACTION02 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">가슴이 답답함</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction03" <c:out value="${result.PHYSICAL_REACTION03 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">식욕증가/저하</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction04" <c:out value="${result.PHYSICAL_REACTION04 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">불면</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction05" <c:out value="${result.PHYSICAL_REACTION05 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">긴장</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction06" <c:out value="${result.PHYSICAL_REACTION06 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">메스꺼움</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction07" <c:out value="${result.PHYSICAL_REACTION07 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">피로</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction08" <c:out value="${result.PHYSICAL_REACTION08 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">과호흡</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="physicalReaction09" <c:out value="${result.PHYSICAL_REACTION09 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">소화불량</span>
            </td>
            <td colspan="2">
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="cognitiveReaction01" <c:out value="${result.COGNITIVE_REACTION01 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">자살사고</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="cognitiveReaction02" <c:out value="${result.COGNITIVE_REACTION02 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">판단력 저하</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="cognitiveReaction03" <c:out value="${result.COGNITIVE_REACTION03 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">악몽</span>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="cognitiveReaction04" <c:out value="${result.COGNITIVE_REACTION04 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">집중력 저하</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="cognitiveReaction05" <c:out value="${result.COGNITIVE_REACTION05 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">기억력 저하</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="cognitiveReaction06" <c:out value="${result.COGNITIVE_REACTION06 eq 'Y'? 'checked=checked':''}"/>value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">자꾸 떠오르는 끔찍한 장면의 이미지</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="cognitiveReaction07" <c:out value="${result.COGNITIVE_REACTION07 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
				</label>
				<span class="col mt7 ml30 mr5">중요한 사람의 죽음을 받아들이지 못함</span>
            </td>
          </tr>
          <tr>
            <th rowspan="2">지지체계</th>
            <th colspan="3">
            	<span class="col mt7 mr5">본인에게 도움을 줄 수 있는 사람이 있습니까?</span> 
            	<div class="inline-group col">
					<label class="radio">
						<input type="radio" id="supportType01" name="supportType" value="Y" <c:out value="${result.SUPPORT_TYPE eq 'Y'? 'checked=checked':''}"/>><i></i>예
					</label>
					<label class="radio">
						<input type="radio" id="supportType02" name="supportType" value="N" <c:out value="${result.SUPPORT_TYPE eq 'N'? 'checked=checked':''}"/>><i></i>아니요
					</label>
				</div>
			</th>
            <th rowspan="2">치료력</th>
            <td colspan="3">
           		<div class="inline-group col">
					<label class="checkbox">
						<input type="checkbox" id="cureHistory01" name="cureHistory" value="01" <c:out value="${result.CURE_HISTORY eq '01'? 'checked=checked':''}"/>><i></i>신체적 치료
					</label>
					<label class="checkbox">
						<input type="checkbox" id="cureHistory02" name="cureHistory2" value="02" <c:out value="${result.CURE_HISTORY2 eq '02'? 'checked=checked':''}"/>><i></i>정신과 치료
					</label>
					<label class="checkbox">
						<input type="checkbox" id="pcPtsdYn" name="pcPtsdYn" value="1" <c:out value="${result.PCPTSD_YN eq '1'? 'checked=checked':''}"/>><i></i>[PTSD 진단]
					</label>
				</div>
			</td>
          </tr>
          <tr>
            <td colspan="2">
            	<span class="col mt7 mr5">관계 : </span>
				<label class="input w250 col">
					<input type="text" id="supportExper" class="limitLength" maxlength="20"name="supportExper" value="<c:out value='${result.SUPPORT_EXPER}'/>">
				</label>
            </td>
            <td>
            	<span class="col mt7 mr5">연락처 : </span>
            	<label class="select w70 col">
					<select id="supportTel01" name="supportTel01">
						<option value="010" <c:out value="${result.SUPPORT_TEL01 eq '010'? 'selected=selected':''}"/>>010</option>
						<option value="011" <c:out value="${result.SUPPORT_TEL01 eq '011'? 'selected=selected':''}"/>>011</option>
						<option value="016" <c:out value="${result.SUPPORT_TEL01 eq '016'? 'selected=selected':''}"/>>016</option>
						<option value="017" <c:out value="${result.SUPPORT_TEL01 eq '017'? 'selected=selected':''}"/>>017</option>
						<option value="018" <c:out value="${result.SUPPORT_TEL01 eq '018'? 'selected=selected':''}"/>>018</option>
						<option value="019" <c:out value="${result.SUPPORT_TEL01 eq '019'? 'selected=selected':''}"/>>019</option>
					</select> <i></i>
				</label>
				<span class="col ml6 mr5 mt7">-</span>
				<label class="input w70 col">
					<input type="text" id="supportTel02" name="supportTel02" value="<c:out value='${result.SUPPORT_TEL02 }'/>">
				</label>
				<span class="col ml6 mr5 mt7">-</span>
				<label class="input w70 col">
					<input type="text" id="supportTel03" name="supportTel03" value="<c:out value='${result.SUPPORT_TEL03 }'/>">
				</label>
            </td>
            <td colspan="3">
            	<span class="col mt7 mr5">상세 내용 : </span>
				<label class="input w250 col">
					<input type="text" id="cureHistoryDetail" class="limitLength" maxlength="100" name="cureHistoryDetail" value="<c:out value='${result.CURE_HISTORY_DETAIL}'/>">
				</label>
            </td>
          </tr>
          <tr>
            <th>상담내용</th>
            <td colspan="7">
            	<textarea id="cstiCn" class="part_long board_contents" style="width: 100%; min-width: 100%;"><c:out value="${result.CSTI_CN }"/></textarea>
            </td>
          </tr>
        </tbody>
    </table>
    
    <table class="table table-bordered tb_type03 ev_table mt7">
        <colgroup>
			<col width="10%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
			<col width="10%">
		</colgroup>
        <tbody>
        	<tr>
	        	<th>위험요인</th>
	        	<th>있음</th>
	        	<th>없음</th>
	        	<th>모름</th>
	        	<th rowspan="5">현재<br>생활상의<br>스트레스</th>
	        	<td rowspan="5" colspan="5">
	        		<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress01" value="Y" <c:out value="${result.STRESS01 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">신체 및 심리 건강에 대한 염려</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress02" value="Y" <c:out value="${result.STRESS02 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">경제적 염려</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress03" value="Y" <c:out value="${result.STRESS03 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">직장/학업 복귀 관련</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress04" value="Y" <c:out value="${result.STRESS04 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">가족 내 갈등</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress05" value="Y" <c:out value="${result.STRESS05 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">지역 내 갈등</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress06" value="Y" <c:out value="${result.STRESS06 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">사회의 무관심/부정적 반응 </span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress07" value="Y" <c:out value="${result.STRESS07 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">법적분쟁</span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress08" value="Y" <c:out value="${result.STRESS08 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">피해복구·지원·보상관련 </span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress09" value="Y" <c:out value="${result.STRESS09 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">언론 접촉/신상 노출 관련 </span><br><br>
				<label class="checkbox checkboxCenter col">
					<input type="checkbox" name="stress10" value="Y" <c:out value="${result.STRESS10 eq 'Y'? 'checked=checked':''}"/>><i></i>
				</label>
				<span class="col mt7 ml30 mr5">기타 </span>
				<label class="input w150 col">
					<input type="text" id="stress10Detail" class="limitLength" maxlength="20" name="stress10Detail" value="<c:out value='${result.STRESS10_DETAIL }'/>">
				</label>
	        	</td>
        	</tr>
        	<tr>
	        	<th>정신과적 과거력</th>
	        	<td>
	        		<div class="ev_radio">
						<label class="radio">
							<input type="radio" class="riskSum" id="psyHistory01" name="psyHistory" value="2" <c:out value="${result.PSY_HISTORY eq '2'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                                                                
					</div>                                                                                                               
	        	</td>                                                                                                                    
	        	<td>                                                                                                                     
	        		<div class="ev_radio">                                                                                               
						<label class="radio">                                                                                            
							<input type="radio" class="riskSum" id="psyHistory02" name="psyHistory" value="1" <c:out value="${result.PSY_HISTORY eq '1'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                                                                
					</div>                                                                                                               
	        	</td>                                                                                                                    
	        	<td>                                                                                                                     
	        		<div class="ev_radio">                                                                                               
						<label class="radio">                                                                                            
							<input type="radio" class="riskSum" id="psyHistory03" name="psyHistory" value="3" <c:out value="${result.PSY_HISTORY eq '3'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                    
					</div>
	        	</td>
        	</tr>
        	<tr>
	        	<th>과거 외상 경험</th>
	        	<td>
	        		<div class="ev_radio">
						<label class="radio">
							<input type="radio" class="riskSum" id="pastTraExper01" name="pastTraExper" value="2" <c:out value="${result.PAST_TRA_EXPER eq '2'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                                                                
					</div>                                                                                                                   
	        	</td>                                                                                                                        
	        	<td>                                                                                                                         
	        		<div class="ev_radio">                                                                                                   
						<label class="radio">                                                                                                
							<input type="radio" class="riskSum" id="pastTraExper01" name="pastTraExper" value="1" <c:out value="${result.PAST_TRA_EXPER eq '1'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                                                                
					</div>                                                                                                                   
	        	</td>                                                                                                                        
	        	<td>                                                                                                                         
	        		<div class="ev_radio">                                                                                                   
						<label class="radio">                                                                                                
							<input type="radio" class="riskSum" id="pastTraExper01" name="pastTraExper" value="3" <c:out value="${result.PAST_TRA_EXPER eq '3'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                    
					</div>
	        	</td>
        	</tr>
        	<tr>
	        	<th>지지체계의 취약성</th>
	        	<td>
	        		<div class="ev_radio">
						<label class="radio">
							<input type="radio" class="riskSum" id="supportVulner01" name="supportVulner" value="1" <c:out value="${result.SUPPORT_VULNER eq '1'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                                                                
					</div>                                                                                                       
	        	</td>                                                                                                            
	        	<td>                                                                                                             
	        		<div class="ev_radio">                                                                                       
						<label class="radio">                                                                                    
							<input type="radio" class="riskSum" id="supportVulner02" name="supportVulner" value="2" <c:out value="${result.SUPPORT_VULNER eq '2'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                                                                
					</div>                                                                                                       
	        	</td>                                                                                                            
	        	<td>                                                                                                             
	        		<div class="ev_radio">                                                                                       
						<label class="radio">                                                                                    
							<input type="radio" class="riskSum" id="supportVulner03" name="supportVulner" value="3" <c:out value="${result.SUPPORT_VULNER eq '3'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                    
					</div>
	        	</td>
        	</tr>
        	<tr>
	        	<th class="evalStart" style="display:none">GAD-7</th>
	        	<td style="display:none">
	        		<div class="ev_radio">
						<label class="radio">
							<input type="radio" id="gad701" name="gad7" value="1" <c:out value="${result.GAD_7 eq '1'? 'checked=checked':''}"/> disabled><i></i>
						</label>                                                                                                                                                         
					</div>                                                                                                                
	        	</td>                                                                                                                     
	        	<td style="display:none">                                                                                                                      
	        		<div class="ev_radio">                                                                                                
						<label class="radio">                                                                                             
							<input type="radio" id="gad702" name="gad7" value="2" <c:out value="${result.GAD_7 eq '2'? 'checked=checked':''}"/> disabled><i></i>
						</label>                                                                                                                                                         
					</div>                                                                                                                
	        	</td>                                                                                                                     
	        	<td style="display:none">                                                                                                                      
	        		<div class="ev_radio">                                                                                                
						<label class="radio">                                                                                             
							<input type="radio" id="gad703" name="gad7" value="3" <c:out value="${result.GAD_7 eq '3'? 'checked=checked':''}"/> disabled><i></i>
						</label>                                                                                                    
					</div>
	        	</td> 
	        	<th>물질사용문제</th>
	        	<td>
	        		<div class="ev_radio">
						<label class="radio">
							<input type="radio" class="riskSum" id="subUseDisrdrs01" name="subUseDisrdrs" value="1" <c:out value="${result.SUB_USE_DISRDRS eq '1'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                                                                
					</div>                                                                                                                     
	        	</td>                                                                                                                          
	        	<td>                                                                                                                           
	        		<div class="ev_radio">                                                                                                     
						<label class="radio">                                                                                                  
							<input type="radio" class="riskSum" id="subUseDisrdrs02" name="subUseDisrdrs" value="2" <c:out value="${result.SUB_USE_DISRDRS eq '2'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                                                                
					</div>                                                                                                                     
	        	</td>                                                                                                                          
	        	<td>                                                                                                                           
	        		<div class="ev_radio">                                                                                                     
						<label class="radio">                                                                                                  
							<input type="radio" class="riskSum" id="subUseDisrdrs03" name="subUseDisrdrs" value="3" <c:out value="${result.SUB_USE_DISRDRS eq '3'? 'checked=checked':''}"/>><i></i>
						</label>                                                                                                    
					</div>
	        	</td>
        	</tr>
        	<tr>
        		<th rowspan="3">결과</th>
	        	<th colspan="3">정상군</th>
	        	<th colspan="3">관심군</th>
	        	<th colspan="3">고위험군</th>
        	</tr>
        	<tr>
	        	<td colspan="3">
	        		<div class="ev_radio inspecChk_0">
	        			<!-- <input type="hidden" class="inspecChk" id="p4"      value=""/>
	        			<input type="hidden" class="inspecChk" id="phq9"    value=""/>
	        			<input type="hidden" class="inspecChk" id="pg13"    value=""/>
	        			<input type="hidden" class="inspecChk" id="ies_r"   value=""/>
	        			<input type="hidden" class="inspecChk" id="gad7"    value=""/>
	        			<input type="hidden" class="inspecChk" id="isi"     value=""/>
	        			<input type="hidden" class="inspecChk" id="pss"     value=""/>
	        			<input type="hidden" class="inspecChk" id="phq15"   value=""/>
	        			<input type="hidden" class="inspecChk" id="audit_c" value=""/>
	        			<input type="hidden" class="inspecChk" id="fssq"    value=""/>
	        			<input type="hidden" class="inspecChk" id="cd_risc" value=""/> -->
						<label class="radio" >
							<input type="radio" id="inspecResult01" name="inspecResult" value="1" <c:out value="${result.INSPEC_RESULT eq '1'? 'checked=checked':''}"/>/>
							<i style="cursor: default;"></i>
						</label>                                                                                                    
					</div>
	        	</td>
	        	<td colspan="3">
	        		<div class="ev_radio">
						<label class="radio">
							<input type="radio" id="inspecResult02" name="inspecResult" value="2" <c:out value="${result.INSPEC_RESULT eq '2'? 'checked=checked':''}"/>/>
							<i style="cursor: default;"></i>
						</label>                                                                                                    
					</div>
	        	</td>
	        	<td colspan="3">
	        		<div class="ev_radio">
						<label class="radio">
							<input type="radio" id="inspecResult03" name="inspecResult" value="3" <c:out value="${result.INSPEC_RESULT eq '3'? 'checked=checked':''}"/>/>
							<i style="cursor: default;"></i>
						</label>                                                                                                    
					</div>
	        	</td>
        	</tr>
        	<tr>
	        	<th colspan="2">기준</th>
	        	<td colspan="7">
	        		<span>
	        			고위험군 – P4 ‘고도’ OR 주요 증상 중 3개 이상 '고도' + P4 '경도' OR 주요 증상 중 3개 이상 '고도' OR 주요 증상 중 2개 이상 '고도' + 위험요인 1개 OR 주요 증상 중 1개 이상 '고도' + 위험요인 2개 이상<br>
						관심군 – 주요 증상 중 '경도' 이상 1개 이상이며 아래의 경우*에 해당하지 않음  (위험요인 1개 이하 + 보호요인>70T)<br>
						정상군 – 모든 증상 '정상' + 위험요인 1개 이하	        			
	        		</span>
        		</td>
        	</tr>
        	<tr>
	        	<th rowspan="2">주관적<br>고통정도(VAS)</th>
	        	<td colspan="9">
	        		<div class="inline-group col">
						<label class="radio">
							<input type="radio" id="vas03" name="vas" value="0" <c:out value="${result.VAS eq '0'? 'checked=checked':''}"/>><i></i>0
						</label> 
						<label class="radio">
							<input type="radio" id="vas03" name="vas" value="1" <c:out value="${result.VAS eq '1'? 'checked=checked':''}"/>><i></i>1
						</label>                                                                
						<label class="radio">                                                   
							<input type="radio" id="vas03" name="vas" value="2" <c:out value="${result.VAS eq '2'? 'checked=checked':''}"/>><i></i>2
						</label>                                                                
						<label class="radio">                                                   
							<input type="radio" id="vas03" name="vas" value="3" <c:out value="${result.VAS eq '3'? 'checked=checked':''}"/>><i></i>3
						</label>                                                                
						<label class="radio">                                                   
							<input type="radio" id="vas03" name="vas" value="4" <c:out value="${result.VAS eq '4'? 'checked=checked':''}"/>><i></i>4
						</label>                                                                
						<label class="radio">                                                   
							<input type="radio" id="vas03" name="vas" value="5" <c:out value="${result.VAS eq '5'? 'checked=checked':''}"/>><i></i>5
						</label>                                                                
						<label class="radio">                                                   
							<input type="radio" id="vas03" name="vas" value="6" <c:out value="${result.VAS eq '6'? 'checked=checked':''}"/>><i></i>6
						</label>                                                                
						<label class="radio">                                                   
							<input type="radio" id="vas03" name="vas" value="7" <c:out value="${result.VAS eq '7'? 'checked=checked':''}"/>><i></i>7
						</label>                                                                
						<label class="radio">                                                   
							<input type="radio" id="vas03" name="vas" value="8" <c:out value="${result.VAS eq '8'? 'checked=checked':''}"/>><i></i>8
						</label>                                                                
						<label class="radio">                                                   
							<input type="radio" id="vas03" name="vas" value="9" <c:out value="${result.VAS eq '9'? 'checked=checked':''}"/>><i></i>9
						</label>                                                                 
						<label class="radio">                                                    
							<input type="radio" id="vas03" name="vas" value="10" <c:out value="${result.VAS eq '10'? 'checked=checked':''}"/>><i></i>10
						</label>                                                                                                            
					</div>
	        	</td>
        	</tr>
        	<tr>
	        	<td colspan="9">
					<span class="col mt7 mr5">심리적 고통이 없음</span>
					<span class="col mt7 ml200">심리적 고통이 극심함</span>
	        	</td>
        	</tr>
        	<tr>
	        	<th rowspan="2">CGI-S</th>
	        	<th colspan="2">정상단계</th>
	        	<th colspan="3">유지단계</th>
	        	<th colspan="2">집중단계</th>
	        	<th colspan="2">위기단계</th>
        	</tr>
        	<tr>
	        	<td colspan="2">
	        		<div>
						<label class="radio">
							<input type="radio" id="cgiS01" name="cgiS" value="1" <c:out value="${result.CGI_S eq '1'? 'checked=checked':''}"/>><i></i>정상(1)
						</label>                                                                                                    
					</div>
				</td>
	        	<td colspan="2">
	        		<div>
						<label class="radio">
							<input type="radio" id="cgiS01" name="cgiS" value="2" <c:out value="${result.CGI_S eq '2'? 'checked=checked':''}"/>><i></i>정상~경도(2)
						</label>                                                                                                    
					</div>
				</td>
	        	<td>
	        		<div>
						<label class="radio">
							<input type="radio" id="cgiS01" name="cgiS" value="3" <c:out value="${result.CGI_S eq '3'? 'checked=checked':''}"/>><i></i>경도(3)
						</label>                                                                                                   
					</div>
				</td>
	        	<td>
	        		<div>
						<label class="radio">
							<input type="radio" id="cgiS01" name="cgiS" value="4" <c:out value="${result.CGI_S eq '4'? 'checked=checked':''}"/>><i></i>경도~중등도(4)
						</label>                                                                                                    
					</div>
				</td>
	        	<td>
	        		<div>
						<label class="radio">
							<input type="radio" id="cgiS01" name="cgiS" value="5" <c:out value="${result.CGI_S eq '5'? 'checked=checked':''}"/>><i></i>중등도(5)
						</label>                                                                                                    
					</div>
				</td>
	        	<td>
	        		<div>
						<label class="radio">
							<input type="radio" id="cgiS01" name="cgiS" value="6" <c:out value="${result.CGI_S eq '6'? 'checked=checked':''}"/>><i></i>심함(6)
						</label>                                                                                                    
					</div>
				</td>
	        	<td>
	        		<div>
						<label class="radio">
							<input type="radio" id="cgiS01" name="cgiS" value="7" <c:out value="${result.CGI_S eq '7'? 'checked=checked':''}"/>><i></i>극심함(7)
						</label>                                                                                                    
					</div>
				</td>
        	</tr>
        	<tr>
            <th>의료기기</th>
            <td colspan="9">
            	<div class="inline-group col">
            	   <label class="col checkbox" style="padding-left: 25px;">
						<input type="checkbox" name="medicalEquipment01"  value="Y" <c:out value="${result.MEDICAL_EQUIPMENT_01 eq 'Y' ? 'checked=checked':''}"/>><i></i>HRV
					</label>
					<label class="col checkbox" style="padding-left: 25px;">
						<input type="checkbox" name="medicalEquipment02"  value="Y" <c:out value="${result.MEDICAL_EQUIPMENT_02 eq 'Y' ? 'checked=checked':''}"/>><i></i>tDCS
					</label>
					<label class="input w40 col medicalEquipment02Num" style="display:none;">
						<input type="text" id="medicalEquipment02Detail" name="medicalEquipment02Detail" value="<c:out value='${result.MEDICAL_EQUIPMENT_02_DETAIL }'/>">
					</label>   
					<span class="col mt7 mr5 ml6 medicalEquipment02Num" style="display:none;">횟수</span>   
					<label class="col checkbox" style="padding-left: 25px;">
						<input type="checkbox" name="medicalEquipment03"  value="Y" <c:out value="${result.MEDICAL_EQUIPMENT_03 eq 'Y' ? 'checked=checked':''}"/>><i></i>TMS
					</label>
					<label class="col checkbox" style="padding-left: 25px;">
						<input type="checkbox" name="medicalEquipment04"  value="Y" <c:out value="${result.MEDICAL_EQUIPMENT_04 eq 'Y' ? 'checked=checked':''}"/>><i></i>기타 
					</label>
				</div>
				<label class="input w150 col ml6">
					<input type="text" name="medicalEquipmentDetail" value="<c:out value='${result.MEDICAL_EQUIPMENT_DETAIL }'/>">
				</label>
			</td>
          </tr>
        	<tr>
	        	<th rowspan="2">상담결과<br> 및 추후계획</th>
	        	<th colspan="2">지속상담</th>
	        	<th colspan="3">종결</th>
	        	<th colspan="2">연계</th>
	        	<th colspan="2">모니터링 동의여부</th>
        	</tr>
        	<tr>
	        	<td colspan="2">
	        		<div class="inline-group">
	           			<c:forEach var="list" items="${codeMap.NCTS31 }" varStatus="idx">
							<label class="radio">
								<input type="radio" id="cstiGroupType<c:out value='${list.CODE }'/>" name="cstiGroupType" value="<c:out value='${list.CODE }'/>" <c:out value="${result.CSTI_GROUP_TYPE eq list.CODE ? 'checked=checked':''}"/>><i></i><c:out value="${list.CODE_NM }"/>
							</label>
						</c:forEach>
					</div>
	        	</td>
	        	<td colspan="3">
	        		<div class="inline-group">
	           			<c:forEach var="list" items="${codeMap.NCTS14 }" varStatus="idx">
	           				<c:if test="${list.CODE ne '0'  and list.CODE ne '04' and list.CODE ne '99'}">
								<label class="radio">
									<input type="radio" id="closingType<c:out value='${list.CODE }'/>" name="closingType" value="<c:out value='${list.CODE }'/>" <c:out value="${result.CLOSING_TYPE eq list.CODE ? 'checked=checked':''}"/>><i></i><c:out value="${list.CODE_NM }"/>
								</label>
							</c:if>
						</c:forEach>
					</div>
	        	</td>
	        	<td colspan="2">
					<span class="col mt7 ml30 mr5">기관명</span>
					<label class="input col">
						<input type="text" name="cntcAgency" value="<c:out value='${result.CNTC_AGENCY }'/>">
					</label>
					<br><br>
					<span class="col mt7 ml30 mr5">담당자</span>
					<label class="input col">
						<input type="text" name="cntcManager" value="<c:out value='${result.CNTC_MANAGER }'/>">
					</label>
	        	</td>
	        	<td colspan="2">
	        		<div class="inline-group">
						<label class="radio">
							<input type="radio" id="mntrngAt01" name="mntrngAt" value="Y" <c:out value="${result.MNTRNG_AT eq 'Y'? 'checked=checked':''}"/>><i></i>예
						</label> 
						<label class="radio">
							<input type="radio" id="mntrngAt01" name="mntrngAt" value="N" <c:out value="${result.MNTRNG_AT eq 'N'? 'checked=checked':''}"/>><i></i>아니요
						</label>                                                                                                       
					</div>
	        	</td>
        	</tr>
        	<tr>
				<th>동의 여부</th>
				<td colspan="2">
					<label class="checkbox checkboxCenter col">
						<input type="checkbox" name="agre01" <c:out value="${result.AGRE01 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
					</label>
					<span class="col mt7 ml30 mr5">개인정보 및 민감 정보 제공</span>
				</td>
				<td>
					<label class="checkbox checkboxCenter col">
						<input type="checkbox" name="agre02" <c:out value="${result.AGRE02 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
					</label>
					<span class="col mt7 ml30 mr5">연구</span>
				</td>
				<td>
					<label class="checkbox checkboxCenter col">
						<input type="checkbox" name="agre03" <c:out value="${result.AGRE03 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
					</label>
					<span class="col mt7 ml30 mr5">사례회의</span>
				</td>
				<td>
					<label class="checkbox checkboxCenter col">
						<input type="checkbox" name="agre04" <c:out value="${result.AGRE04 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
					</label>
					<span class="col mt7 ml30 mr5">슈퍼비전</span>
				</td>
				<td>
					<label class="checkbox checkboxCenter col">
						<input type="checkbox" name="agre05" <c:out value="${result.AGRE05 eq 'Y'? 'checked=checked':''}"/> value="Y"><i></i>
					</label>
					<span class="col mt7 ml30 mr5">녹취</span>
				</td>
				<td>
					<label class="checkbox checkboxCenter col">
						<input type="checkbox" name="agre06" <c:out value="${result.AGRE06 eq 'Y'? 'checked=checked':''}"/>value="Y"><i></i>
					</label>
					<span class="col mt7 ml30 mr5">녹화</span>
				</td>
			</tr>
        	<tr>
	        	<th>첨부파일</th>
	        	<td colspan="9">
	        		<c:out value="${markup}" escapeXml="false"/>
				</td>
        	</tr>
        </tbody>
    </table>
</form>