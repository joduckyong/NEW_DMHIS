<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
	.border_none { border: none !important; }
	.mr50 {margin-right: 50px;}
</style>
<script type="text/javascript">
$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
			dUrl : "/ncts/distrauma/risk2/spt/deleteMsfrtnRegister.do",
			pop01: "/ncts/distrauma/dist/common/distListPopup01.do",
			pop02: "/ncts/distrauma/risk2/spt/dplctListPopup.do",
	}
	
	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;
		document.sForm.registerSeq.value = index;
	}
	
	$.fn.procBtnOnClickEvt = function(url, key){
		var _this = $(this);
		_this.on("click", function(){
			if(baseInfo.insertKey != key){
				if($("input.index:checked").size() <= 0) {
					alert("항목을 선택하시기 바랍니다.");
					return false;
				}else{
					document.sForm.registerSeq.value = $("input.index:checked").val();
				} 
			}else{
				document.sForm.registerSeq.value = "";
			}
			
			if(baseInfo.deleteKey == key){
				$.delAction(url, key);
			}
		})
	}
	
	$.fn.procAction = function(){
		var _this = $(this);
		_this.on("click", function(){
			if($("#iForm #registerSeq").val() != "" && $("#sForm input[name='roleManageYn']").val() != "Y" && $(".index:checked").next("input[name='registerStateCd']").val() == "N") {
				alert("의뢰접수된 경험자로 수정할 수 없습니다.");
				return false;
			}
			
			var stat=false;
			
			
			var searchSeq = $("#searchCondition1").val();
			if($.isNullStr(searchSeq)){
				alert("재난을 검색하시기 바랍니다.");
				return false;
			}

			$("[name='registerList.registerDe']").each(function(){
				if($.isNullStr($(this).val())){
					alert("등록일을 입력하시기 바랍니다.");
					$(this).focus();
					stat=true;
					return false;
				}
			});if(stat) return false;
			
			$("[name='registerList.registerNm']").each(function(){
				if($.isNullStr($(this).val())){
					alert("이름을 입력하시기 바랍니다.");
					$(this).focus();
					stat=true;
					return false;
				}
			});if(stat) return false;
			
			if($(".unknownBirth:checked").val() != 'Y'){
				$("[name='registerList.registerBirthday']").each(function(){
					if($.isNullStr($(this).val())){
						alert("생년월일을 입력하시기 바랍니다.");
						$(this).focus();
						stat=true;
						return false;
					}
				});if(stat) return false;
			}
			
			$("[name^='registerList.singleFam']").each(function(){
				if($.isNullStr($("[name^='registerList.singleFam']:checked").val())){
					alert("가구규모를 선택하시기 바랍니다.");
					$(this).focus();
					stat=true;
					return false;
				}
			});if(stat) return false;
			
			$("[name='registerList.seSeq']").each(function(){
				if($.isNullStr($(this).val())){
					alert("재난구분 체크를 해주시기 바랍니다.");
					$(this).focus();
					stat=true;
					return false;
				}
			});if(stat) return false;
			
			$("[name='registerList.forignAt']").each(function(){
				if($.isNullStr($(this).val())){
					alert("내/외국인 체크를 해주시기 바랍니다.");
					$(this).focus();
					stat=true;
					return false;
				}
			});if(stat) return false;
			
			 $("[name='registerList.registerHp1']").each(function(){
				if($.isNullStr($(this).val())){
					alert("연락처를 입력하시기 바랍니다.");
					$(this).focus();
					stat=true;
					return false;
				}
			});if(stat) return false; 
					
			$("[name='dplctCheck']").each(function(){
				if($(this).parent().find(".registerPhone").find("input").val() != ""){
					if($.isNullStr($(this).val())){
						alert("연락처 중복검사를 하시길 바랍니다.");
						$(this).prev().focus();
						stat=true;
						return false;
					}
				}
			});if(stat) return false;
			
			$("[name='registerList.residence1']").each(function(){
				if($.isNullStr($(this).val())){
					alert("재난이전 주소를 입력하시기 바랍니다.");
					$(this).focus();
					stat=true;
					return false;
				}
			});if(stat) return false;
			
			$("input[name^='registerList.progressStat']").each(function(){
				if($.isNullStr($("input[name^='registerList.progressStat']:checked").val())){
					alert("동의여부 체크를 해주시기 바랍니다.");
					$(this).focus();
					stat=true;
					return false;
				}
			});if(stat) return false;
				
			var rtn = $.beforSubmitRenameForModelAttribute();
			if(rtn) {
				alert("경험자 구분을 선택하시기 바랍니다.");
				$.afterSubmitRenameForView();
				return false;
			}
			if(!confirm("저장하시겠습니까?")){
				$.afterSubmitRenameForView();
				return false;
			}
			
			$("#iForm").ajaxForm({
				type: 'POST',
				url: '/ncts/distrauma/risk2/spt/msfrtnRegisterProcess.do',
				data: $("#iForm").serialize(),
				dataType: "json",
				success: function(data) {
					if(data.success == "success"){
						var rslist = data.rslist;
						var registerList = $(".registerList");
							if($("input[name='procType']").val() != baseInfo.updateKey) {
									alert("입력을 완료했습니다. 초기상담지로 이동합니다.");
									document.sForm.registerSeq.value = rslist[0].registerSeq;
									document.sForm.cstiSeq.value = rslist[0].cstiSeq;
									document.sForm.searchKeyword2.value = rslist[0].searchKeyword2;
									with(document.sForm){
										procType.value = baseInfo.updateKey;
										action = "/ncts/distrauma/risk2/svr/initialConsultList.do";
										target='';
										submit();
									}
						}else {
							alert(data.msg);
							$.searchAction();
							/* if(data.mainFamily == 1){
								alert("이미 가족관계가 있는 경험자입니다.");
								if(!confirm("가족관계를 해제하겠습니까?")){
									return false;
								}else{
									$.ajax({
										type: 'POST',
										url: '/ncts/distrauma/risk2/spt/deleteFamilyRel.do',
										data: $("#sForm").serialize(),
										dataType: "json",
										success: function(data) {
											if(data.success == "success"){
												alert(data.msg);
												$.searchAction();
											}
										}
									});
								}
							} */
						}
					}
				}
			});
			
			$("#iForm").submit();
		});
	}
	
	$.delAction = function(pUrl, pKey){
		if($(".index:checked").length > 0 && $("#sForm input[name='roleManageYn']").val() != "Y") {
			var registerStateCd = $(".index:checked").next("input[name='registerStateCd']").val();
			if(registerStateCd == "I" || registerStateCd == "N" ) {
				alert("의뢰접수된 경험자로 삭제할 수 없습니다.");
				return false;
			}
		}
		
		if(!confirm("삭제하시겠습니까?")) return false;
		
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
		$.loadingBarStart();
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
            target = '';
            submit();
        }
	}
	
	$.fn.distSearchBtnOnClickEvt = function(){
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
	
	$.popDistSeqChange = function(obj){
		$("#searchCondition1").val(obj.distSeq);
		$("#searchCondition6").val(obj.distType);
		$("#searchCondition7").val(obj.distTypeFrm);
		$("#distSeq").val(obj.distSeq);
		$("#searchKeyword1").val(obj.distNm);
		$("#infectious").val(obj.infectious);	
		/* $("#centerCd").val(obj.centerCd);	 */
		$.searchAction();				
	}
	
	$.selectRegisterDetail = function(){
			$.ajax({
				type: 'POST',
				url: "/ncts/distrauma/risk2/spt/selectMsfrtnRegisterDetail.do",
				data: $("#sForm").serialize(),
				dataType: "json",
				success: function(data) {
					if(data.success == "success"){
						$("#iForm table:not(:first)").remove();
						var rs = data.rs;
						if( rs.fileList.length > 0 ) {
							fileObj = rs.fileList[rs.fileList.length-1];
							rs.FILE_PATH = fileObj.FILE_STRE_COURS.replace('\\', '') + fileObj.STRE_FILE_NM;
							rs.ORIGNL_FILE_NM = fileObj.ORIGNL_FILE_NM;	
							rs.FILE_SN = fileObj.FILE_SN;	
						}
						$("#addRegisterTable").handlerbarsCompile($("#updRegister-template"),data.rs);
						if( rs.fileList.length > 0 ) {
							$('#file_area').show();
							$('#no_file_area').hide();
							$('img[name=del_file]').off().on('click', function(){
								$('#file_area').hide();
								$('#no_file_area').show();
								$('#hidden_fileUplaodChk').val('D');
							});
							$('input[name=file_1]').off().on('change', function(){
								$('#hidden_fileUplaodChk').val('U');
							});
						} else {
							$('#file_area').hide();
							$('#no_file_area').show();
						}
						if($(".unknownBirth").val() == 'Y'){
							$(".registerBirthday").attr("disabled",true);
						}
						$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
						$("input[name='registerList.registerRel1']").off().registerRelChangeEvt();
						$("input[name='registerList.registerRel2']").off().registerRel05ChangeEvt();
						$("input[name='registerList.registerRel3']").off().registerRel06ChangeEvt();
						$("input[name='registerList.registerRel5']").off().registerRelChangeEvt();
						$("input[name='registerList.registerRel4']").off().registerRel02ChangeEvt();
						$("input[name='registerList.registerRel19']").registerRel04ChangeEvt();
						$(".unknownBirth").unknownRegistChangeEvt();	
						$("input[name='registerSeq']").val(data.rs.REGISTER_SEQ);
						$("input[name='singleFamily']").val(data.sf);
						$("#searchCondition2").val(data.rs.REGISTER_SEQ);
						$("#registerSeq").val(data.rs.REGISTER_SEQ);
						$("input[name='procType']").val(baseInfo.updateKey);
						var newhtml= '<i class="fa fa-edit" title="변경"></i> 변경';
					    $("#saveBtn").html(newhtml);
						$(".addBtn").hide();					
						$.formSetting();
						$(".addr").addrOpenPopup();
						
					}
				}
			})
	}
	
	$.fn.addBtnOnClickEvt = function(){
		var _this=$(this);
		_this.on("click", function(){
			var $this=$(this);
			var targetTable = $this.closest("table");
			var type = $this.data("type");
			var rowCnt = targetTable.find(".experRow").attr("rowspan");
			if(type=="register"){
				var data = {num : $(".registerList").last().data("num")+1}
				$(".registerList:last").handlerbarsAfterCompile($("#addRegisterUser-template"), data);
				$(".onlyNum").off().onlyNumber(11);
				$(".rowDelBtn").off().rowDelBtnOnClickEvt();
				$("input[name='registerList.registerRel1']").off().registerRelChangeEvt();
				$("input[name='registerList.registerRel2']").off().registerRel05ChangeEvt();
				$("input[name='registerList.registerRel3']").off().registerRel06ChangeEvt();
				$("input[name='registerList.registerRel5']").off().registerRelChangeEvt();
				$("input[name='registerList.registerRel4']").off().registerRel02ChangeEvt();
				$(".unknownBirth").unknownRegistChangeEvt();	
				$("#iForm table").last().find(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
				$("#iForm table").last().find(".inputcal").eq(0).val($(".firstPicker").val());
				$("#iForm table").last().find(".inputcal").eq(0).next().val($(".firstPicker").next().val());
				$("#iForm table").last().find(".gubun").val($(".firstGubun").val());		
				var progressStatSize = $(".devProgressStat").size();
				var progressStatSize1 = $(".devProgressStat1").size();
				var progressStatSize2 = $(".devProgressStat2").size();
				$("#iForm table").last().find(".devProgressStat input[name='registerList.progressStat']").attr("name","registerList.progressStat_"+(progressStatSize-1));
				$("#iForm table").last().find(".devProgressStat1 input[name='registerList.singleFam']").attr("name","registerList.singleFam_"+(progressStatSize1-1));
				
				$(".registerList:last").find('input[type=file]').attr('name', 'file_'+$('input[type=file]').length);
				$(".addr").addrOpenPopup();
			}
		});
	}
	
	$.fn.registerRelChangeEvt = function(){
		var _this=$(this);
		_this.on("change", function(){
			var $this=$(this);
			if($this.is(":checked")) {
				//$this.closest("table").find("input[name='registerList.registerRelDetail'][value=01]").prop("checked",true);
				$this.closest("td").find(".select").eq(0).show();
			}else{
				//$this.closest("table").find("input[name='registerList.registerRelDetail'][value=01]").prop("checked",false);
				$this.closest("td").find(".select").eq(0).hide();
			}
		});
	}
	
	$.fn.registerRel04ChangeEvt = function(){
		var $this=$(this);
			if($this.is(":checked")) {
				$this.closest("div").find(".alive").eq(0).hide();
			}else{
				$this.closest("div").find(".alive").eq(0).show();
				$(".deadChk").hide();
			}
	}
	
	$.fn.registerRel02ChangeEvt = function(){
		var _this=$(this);
		_this.on("change", function(){
			var $this=$(this);
			if($this.is(":checked"))$this.closest("td").next().find(".select").eq(1).show();
			else $this.closest("td").next().find(".select").eq(1).hide();
		});
	}
	
	$.fn.registerRel05ChangeEvt = function(){
		var _this=$(this);
		_this.on("change", function(){
			var $this=$(this);
			if($this.is(":checked"))$this.closest("td").next().find(".select").eq(1).show();
			else $this.closest("td").next().find(".select").eq(1).hide();
		});
	}
	
	$.fn.registerRel06ChangeEvt = function(){
		var _this=$(this);
		_this.on("change", function(){
			var $this=$(this);
			if($this.is(":checked"))$this.closest("label").next().show();
			else $this.closest("label").next().hide();
		});
	}
	
	$.fn.rowDelBtnOnClickEvt = function(){
		var _this=$(this);
		_this.on("click", function(){
			var $this=$(this);
			var targetTable = $this.closest("table");
			var type = $this.data("type");
			var rowCnt = targetTable.find(".experRow").attr("rowspan");

			if(type=="table"){
				targetTable.remove();
			}
		});
	}
	
	  $.afterSubmitRenameForView = function() {
		$('[name^="registerList"]').each(function(index) { 
			var orgName = $(this).attr("name");
			if(orgName.match(/progressStat$/)){
				var sIndex  = $(".devProgressStat").index($(this).closest(".devProgressStat"));
				var sName = orgName.replace(/\[[0-9]\]/g, '');
				sName = sName+"_"+sIndex;
				$(this).attr("name", sName);
			}else if(orgName.match(/singleFam$/)){
				var sIndex  = $(".devProgressStat1").index($(this).closest(".devProgressStat1"));
				var sName = orgName.replace(/\[[0-9]\]/g, '');
				sName = sName+"_"+sIndex;
				$(this).attr("name", sName);
			}/* else if(orgName.match(/registerRel$/)){
				var sIndex  = $(".devRegisterRel").index($(this).closest(".devRegisterRel"));
				var sName = orgName.replace(/\[[0-9]\]/g, '');
				sName = sName+"_"+sIndex;
				$(this).attr("name", sName);
			} */else{
				$(this).attr("name", orgName.replace(/\[[0-9]\]/g, ''));
			}
		});
	}  
	
	$.beforSubmitRenameForModelAttribute = function() {
		var idx = $("#iForm [name='registerList.registerRel4']").length;
		$("#iForm [name='registerList.registerDe']").each(function(index){$(this).attr("name","registerList["+index+"].registerDe");});
		$("#iForm [name='registerList.registerNm']").each(function(index){$(this).attr("name","registerList["+index+"].registerNm");});
		$("#iForm [name='registerList.registerBirthday']").each(function(index){$(this).attr("name","registerList["+index+"].registerBirthday");});
		$("#iForm [name='registerList.unknownRegisterBirthday']").each(function(index){$(this).attr("name","registerList["+index+"].unknownRegisterBirthday");});
		$("#iForm [name='registerList.registerGender']").each(function(index){$(this).attr("name","registerList["+index+"].registerGender");});
		$("#iForm [name='registerList.seSeq']").each(function(index){$(this).attr("name","registerList["+index+"].seSeq");});
		$("#iForm [name='registerList.forignAt']").each(function(index){$(this).attr("name","registerList["+index+"].forignAt");});
		$("#iForm [name='registerList.registerTel1']").each(function(index){$(this).attr("name","registerList["+index+"].registerTel1");});
		$("#iForm [name='registerList.registerType1']").each(function(index){$(this).attr("name","registerList["+index+"].registerType1");});
		$("#iForm [name='registerList.registerHp1']").each(function(index){$(this).attr("name","registerList["+index+"].registerHp1");});
		$("#iForm [name='registerList.registerType2']").each(function(index){$(this).attr("name","registerList["+index+"].registerType2");});
		$("#iForm [name='registerList.registerHp2']").each(function(index){$(this).attr("name","registerList["+index+"].registerHp2");});
		$("#iForm [name='registerList.registerHpRel2']").each(function(index){$(this).attr("name","registerList["+index+"].registerHpRel2");});
		$("#iForm [name='registerList.registerType3']").each(function(index){$(this).attr("name","registerList["+index+"].registerType3");});
		$("#iForm [name='registerList.registerHp3']").each(function(index){$(this).attr("name","registerList["+index+"].registerHp3");});
		$("#iForm [name='registerList.registerHpRel3']").each(function(index){$(this).attr("name","registerList["+index+"].registerHpRel3");});
		$("#iForm [name='registerList.registerRel']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel");});
		$("#iForm .registerMainRel1").each(function(index) {$(this).attr("name", "registerList[" + index + "].registerRel1");});
		$("#iForm .registerMainRel2").each(function(index) {$(this).attr("name", "registerList[" + index + "].registerRel2");});
		$("#iForm .registerMainRel3").each(function(index) {$(this).attr("name", "registerList[" + index + "].registerRel3");});
		$("#iForm .registerMainRel21").each(function(index) {$(this).attr("name", "registerList[" + index + "].registerRel21");});
		$("#iForm .registerMainRel4").each(function(index) {$(this).attr("name", "registerList[" + index + "].registerRel4");});
		$("#iForm .registerMainRel12").each(function(index) {$(this).attr("name", "registerList[" + index + "].registerRel12");});
		$("#iForm .registerMainRel13").each(function(index) {$(this).attr("name", "registerList[" + index + "].registerRel13");});
		$("#iForm [name='registerList.registerRel5']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel5");});
		$("#iForm [name='registerList.registerRel6']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel6");});
		$("#iForm [name='registerList.registerRel7']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel7");});
		$("#iForm [name='registerList.registerRel8']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel8");});
		$("#iForm [name='registerList.registerRel9']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel9");});
		$("#iForm [name='registerList.registerRel10']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel10");});
		$("#iForm [name='registerList.registerRel11']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel11");});
		$("#iForm [name='registerList.registerRel12']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel12");});
		$("#iForm [name='registerList.registerRel13']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel13");});
		$("#iForm [name='registerList.registerRel14']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel14");});
		$("#iForm [name='registerList.registerRel15']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel15");});
		$("#iForm [name='registerList.registerRel16']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel16");});
		$("#iForm [name='registerList.registerRel18']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel18");});
		$("#iForm [name='registerList.registerRel19']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel19");});
		$("#iForm [name='registerList.registerRel20']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel20");});
		$("#iForm [name='registerList.registerRel21']").each(function(index){$(this).attr("name","registerList["+index+"].registerRel21");});
		$("#iForm [name='registerList.registerRelDetail']").each(function(index){$(this).attr("name","registerList["+index+"].registerRelDetail");});
		$("#iForm [name='registerList.registerRelDetail02']").each(function(index){$(this).attr("name","registerList["+index+"].registerRelDetail02");});
		$("#iForm [name='registerList.registerRelDetail03']").each(function(index){$(this).attr("name","registerList["+index+"].registerRelDetail03");});	
		$("#iForm [name='registerList.registerRelDetail04']").each(function(index){$(this).attr("name","registerList["+index+"].registerRelDetail04");});	
		$("#iForm [name='registerList.registerRelDetail05']").each(function(index){$(this).attr("name","registerList["+index+"].registerRelDetail05");});	
		$("#iForm [name='registerList.registerRelDetail06']").each(function(index){$(this).attr("name","registerList["+index+"].registerRelDetail06");});	
		$("#iForm [name='registerList.singleFam']").each(function(index){$(this).attr("name","registerList["+index+"].singleFam");});	
		$("#iForm [name='registerList.infectionStat']").each(function(index){$(this).attr("name","registerList["+index+"].infectionStat");});
		$("#iForm [name='registerList.infectionStatDetail']").each(function(index){$(this).attr("name","registerList["+index+"].infectionStatDetail");});
		$("#iForm [name='registerList.confirmDe']").each(function(index){$(this).attr("name","registerList["+index+"].confirmDe");});
		$("#iForm [name='registerList.isolationAt']").each(function(index){$(this).attr("name","registerList["+index+"].isolationAt");});
		$("#iForm [name='registerList.isolationDe']").each(function(index){$(this).attr("name","registerList["+index+"].isolationDe");});
		$("#iForm [name='registerList.isolationStat']").each(function(index){$(this).attr("name","registerList["+index+"].isolationStat");});	
		$("#iForm [name='registerList.riskYn']").each(function(index){$(this).attr("name","registerList["+index+"].riskYn");});
		$("#iForm [name='registerList.recvryYn']").each(function(index){$(this).attr("name","registerList["+index+"].recvryYn");});
		$("#iForm [name='registerList.residence1']").each(function(index){$(this).attr("name","registerList["+index+"].residence1");});
		$("#iForm [name='registerList.residence2']").each(function(index){$(this).attr("name","registerList["+index+"].residence2");});		
		$("#iForm .devProgressStat").each(function(index){$(this).find("[name^='registerList.progressStat']").attr("name","registerList["+index+"].progressStat");});
		$("#iForm .devProgressStat1").each(function(index){$(this).find("[name^='registerList.singleFam']").attr("name","registerList["+index+"].singleFam");});
		$('#iForm input[type=file]').each(function(index){
		    if(this.files.length > 0){
		    	$(this).parent().append('<input type="hidden" name="registerList['+index+'].fileNm" value="'+ this.files[0].name +'">')
		    }
		});
		
		var rtn=false;
		for(var i=0;i<idx;i++){
			if($(".registerMainRel[name^='registerList["+i+"]']:checked").length == 0) rtn=true;
		}
		return rtn;
	}
	
	$.afterSubmitRenameReturnForView = function(length) {
		for(var i=0; i<length; i++) {
			$("#iForm [name='registerList["+i+"].registerDe']").each(function(index){$(this).attr("name","registerList.registerDe");});
			$("#iForm [name='registerList["+i+"].registerNm']").each(function(index){$(this).attr("name","registerList.registerNm");});
			$("#iForm [name='registerList["+i+"].registerBirthday']").each(function(index){$(this).attr("name","registerList.registerBirthday");});
			$("#iForm [name='registerList["+i+"].unknownRegisterBirthday']").each(function(index){$(this).attr("name","registerList.unknownRegisterBirthday");});
			$("#iForm [name='registerList["+i+"].registerGender']").each(function(index){$(this).attr("name","registerList.registerGender");});
			$("#iForm [name='registerList["+i+"].seSeq']").each(function(index){$(this).attr("name","registerList.seSeq");});
			$("#iForm [name='registerList["+i+"].registerTel1']").each(function(index){$(this).attr("name","registerList.registerTel1");});
			$("#iForm [name='registerList["+i+"].registerType1']").each(function(index){$(this).attr("name","registerList.registerType1");});
			$("#iForm [name='registerList["+i+"].registerHp1']").each(function(index){$(this).attr("name","registerList.registerHp1");});
			$("#iForm [name='registerList["+i+"].registerType2']").each(function(index){$(this).attr("name","registerList.registerType2");});
			$("#iForm [name='registerList["+i+"].registerHp2']").each(function(index){$(this).attr("name","registerList.registerHp2");});
			$("#iForm [name='registerList["+i+"].registerHpRel2']").each(function(index){$(this).attr("name","registerList.registerHpRel2");});
			$("#iForm [name='registerList["+i+"].registerType3']").each(function(index){$(this).attr("name","registerList.registerType3");});
			$("#iForm [name='registerList["+i+"].registerHp3']").each(function(index){$(this).attr("name","registerList.registerHp3");});
			$("#iForm [name='registerList["+i+"].registerHpRel3']").each(function(index){$(this).attr("name","registerList.registerHpRel3");});
			$("#iForm [name='registerList["+i+"].registerRel']").each(function(index){$(this).attr("name","registerList.registerRel");});
			$("#iForm [name='registerList["+i+"].registerRel1']").each(function(index){$(this).attr("name","registerList.registerRel");});
			$("#iForm [name='registerList["+i+"].registerRel2']").each(function(index){$(this).attr("name","registerList.registerRel");});
			$("#iForm [name='registerList["+i+"].registerRel3']").each(function(index){$(this).attr("name","registerList.registerRel");});
			$("#iForm [name='registerList["+i+"].registerRel21']").each(function(index){$(this).attr("name","registerList.registerRel");});
			$("#iForm [name='registerList["+i+"].registerRel4']").each(function(index){$(this).attr("name","registerList.registerRel");});
			$("#iForm [name='registerList["+i+"].registerRel12']").each(function(index){$(this).attr("name","registerList.registerRel");});
			$("#iForm [name='registerList["+i+"].registerRel13']").each(function(index){$(this).attr("name","registerList.registerRel");});
			$("#iForm [name='registerList["+i+"].registerRel5']").each(function(index){$(this).attr("name","registerList.registerRel5");});
			$("#iForm [name='registerList["+i+"].registerRel6']").each(function(index){$(this).attr("name","registerList.registerRel6");});
			$("#iForm [name='registerList["+i+"].registerRel7']").each(function(index){$(this).attr("name","registerList.registerRel7");});
			$("#iForm [name='registerList["+i+"].registerRel8']").each(function(index){$(this).attr("name","registerList.registerRel8");});
			$("#iForm [name='registerList["+i+"].registerRel9']").each(function(index){$(this).attr("name","registerList.registerRel9");});
			$("#iForm [name='registerList["+i+"].registerRel10']").each(function(index){$(this).attr("name","registerList.registerRel10");});
			$("#iForm [name='registerList["+i+"].registerRel11']").each(function(index){$(this).attr("name","registerList.registerRel11");});
			$("#iForm [name='registerList["+i+"].registerRel12']").each(function(index){$(this).attr("name","registerList.registerRel12");});
			$("#iForm [name='registerList["+i+"].registerRel13']").each(function(index){$(this).attr("name","registerList.registerRel13");});
			$("#iForm [name='registerList["+i+"].registerRel14']").each(function(index){$(this).attr("name","registerList.registerRel14");});
			$("#iForm [name='registerList["+i+"].registerRel15']").each(function(index){$(this).attr("name","registerList.registerRel15");});
			$("#iForm [name='registerList["+i+"].registerRel16']").each(function(index){$(this).attr("name","registerList.registerRel16");});
			$("#iForm [name='registerList["+i+"].registerRel18']").each(function(index){$(this).attr("name","registerList.registerRel18");});
			$("#iForm [name='registerList["+i+"].registerRel19']").each(function(index){$(this).attr("name","registerList.registerRel19");});
			$("#iForm [name='registerList["+i+"].registerRel20']").each(function(index){$(this).attr("name","registerList.registerRel20");});
			$("#iForm [name='registerList["+i+"].registerRel21']").each(function(index){$(this).attr("name","registerList.registerRel21");});
			$("#iForm [name='registerList["+i+"].registerRelDetail']").each(function(index){$(this).attr("name","registerList.registerRelDetail");});
			$("#iForm [name='registerList["+i+"].registerRelDetail02']").each(function(index){$(this).attr("name","registerList.registerRelDetail02");});
			$("#iForm [name='registerList["+i+"].registerRelDetail03']").each(function(index){$(this).attr("name","registerList.registerRelDetail03");});
			$("#iForm [name='registerList["+i+"].registerRelDetail04']").each(function(index){$(this).attr("name","registerList.registerRelDetail04");});
			$("#iForm [name='registerList["+i+"].registerRelDetail05']").each(function(index){$(this).attr("name","registerList.registerRelDetail05");});
			$("#iForm [name='registerList["+i+"].registerRelDetail06']").each(function(index){$(this).attr("name","registerList.registerRelDetail06");});
			/* $("#iForm [name='registerList["+i+"]singleFam']").each(function(index){$(this).attr("name","registerList.singleFam");}); */
			$("#iForm [name='registerList["+i+"].forignAt']").each(function(index){$(this).attr("name","registerList.forignAt");});
			$("#iForm [name='registerList["+i+"].infectionStat']").each(function(index){$(this).attr("name","registerList.infectionStat");});
			$("#iForm [name='registerList["+i+"].infectionStatDetail']").each(function(index){$(this).attr("name","registerList.infectionStatDetail");});
			$("#iForm [name='registerList["+i+"].confirmDe']").each(function(index){$(this).attr("name","registerList.confirmDe");});
			$("#iForm [name='registerList["+i+"].isolationAt']").each(function(index){$(this).attr("name","registerList.isolationAt");});
			$("#iForm [name='registerList["+i+"].isolationDe']").each(function(index){$(this).attr("name","registerList.isolationDe");});
			$("#iForm [name='registerList["+i+"].isolationStat']").each(function(index){$(this).attr("name","registerList.isolationStat");});
			$("#iForm [name='registerList["+i+"].residence1']").each(function(index){$(this).attr("name","registerList.residence1");});
			$("#iForm [name='registerList["+i+"].residence2']").each(function(index){$(this).attr("name","registerList.residence2");});
			$("#iForm [name='registerList["+i+"].riskYn']").each(function(index){$(this).attr("name","registerList.riskYn");});
			$("#iForm [name='registerList["+i+"].recvryYn']").each(function(index){$(this).attr("name","registerList.recvryYn");});
			$("#iForm [name='registerList["+i+"].markup']").each(function(index){$(this).attr("name","registerList.markup");});
			$("#iForm .devProgressStat").each(function(index){$(this).find("[name^='registerList["+i+"].progressStat']").attr("name","registerList.progressStat");});
			$("#iForm .devProgressStat1").each(function(index){$(this).find("[name^='registerList["+i+"].singleFam']").attr("name","registerList.singleFam");});
		}
	}
	
	$.formSetting = function(){
		var $mainRadio = $(".mainRadio");
		
		$mainRadio.each(function(){
			var $this = $(this);
			var $tr = $this.closest("tr");
			var rowspan = $this.closest("td").prop("rowspan");
			
			for(var i=0; i<rowspan; i++) {
				if(i != 0) $tr = $tr.next("tr"); 
				var $radio = $tr.find("input[type='radio']");
				var $checkbox = $tr.find("input[type='checkbox']");
				var $text = $tr.find("input[type='text']").not(".oritext");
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
					$select.prop("disabled", true);
				}
			}
		})
	}
	
	$.fn.textControlOnChangeEvt = function(){
		$(this).on("change", ".textControl input[type='radio'], .textControl input[type='checkbox'], .textControl select", function(){
			var $this = $(this);
			var $td = $this.closest("td");
			var type = $this.prop("type");
			var name = $this.prop("name");
			
			if(type == "select-one") $this = $this.find("option:checked");
			
			if($this.hasClass("open") && $this.is(":checked")) $td.find(".radioInput").prop("readonly", false);
			else {
				$td.find(".radioInput").prop("readonly", true);
				$td.find(".radioInput").val("");
			}
		})
	}
	
	$.fn.registerRelChangeEvt22 = function(){
		$(this).on("click", ".selectOpen", function(){
			 // 페이지 로드 시 초기 설정에 따라 선택 영역 표시
		    $(".devRegisterRel input[type='radio']:checked").each(function() {
		        var value = $(this).val();
		        $(this).closest("label").next(".radioSelect").show();
		    });
		    
		    // 첫 번째 코드와 동일하게 라디오 버튼에 따라 체크박스 숨기거나 보이기
		    $(this).click(function() {
		        var value = $(this).val();
		        $(this).hide();
		        $(this).closest("label").next(".radioSelect").show();
		    });
		})
	}
	
	$.fn.dplctCheckBtnOnClickEvt = function(){
		$(this).on("click", ".dplctCheckBtn", function(){
			var $this = $(this);
			var $table = $this.closest("table");
			var searchSeq = $("#searchCondition1").val();
			if($.isNullStr(searchSeq)){
				alert("재난을 검색하시기 바랍니다.");
				return false;
			}
						
			if($table.find($("input[name='registerList.registerHp1']")).val() == "") {
				alert("연락처를 입력하시기 바랍니다.");
				return false;
			}
			
			document.iForm.searchKeyword4.value = $table.find($("input[name='registerList.registerHp1']")).val();
			document.iForm.searchCondition1.value = $("#searchCondition1").val();
			document.iForm.searchKeyword1.value = $("#searchKeyword1").val();
			
			$.ajax({
				type: 'POST',
				url: '/ncts/distrauma/risk2/spt/msfrtnRegisterDplctCheck.do',
				data: $("#iForm").serialize(),
				dataType: "json",
				success: function(data) {
					var rslist = data.rslist;
					
					if(rslist.length == 0) {
						$.addRegisterData($table.data("num"));
					} else {
						document.iForm.registerListNo.value = $table.data("num");
						
						$.popAction.width = 1200;
						$.popAction.height = 700;
						$.popAction.target = "dplctPopup";
						$.popAction.url = baseInfo.pop02;
						$.popAction.form = document.iForm;
						$.popAction.init();
					}
				}
			});
		})
	}
	
	$.resetRegisterData = function(num){
		var $table = $(".registerList").eq(num);
		
		if($("input[name='procType']").val() == baseInfo.insertKey) {
			$table.find($("input[name='registerList.registerNm']")).val("");
			$table.find($("input[name='registerList.registerGender']")).val("");
			$table.find($("input[name='registerList.registerBirthday']")).val("");
			$table.find($("input[name='registerList.registerBirthday']")).prev().val("");
		}
		$table.find($("input[name='registerList.registerHp1']")).val("");
	}
	
	$.addRegisterData = function(num){
		var $table = $(".registerList").eq(num);
		$table.find($("input[name='dplctCheck']")).val("Y");
		$table.find($("input[name='registerList.registerHp1']")).prop("readonly", true);
		$table.find($(".dplctCheckBtn")).html("수정");
		$table.find($(".dplctCheckBtn")).addClass("modifyBtn");
		$table.find($(".dplctCheckBtn")).removeClass("dplctCheckBtn");
	}
	
	$.fn.addrBtnOnClickEvt = function(){
			$(".addr").addrOpenPopup();
	}
	
	$.fn.modifyBtnOnClickEvt = function(){
		$(this).on("click", ".modifyBtn", function(){
			var $this = $(this);
			var $table = $this.closest("table");
				
			$table.find($("input[name='dplctCheck']")).val("");
			$table.find($("input[name='registerList.registerHp1']")).prop("readonly", false);
			$table.find($(".modifyBtn")).html("중복검사");
			$table.find($(".modifyBtn")).addClass("dplctCheckBtn");
			$table.find($(".modifyBtn")).removeClass("modifyBtn");
		})
	}
	
	$.fn.singleFamilyChangeEvt = function(){
		$(this).on("change", ".singleFam", function(){
			var $this = $(this);
			if($this.val()=='Y') {
				if($("input[name='procType']").val() == baseInfo.updateKey){
					if($("input[name='singleFamily']").val() == 1){
						alert("이미 가족관계가 있는 경험자입니다.");
						if(!confirm("가족관계를 해제하겠습니까?")){
							$this.prop("checked",false);
							return false;
						}else{
							$.ajax({
								type: 'POST',
								url: '/ncts/distrauma/risk2/spt/deleteFamilyRel.do',
								data: $("#iForm").serialize(),
								dataType: "json",
								success: function(data) {
									alert("가족관계가 해제 후 1가구 등록이 되었습니다.");	
									("input[name='singleFamily']").val(0);
								}
							});		
						}
					}else{
						$.ajax({
							type: 'POST',
							url: '/ncts/distrauma/risk2/spt/insertSingleFamilyRel.do',
							data: $("#iForm").serialize(),
							dataType: "json",
							success: function(data) {
								alert("1가구 등록이 되었습니다.");
							}
						});		
					}
				}
			}else{
				if($("input[name='procType']").val() == baseInfo.updateKey){
					if($("input[name='singleFamily']").val() == 0){
						$.ajax({
							type: 'POST',
							url: '/ncts/distrauma/risk2/spt/deleteSingleFamilyRel.do',
							data: $("#iForm").serialize(),
							dataType: "json",
							success: function(data) {
								alert("1가구 등록이 해제되었습니다.");	
								$("input[name='registerList.singleFam'][value='N']").attr("checked",true);
							}
						});
					}
				}
			}
		})
	}
	
	$.fn.unknownRegistChangeEvt = function(){
		var _this=$(this);
		
		_this.on("change", function(){
			var $this=$(this);
			if($this.is(":checked")) {
				$this.parent().parent().find(".registerBirthday").val("");
				$this.parent().parent().find("input[name='registerList.registerBirthday']").val("");
				$this.parent().parent().find(".registerBirthday").attr("disabled",true);
			}else{
				$this.parent().parent().find(".registerBirthday").attr("disabled",false);
			}
		});
	}
	
	$.initView = function(){		
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$.onClickTableTr();
		$("input[name='procType']").val(baseInfo.insertKey);
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procAction();
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);		
		$(".addBtn").addBtnOnClickEvt();
		$(".unknownBirth").unknownRegistChangeEvt();	
		$("body").singleFamilyChangeEvt();	
		$("body").textControlOnChangeEvt();
		$("body").registerRelChangeEvt22();
		$.formSetting();
		$("body").dplctCheckBtnOnClickEvt();
		$("body").modifyBtnOnClickEvt();		
		$("body").addrBtnOnClickEvt();		
		$("body").on("click", ".addBtn", function(){
			$.formSetting();
		})
	}	
	
	$('.msfrtnRegist tr').dblclick(function() {
        $.selectRegisterDetail();
    });
	$.initView();
})

$(document).on("change keyup", ".phoneNumber", function() {
	$(this).val( $(this).val().replace(/[^0-9]/g, "").replace(/(^02|^0505|^1[0-9]{3}|^0[0-9]{2})([0-9]+)?([0-9]{4})$/,"$1-$2-$3").replace("--", "-") ); 
});

function jusoCallBack(addrInfo){
		var $target = $("."+addrClass).closest("tr").before().find(".addrTxt");
		$target.val(addrInfo.roadAddrPart1+" "+addrInfo.roadAddrPart2+" "+addrInfo.addrDetail+" "+addrInfo.zipNo);
	}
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
                <input type="hidden" name="distType" value="B">
				<input type="hidden" name="registerSeq" value="<c:out value='${param.registerSeq}'/>">
				<input type="hidden" name="singleFamily" value="">
				<input type="hidden" id="distSeq" name="distSeq" value="<c:out value='${param.distSeq}'/>">
				<%-- <input type="hidden" id="centerCd" name="centerCd" value="${param.centerCd}"> --%>
				<input type="hidden" id="seSeq" name="seSeq" value="<c:out value='${param.seSeq}'/>">
				<input type="hidden" id="infectious" name="infectious" value="<c:out value='${param.infectious}'/>">
				<input type="hidden" id="trSeq" name="trSeq">
				<input type="hidden" id="cstiSeq" name="cstiSeq" value="">
				<input type="hidden" id="searchCondition6" name="searchCondition6" value="<c:out value='${param.searchCondition6}'/>">
				<input type="hidden" id="searchCondition7" name="searchCondition7" value="<c:out value='${param.searchCondition7}'/>">
				<div class="fL wp70">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">재난명</label>
						</li>
						<li class="w150">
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
						<li class="w150">
							<input type="text" id="searchKeyword2" name="searchKeyword2" value="<c:out value='${not empty param.registerSeq ?param.searchKeyword2:param.registerSeq}'/>" class="form-control">
						</li>
						<li class="smart-form ml5">
						    <label class="label">연락처</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword3" name="searchKeyword3" value="<c:out value='${not empty param.registerSeq ?param.searchKeyword3:""}'/>" class="form-control onlyNum">
						</li>
						<li class="smart-form ml5">
						    <label class="label">상담자</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword4" name="searchKeyword4" value="<c:out value='${not empty param.registerSeq ?param.searchKeyword4:""}'/>" class="form-control">
						</li>
						<li class="ml10">
							<button class="btn btn-primary searchReset" id="searchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				<div class="fR wp25">
					<ul class="searchAreaBox fR">
						<li><button class="btn btn-primary ml2" type="button" id="saveBtn"><i class="fa fa-edit" title="등록"></i> 등록</button></li>
						<li><button class="btn btn-danger ml2"  type="button" id="delBtn"><i class="fa fa-cut" title="삭제"></i> 삭제</button></li>
					</ul>
				</div>
				<%-- <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="list"     name="formType"/>
					<jsp:param value="2,3,4"     name="buttonYn"/>
				</jsp:include> --%>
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
						<%-- <input type="hidden" name="centerCd" value="${param.centerCd}"> --%>
						<input type="hidden" id="registerSeq" name="registerSeq">
						<input type="hidden" id="searchKeyword4" name="searchKeyword4" value="">
						<input type="hidden" name="searchCondition1" value="">
						<input type="hidden" name="searchKeyword1" value="">
						<input type="hidden" id="registerListNo" name="registerListNo" value="">
						<table class="table table-bordered tb_type03 registerList" data-num="0">
							<colgroup>
								<col width="10.5%">
								<col width="14.5%">
								<col width="12.5%">
								<col width="12.5%">
								<col width="12.5%">
								<col width="12.5%">
								<col width="12.5%">
								<col width="12.5%">
							</colgroup>
							<tbody id="addRegisterTable">
								<tr>
									<th>등록일</th>
									<td>
										<label class="input col w130"><i class="icon-append fa fa-calendar"></i>
											<input type="text" name="registerList.registerDe" class="date inputcal tt firstPicker">
										</label>
									</td>
									<th>이름*</th>
									<td>
										<label class="input w150">
											<input type="text" name="registerList.registerNm">
										</label>
									</td>
									<th>성별</th>
									<td>
										<label class="select col w150 mr5">
											<select name="registerList.registerGender">
												<c:forEach var="cd" items="${codeMap.SYS02 }">
													<option value="<c:out value='${cd.CODE}'/>"><c:out value="${cd.CODE_NM }"/></option>
												</c:forEach>
											</select> <i></i>
										</label>
									</td>
									<th>생년월일</th>
									<td>
										<label class="input w150"><i class="icon-append fa fa-calendar"></i>
											<input type="text" name="registerList.registerBirthday" class="date inputcal registerBirthday" >
										</label>
										<label class="checkbox checkboxCenter col"><input type="checkbox"  class="unknownBirth" name="registerList.unknownRegisterBirthday" value="Y"><i></i></label>
										<span class="col mt7 ml30" style="margin-right:21px">미상</span>
									</td>
								</tr>
								<tr>
									<th>개입 가구규모</th>
									<td>
									<div class="inline-group col devProgressStat1">
											<label class="radio">
												<input type="radio"  class="singleFam"  name="registerList.singleFam_0" value="Y"><i></i>개인가구
											</label>
											<label class="radio">
												<input type="radio" class="singleFam"   name="registerList.singleFam_0" value="N"><i></i>가구단위
											</label>
										</div>
									</td>
									<th>구분</th>
									<td>
										<label class="select col w150 mr5">
											<select name="registerList.seSeq" class="firstGubun">
												<option value="">선택</option>
												<c:forEach var="list" items="${selist }">
													<option value="<c:out value='${list.SE_SEQ}'/>"><c:out value="${list.SE }"/></option>
												</c:forEach>
											</select> <i></i>
										</label>
									</td>
									<th>고유번호</th>
									<td>
										<label class="input w150 col">
											<input type="text" class="w50 telChk" name="registerList.registerNo" readonly>
										</label>
									</td>
									<th>내/외국인 구분</th>
									<td>
										<label class="select col w150 mr5">
											<select name="registerList.forignAt">
													<option value="">선택</option>
													<option value="N">내국인</option>
													<option value="Y">외국인</option>
													<option value="X">미파악</option>
											</select> <i></i>
										</label>
									</td>
								</tr>
								<tr>
									<th rowspan="3">연락처</th>
									<td colspan="7">
										<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType1" value="Y"><i></i></label>
										<span class="col mt7 ml30" style="margin-right:21px">본인</span>
										<span class="col mt7 ml5 mr5">자택 : </span>
										<label class="input w150 col">
											<input type="text" class="w50 phoneNumber onlyNum" maxlength="13"  name="registerList.registerTel1">
										</label>
										<span class="col mt7 ml5 mr5">핸드폰 : </span>
										<label class="input w150 col ml5 registerPhone">
											<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerHp1">
										</label>
										<button class="btn btn-primary ml2 dplctCheckBtn" type="button"> 중복검사</button>
										<input type="hidden" name="dplctCheck">
									</td>
								</tr>
								<tr>
									<td colspan="7">
										<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType2" value="Y"><i></i></label>
										<span class="col mt7 ml30 mr5">본인아님 관계 : </span>
										<label class="input w150 col ">
											<input type="text" class="w50" name="registerList.registerHpRel2">
										</label>
										<span class="col mt7 ml5 mr5">연락처 : </span>
										<label class="input w150 col ml5">
											<input type="text" class="w50 phoneNumber onlyNum"  maxlength="13" name="registerList.registerHp2">
										</label>
									</td>
								</tr>
								<tr>
									<td colspan="7">
										<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType3" value="Y"><i></i></label>
										<span class="col mt7 ml30 mr5">본인아님 관계 : </span>
										<label class="input w150 col ">
											<input type="text" class="w50" name="registerList.registerHpRel3">
										</label>
										<span class="col mt7 ml5 mr5">연락처 : </span>
										<label class="input w150 col ml5">
											<input type="text" class="w50 phoneNumber onlyNum"  maxlength="13" name="registerList.registerHp3">
										</label>
									</td>
								</tr>
										<tr>
										    <th>경험자구분*</th>
										    <td colspan="19" class="bdr0">
										        <div class="inline-group m0 devRegisterRel">
										            <label class="radio">
										                <input type="radio" class="registerMainRel1 selectOpen" name="registerList.registerRel_0" value="1">
										                <i></i>1차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail">
										                    <option value="">선택</option>
										                    <c:choose>
										                        <c:when test="${dist.DIST_TYPE eq 4 and dist.DIST_TYPE_FRM ne 1}">
										                            <option value="01">확진자</option>
										                            <option value="07">밀접접촉자</option>
										                        </c:when>
										                        <c:otherwise>
										                            <option value="01">부상/상해 있음</option>
										                            <option value="07">부상/상해 없음</option>
										                            <option value="02">이재민</option>
										                            <option value="03">실종자</option>
										                            <option value="04">기타</option>
										                        </c:otherwise>
										                    </c:choose>
										                </select><i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel2 selectOpen" name="registerList.registerRel_0" value="2">
										                <i></i>2차 경험자(1차경험자 사망)
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail05">
										                    <option value="">선택</option>
										                    <option value="01">배우자</option>
										                    <option value="02">부모</option>
										                    <option value="03">자녀</option>
										                    <option value="04">형제/자매</option>
										                    <option value="05">(외)조부모</option>
										                    <option value="06">친.인척</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel3 selectOpen" name="registerList.registerRel_0" value="3">
										                <i></i>2차 경험자(1차경험자 생존)
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail06">
										                    <option value="">선택</option>
										                    <option value="01">배우자</option>
										                    <option value="02">부모</option>
										                    <option value="03">자녀</option>
										                    <option value="04">형제/자매</option>
										                    <option value="05">(외)조부모</option>
										                    <option value="06">친.인척</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel21 selectOpen" name="registerList.registerRel" value="4">
										                <i></i>3차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail03">
										                    <option value="">선택</option>
										                    <option value="01">경찰</option>
										                    <option value="02">소방</option>
										                    <option value="03">의료</option>
										                    <option value="04">행정</option>
										                    <option value="05">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel4 selectOpen" name="registerList.registerRel" value="5">
										                <i></i>4차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail02">
										                    <option value="">선택</option>
										                    <option value="04">지역주민</option>
										                    <option value="06">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel12 selectOpen" name="registerList.registerRel" value="6">
										                <i></i>5차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail04">
										                    <option value="">선택</option>
										                    <option value="05">일반국민</option>
										                    <option value="06">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel13" name="registerList.registerRel" value="7">
										                <i></i>사망자
										            </label>
										        </div>
										    </td>
										</tr>
										<%-- </c:otherwise>
										</c:choose> --%>
								<!-- //재난명 검색 전 페이지 들어오면 보이는 경험자 구분 -->
								
								<c:if test="${dist.DIST_TYPE eq '4'}">
										<tr>
											<th>감염현황*</th>
											<td colspan="7">
												<label class="select w100 col">
													<select name="registerList.infectionStat" class="">
														<option value="">선택</option>
														<option value="01">감염됨</option>
														<option value="02">감염안됨</option>
														<option value="03">검사중</option>
													</select><i></i>
												</label>
												<label class="select w100 col ml6">
													<select name="registerList.infectionStatDetail" class="">
														<option value="">선택</option>
														<option value="01">치료중</option>
														<option value="02">완치</option>
													</select><i></i>
												</label>
												<span class="col mt7 mr5 ml6">확진일 : </span>
												<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
													<input type="text" class="date inputcal tt" name="registerList.confirmDe">
												</label>
											</td>
										</tr>
										<tr>
											<th>격리현황*</th>
											<td colspan="7">
												<label class="select w100 col">
													<select name="registerList.isolationAt" class="">
														<option value="">선택</option>
														<option value="Y">유</option>
														<option value="N">무</option>
														<option value="99">기타</option>
													</select><i></i>
												</label>
												<p class="col mt7 mr5 ml6">시작일 : </p>
												<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
													<input type="text" class="date inputcal tt" name="registerList.isolationDe">
												</label>
												<label class="select w100 col ml6">
													<select name="registerList.isolationStat" class="">
														<option value="">선택</option>
														<option value="01">능동감시</option>
														<option value="02">자가격리</option>
														<option value="03">시설격리</option>
														<option value="04">기타</option>
													</select><i></i>
												</label>
											</td>
										</tr>
								</c:if>
								<!-- //재난명 검색 전 페이지 들어오면 보이는 감염현황 -->
								<tr>
									<th rowspan="2">주소</th>
						        	<th><span class="col mt10 ml15">재난이전</span>
						        	<button class="btn btn-primary col addr addr1" type="button" style="padding: 7px 13px;margin-left: 35px;" data-seq="0"><i class="fa fa-search" title="조회"></i>주소검색</button>
						        	</th>
									<td colspan="8">
										<label class="input col" style="width: calc(100% - 100px);float: left;">
											<input type="text" class="addrTxt resetAddr" id="residence1" name="registerList.residence1" value="<c:out value='${result.RESIDENCE1}'/>"  readonly>
										</label>
									</td>
								</tr>
								<tr>
									<th><span class="col mt10 ml15">재난이후</span>
									<button class="btn btn-primary col addr addr2" type="button" style="padding: 7px 13px;margin-left: 35px;" data-seq="0"><i class="fa fa-search" title="조회"></i>주소검색</button>
									</th>
										<td colspan="8">
											<label class="input col" style="width: calc(100% - 100px);float: left;">
												<input type="text" class="addrTxt resetAddr" id="residence2" name="registerList.residence2" value="<c:out value='${result.RESIDENCE2}'/>" readonly >
											</label>
										</td>
								</tr>
								<tr>
									<th>동의서업로드</th>
									<td colspan="9">
						        		<input type="file" name="file_1"/>
									</td>
								</tr>
								<tr>
									<th>동의여부</th>
									<td colspan="7">
										<div class="inline-group col devProgressStat">
											<label class="radio">
												<input type="radio" name="registerList.progressStat_0" value="01"><i></i>비동의
											</label>
											<span class="col mt10 mr5">동의(</span>
											<label class="radio">
												<input type="radio" name="registerList.progressStat_0" value="02"><i></i>구두
											</label>
											<label class="radio">
												<input type="radio" name="registerList.progressStat_0" value="03"><i></i>서면
											</label>
											<label class="radio">
												<input type="radio" name="registerList.progressStat_0" value="04"><i></i>문자
											</label>
											<label class="radio">
												<input type="radio" name="registerList.progressStat_0" value="05"><i></i>이메일
											</label>
											<span class="col mt10 mr5">)</span>
										</div>
									</td>
								</tr>
							</tbody>
							<tfoot>
							</tfoot>
						</table>
						<div class="fR mt5 mb5">	
							<label class="input col">								
								<button class="btn btn-primary ml2 addBtn" data-type="register" type="button">
								    <i class="fa fa-plus-square" title="경험자추가"></i> 경험자추가
								</button>
							</label>
						</div>
					</form>
				</article>
			</div>
			<div class="row" style="margin-top: 10px;">
				<article class="col-md-12 col-lg-12" id="registerList">
					<table class="table table-bordered tb_type01 listtable msfrtnRegist">
						<colgroup>
							<col width="5%">
							<col width="10%">
							<col width="15%">
							<col width="10%">
							<col width="15%">
							<col width="10%">
							<col width="10%">
							<col width="15%">
							<col width="10%">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th>번호</th>
								<th>등록일</th>
								<th>재난구분</th>
								<th>이름</th>
								<th>성별</th>
								<th>생년월일</th>
								<th>연락처</th>
								<th>경험자구분</th>
								<th>상담자</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr ><td colspan="10">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="idx">
								<tr>
									<td class="invisible">
										<input type="checkbox" class="index" value="<c:out value='${list.REGISTER_SEQ }'/>">
										<input type="hidden" name="registerStateCd" value="<c:out value='${list.REGISTER_STATE_CD }'/>">
									</td>
									<td><fmt:formatNumber value="${list.ROWNUM}" pattern="0"/></td>
									<td><c:out value="${list.REGISTER_DE}"/></td>
									<td><c:out value="${list.SE_NM}"/></td>
									<td><c:out value="${list.REGISTER_NM}"/></td>
									<td><c:out value="${list.REGISTER_GENDER_TXT}"/></td>
									<td><c:out value="${list.REGISTER_BIRTHDAY}"/></td>
									<td><c:out value="${list.REGISTER_HP1}"/></td>
									<td>
										<c:choose>
											<c:when test="${list.REGISTER_REL1 eq '1'}">1차경험자</c:when>
											<c:when test="${list.REGISTER_REL2 eq '2'}">2차 경험자(1차경험자 사망)</c:when>
											<c:when test="${list.REGISTER_REL3 eq '3'}">2차 경험자(1차경험자 생존)</c:when>
											<c:when test="${list.REGISTER_REL21 eq '4'}">3차 경험자</c:when>
											<c:when test="${list.REGISTER_REL4 eq '5'}">4차 경험자</c:when>
											<c:when test="${list.REGISTER_REL12 eq '6'}">5차 경험자</c:when>
											<%-- <c:when test="${list.REGISTER_REL5 eq 'Y'}">확진자</c:when>
											<c:when test="${list.REGISTER_REL6 eq 'Y'}">자가격리자</c:when>
											<c:when test="${list.REGISTER_REL7 eq 'Y'}">밀접접촉자</c:when>
											<c:when test="${list.REGISTER_REL8 eq 'Y'}">유가족</c:when>
											<c:when test="${list.REGISTER_REL9 eq 'Y'}">대응인력</c:when>
											<c:when test="${list.REGISTER_REL10 eq 'Y'}">일반인</c:when>
											<c:when test="${list.REGISTER_REL11 eq 'Y'}">기타</c:when> --%>
											<c:when test="${list.REGISTER_REL13 eq '7'}">사망자</c:when>
										</c:choose>
									</td>
									<td><c:out value="${list.LAST_UPDUSR_NM }"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->
</div>
<!-- END MAIN CONTENT -->
			
<script id="addRegisterUser-template" type="text/x-handlebars-template">
<table class="table table-bordered tb_type03 registerList mt10" data-num="{{num}}">
	<colgroup>
		<col width="10.5%">
		<col width="14.5%">
		<col width="12.5%">
		<col width="12.5%">
		<col width="12.5%">
		<col width="12.5%">
		<col width="12.5%">
		<col width="12.5%">
	</colgroup>
	<tbody id="addRegisterTable">
		<tr>
			<th>등록일</th>
			<td>
				<label class="input col w130"><i class="icon-append fa fa-calendar"></i>
					<input type="text" name="registerList.registerDe" class="date inputcal tt">
				</label>
			</td>
			<th>이름*</th>
			<td>
				<label class="input w150">
					<input type="text" name="registerList.registerNm">
				</label>
			</td>
			<th>성별</th>
			<td>
				<label class="select col w150 mr5">
					<select name="registerList.registerGender">
						<c:forEach var="cd" items="${codeMap.SYS02 }">
							<option value="<c:out value='${cd.CODE}'/>"><c:out value="${cd.CODE_NM }"/></option>
						</c:forEach>
					</select> <i></i>
				</label>
			</td>
			<th>생년월일</th>
			<td>
				<label class="input w150"><i class="icon-append fa fa-calendar"></i>
					<input type="text" name="registerList.registerBirthday" class="date inputcal registerBirthday" >
				</label>
				<label class="checkbox checkboxCenter col"><input type="checkbox" class="unknownBirth" name="registerList.unknownRegisterBirthday" value="Y"><i></i></label>
				<span class="col mt7 ml30" style="margin-right:21px">미상</span>
			</td>
		</tr>
		<tr>
            <th>개입 가구규모</th>
			<td>
				<div class="inline-group col devProgressStat1">
				<label class="radio">
					<input type="radio"  class="singleFam"  name="registerList.singleFam" value="Y"><i></i>개인가구
				</label>
				<label class="radio">
					<input type="radio" class="singleFam"   name="registerList.singleFam" value="N"><i></i>가구단위
				</label>
			</div>
			</td>
			<th>구분</th>
			<td>
				<label class="select col w150 mr5">
					<select name="registerList.seSeq" class="gubun">
						<option value="00">선택</option>
						<c:forEach var="list" items="${selist }">
							<option value="<c:out value='${list.SE_SEQ}'/>"><c:out value="${list.SE }"/></option>
						</c:forEach>
					</select> <i></i>
				</label>
			</td>
			<th>고유번호</th>
			<td>
				<label class="input w150 col">
					<input type="text" class="w50 telChk" name="registerList.registerNo" readonly>
				</label>
			</td>
			<th>내/외국인 구분</th>
			<td>
				<label class="select col w150 mr5">
					<select name="registerList.forignAt">
							<option value="">선택</option>
							<option value="N">내국인</option>
							<option value="Y">외국인</option>
							<option value="X">미파악</option>
					</select> <i></i>
				</label>
			</td>
		</tr>
		<tr>
			<th rowspan="3">연락처</th>
			<td colspan="7">
				<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType1" value="Y"><i></i></label>
				<span class="col mt7 ml30 mr5" style="margin-right:21px">본인</span>
				<span class="col mt7 ml5 mr5">자택 : </span>
				<label class="input w150 col">
					<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerTel1">
				</label>
				<span class="col mt7 ml5 mr5">핸드폰 : </span>
				<label class="input w150 col ml5">
					<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerHp1">
				</label>
				<button class="btn btn-primary ml2 dplctCheckBtn" type="button"> 중복검사</button>
				<input type="hidden" name="dplctCheck">
			</td>
		</tr>
		<tr>
			<td colspan="7">
				<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType2" value="Y"><i></i></label>
				<span class="col mt7 ml30 mr5">본인아님 관계 : </span>
				<label class="input w150 col">
					<input type="text" class="w50" name="registerList.registerHpRel2">
				</label>
				<span class="col mt7 ml5 mr5">연락처 : </span>
				<label class="input w150 col ml5">
					<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerHp2">
				</label>
			</td>
		</tr>
		<tr>
			<td colspan="7">
				<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType3" value="Y"><i></i></label>
				<span class="col mt7 ml30 mr5">본인아님 관계 : </span>
				<label class="input w150 col">
					<input type="text" class="w50" name="registerList.registerHpRel3">
				</label>
				<span class="col mt7 ml5 mr5">연락처 : </span>
				<label class="input w150 col ml5">
					<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerHp3">
				</label>
			</td>
		</tr>
			<tr>
										    <th>경험자구분*</th>
										    <td colspan="19" class="bdr0">
										        <div class="inline-group m0 devRegisterRel">
										            <label class="radio">
										                <input type="radio" class="registerMainRel1 selectOpen" name="registerList.registerRel" value="1">
										                <i></i>1차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail">
										                    <option value="">선택</option>
										                    <c:choose>
										                        <c:when test="${dist.DIST_TYPE eq 4 and dist.DIST_TYPE_FRM ne 1}">
										                            <option value="01">확진자</option>
										                            <option value="07">밀접접촉자</option>
										                        </c:when>
										                        <c:otherwise>
										                            <option value="01">부상/상해 있음</option>
										                            <option value="07">부상/상해 없음</option>
										                            <option value="02">이재민</option>
										                            <option value="03">실종자</option>
										                            <option value="04">기타</option>
										                        </c:otherwise>
										                    </c:choose>
										                </select><i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel2 selectOpen" name="registerList.registerRel" value="2">
										                <i></i>2차 경험자(1차경험자 사망)
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail05">
										                    <option value="">선택</option>
										                    <option value="01">배우자</option>
										                    <option value="02">부모</option>
										                    <option value="03">자녀</option>
										                    <option value="04">형제/자매</option>
										                    <option value="05">(외)조부모</option>
										                    <option value="06">친.인척</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel3 selectOpen" name="registerList.registerRel" value="3">
										                <i></i>2차 경험자(1차경험자 생존)
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail06">
										                    <option value="">선택</option>
										                    <option value="01">배우자</option>
										                    <option value="02">부모</option>
										                    <option value="03">자녀</option>
										                    <option value="04">형제/자매</option>
										                    <option value="05">(외)조부모</option>
										                    <option value="06">친.인척</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel21 selectOpen" name="registerList.registerRel" value="4">
										                <i></i>3차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail03">
										                    <option value="">선택</option>
										                    <option value="01">경찰</option>
										                    <option value="02">소방</option>
										                    <option value="03">의료</option>
										                    <option value="04">행정</option>
										                    <option value="05">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel4 selectOpen" name="registerList.registerRel" value="5">
										                <i></i>4차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail02">
										                    <option value="">선택</option>
										                    <option value="04">지역주민</option>
										                    <option value="06">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel12 selectOpen" name="registerList.registerRel" value="6">
										                <i></i>5차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail04">
										                    <option value="">선택</option>
										                    <option value="05">일반국민</option>
										                    <option value="06">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel13" name="registerList.registerRel" value="7">
										                <i></i>사망자
										            </label>
										        </div>
										    </td>
										</tr>
<c:if test="${dist.DIST_TYPE eq '4' and dist.DIST_TYPE_FRM ne '1'}">
			<tr>
				<th>감염현황*</th>
				<td colspan="7">
					<label class="select w100 col">
						<select name="registerList.infectionStat" class="">
							<option value="">선택</option>
							<option value="01" {{#ifeq INFECTION_STAT '01'}}selected{{/ifeq}}>감염됨</option>
							<option value="02" {{#ifeq INFECTION_STAT '02'}}selected{{/ifeq}}>감염안됨</option>
							<option value="03" {{#ifeq INFECTION_STAT '03'}}selected{{/ifeq}}>검사중</option>
						</select><i></i>
					</label>
					<label class="select w100 col ml6">
						<select name="registerList.infectionStatDetail" class="">
							<option value="">선택</option>
							<option value="01" {{#ifeq INFECTION_STAT_DETAIL '01'}}selected{{/ifeq}}>치료중</option>
							<option value="02" {{#ifeq INFECTION_STAT_DETAIL '02'}}selected{{/ifeq}}>완치</option>
						</select><i></i>
					</label>
					<span class="col mt7 mr5 ml6">확진일 : </span>
					<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
						<input type="text" class="date inputcal tt" name="registerList.confirmDe" value="{{CONFIRM_DE}}">
					</label>
				</td>
			</tr>
			<tr>
				<th>격리현황*</th>
				<td colspan="7">
					<label class="select w50 col">
						<select name="registerList.isolationAt" class="">
							<option value="">선택</option>
							<option value="Y" {{#ifeq ISOLATION_AT 'Y'}}selected{{/ifeq}}>유</option>
							<option value="N" {{#ifeq ISOLATION_AT 'N'}}selected{{/ifeq}}>무</option>
							<option value="99" {{#ifeq ISOLATION_AT '99'}}selected{{/ifeq}}>기타</option>
						</select><i></i>
					</label>
					<p class="col mt7 mr5 ml6">시작일 : </p>
					<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
						<input type="text" class="date inputcal tt" name="registerList.isolationDe" value="{{ISOLATION_DE}}">
					</label>
					<label class="select w100 col ml6">
						<select name="registerList.isolationStat" class="">
							<option value="">선택</option>
							<option value="01" {{#ifeq ISOLATION_STAT '01'}}selected{{/ifeq}}>능동감시</option>
							<option value="02" {{#ifeq ISOLATION_STAT '02'}}selected{{/ifeq}}>자가격리</option>
							<option value="03" {{#ifeq ISOLATION_STAT '03'}}selected{{/ifeq}}>시설격리</option>
							<option value="04" {{#ifeq ISOLATION_STAT '04'}}selected{{/ifeq}}>기타</option>
						</select><i></i>
					</label>
				</td>
			</tr>
		</c:if>
<tr>
									<th rowspan="2">주소</th>
						        	<th><span class="col mt10 ml15">재난이전</span>
						        	<button class="btn btn-primary col addr addr3" type="button" style="padding: 7px 13px;margin-left: 35px;" data-seq="0"><i class="fa fa-search" title="조회"></i>주소검색</button>
						        	</th>
									<td colspan="8">
										<label class="input col" style="width: calc(100% - 100px);float: left;">
											<input type="text" class="addrTxt resetAddr" id="residence1" name="registerList.residence1" value="<c:out value='${result.RESIDENCE1}'/>" readonly>
										</label>
									</td>
								</tr>
								<tr>
<th><span class="col mt10 ml15">재난이후</span>
						        	<button class="btn btn-primary col addr addr4" type="button" style="padding: 7px 13px;margin-left: 35px;" data-seq="0"><i class="fa fa-search" title="조회"></i>주소검색</button>
						        	</th>
										<td colspan="8">
											<label class="input col" style="width: calc(100% - 100px);float: left;">
												<input type="text" class="addrTxt resetAddr" id="residence2" name="registerList.residence2" value="<c:out value='${result.RESIDENCE2}'/>" readonly>
											</label>
										</td>
								</tr>
<th>동의서업로드</th>
									<td colspan="9">
						        		<input type="file" name="file"/>
									</td>
								</tr>
		<tr>
			<th>동의여부</th>
			<td colspan="7">
				<div class="inline-group col devProgressStat">
					<label class="radio">
						<input type="radio" name="registerList.progressStat" value="01" {{#ifeq PROGRESS_STAT '01'}}selected{{/ifeq}}><i></i>비동의
					</label>
					<span class="col mt10 mr5">동의(</span>
					<label class="radio">
						<input type="radio" name="registerList.progressStat" value="02" {{#ifeq PROGRESS_STAT '02'}}selected{{/ifeq}}><i></i>구두
					</label>
					<label class="radio">
						<input type="radio" name="registerList.progressStat" value="03" {{#ifeq PROGRESS_STAT '03'}}selected{{/ifeq}}><i></i>서면
					</label>
					<label class="radio">
						<input type="radio" name="registerList.progressStat" value="04" {{#ifeq PROGRESS_STAT '04'}}selected{{/ifeq}}><i></i>문자
					</label>
					<label class="radio">
						<input type="radio" name="registerList.progressStat" value="05" {{#ifeq PROGRESS_STAT '05'}}selected{{/ifeq}}><i></i>이메일
					</label>
					<span class="col mt10 mr5">)</span>
				</div>
			</td>
		</tr>
		<tr>
			<th>관리</th>
			<td colspan="7">
				<button class="btn btn-danger ml10 rowDelBtn" type="button" style="padding: 7px 13px;" data-type="table"><i class="fa fa-cut" title="조회"></i>삭제</button>
			</td>
		</tr>
	</tbody>
	<tfoot>
	</tfoot>
</table>
</script>
<script id="updRegister-template" type="text/x-handlebars-template">
<tr>
	<th>등록일</th>
	<td>
		<label class="input col w130"><i class="icon-append fa fa-calendar"></i>
			<input type="text" name="registerList.registerDe" class="date inputcal tt" value="{{REGISTER_DE}}">
		</label>
	</td>
	<th>이름*</th>
	<td>
		<label class="input w150">
			<input type="text" name="registerList.registerNm" value="{{REGISTER_NM}}">
		</label>
	</td>
	<th>성별</th>
	<td>
		<label class="select col w150 mr5">
			<select name="registerList.registerGender">
				<c:forEach var="cd" items="${codeMap.SYS02 }">
					<option value="<c:out value='${cd.CODE}'/>" {{#ifeq REGISTER_GENDER '<c:out value="${cd.CODE}"/>'}}selected{{/ifeq}}><c:out value="${cd.CODE_NM }"/></option>
				</c:forEach>
			</select> <i></i>
		</label>
	</td>
	<th>생년월일</th>
	<td>
		<label class="input w150"><i class="icon-append fa fa-calendar"></i>
			<input type="text" name="registerList.registerBirthday" class="date inputcal registerBirthday" value="{{REGISTER_BIRTHDAY}}">
		</label>
<label class="checkbox checkboxCenter col"><input type="checkbox" class="unknownBirth" name="registerList.unknownRegisterBirthday" value="Y" {{#ifeq UNKNOWN_REGISTER_BIRTHDAY 'Y'}}checked{{/ifeq}}><i></i></label>
				<span class="col mt7 ml30" style="margin-right:21px">미상</span>
	</td>
</tr>
<tr>
<th>개입 가구규모</th>
									<td>
<div class="inline-group col devProgressStat1">
											<label class="radio">
												<input type="radio"  class="singleFam"  name="registerList.singleFam_0" value="Y" {{#ifeq SINGLE_FAM 'Y'}}checked{{/ifeq}}><i></i>개인가구
											</label>
											<label class="radio">
												<input type="radio" class="singleFam"   name="registerList.singleFam_0" value="N" {{#ifeq SINGLE_FAM 'N'}}checked{{/ifeq}}><i></i>가구단위
											</label>
										</div>
									</td>
	<th>구분</th>
	<td>
		<label class="select col w150 mr5">
			<select name="registerList.seSeq">
				<option value="00">선택</option>
				<c:forEach var="list" items="${selist }">
					<option value="<c:out value='${list.SE_SEQ}'/>" {{#ifeq SE_SEQ '<c:out value="${list.SE_SEQ}"/>'}}selected{{/ifeq}}><c:out value="${list.SE }"/></option>
				</c:forEach>
			</select> <i></i>
		</label>
	</td>
	<th>고유번호</th>
	<td >
		<label class="input w150 col">
			<input type="text" class="w50 telChk" name="registerList.registerNo" readonly value="{{REGISTER_NO}}">
		</label>
	</td>
	<th>내/외국인 구분</th>
		<td>
		<label class="select col w150 mr5">
			<select name="registerList.forignAt">
					<option value="N" {{#ifeq FOREIGN_AT 'N'}}selected{{/ifeq}}>내국인</option>
					<option value="Y" {{#ifeq FOREIGN_AT 'Y'}}selected{{/ifeq}}>외국인</option>
			</select> <i></i>
		</label>
	</td>
</tr>
<tr>
	<th rowspan="3">연락처</th>
	<td colspan="7">
		<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType1" value="Y"{{#ifeq REGISTER_TYPE1 'Y'}}checked{{/ifeq}}><i></i></label>
		<span class="col mt7 ml30 mr5" style="margin-right:21px">본인</span>
		<span class="col mt7 ml5 mr5">자택 : </span>
		<label class="input w150 col">
			<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerTel1" data-tel1="{{REGISTER_TEL1}}" value="{{REGISTER_TEL1}}">
		</label>
		<span class="col mt7 ml5 mr5">핸드폰 : </span>
		<label class="input w150 col">
			<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerHp1" data-hp1="{{REGISTER_HP1}}" value="{{REGISTER_HP1}}">
		</label>
		<button class="btn btn-primary ml2 dplctCheckBtn" type="button"> 중복검사</button>
		<input type="hidden" name="dplctCheck">
	</td>
</tr>
<tr>
	<td colspan="7">
		<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType2" value="Y"{{#ifeq REGISTER_TYPE2 'Y'}}checked{{/ifeq}}><i></i></label>
		<span class="col mt7 ml30 mr5">본인아님 관계 : </span>
		<label class="input w150 col">
			<input type="text" class="w50" name="registerList.registerHpRel2" value="{{REGISTER_HP_REL2}}">
		</label>
		<span class="col mt7 ml5 mr5">연락처 : </span>
		<label class="input w150 col ml5">
			<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerHp2" value="{{REGISTER_HP2}}">
		</label>
	</td>
</tr>
<tr>
			<td colspan="7">
				<label class="checkbox checkboxCenter col"><input type="checkbox" name="registerList.registerType3" value="Y"><i></i></label>
				<span class="col mt7 ml30 mr5">본인아님 관계 : </span>
				<label class="input w150 col">
					<input type="text" class="w50" name="registerList.registerHpRel3">
				</label>
				<span class="col mt7 ml5 mr5">연락처 : </span>
				<label class="input w150 col ml5">
					<input type="text" class="w50 phoneNumber onlyNum" maxlength="13" name="registerList.registerHp3">
				</label>
			</td>
		</tr>
				<tr>
										    <th>경험자구분*</th>
										    <td colspan="19" class="bdr0">
										        <div class="inline-group m0 devRegisterRel">
										            <label class="radio">
										                <input type="radio" class="registerMainRel1 selectOpen" name="registerList.registerRel" value="1">
										                <i></i>1차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail">
										                    <option value="">선택</option>
										                    <c:choose>
										                        <c:when test="${dist.DIST_TYPE eq 4 and dist.DIST_TYPE_FRM ne 1}">
										                            <option value="01">확진자</option>
										                            <option value="07">밀접접촉자</option>
										                        </c:when>
										                        <c:otherwise>
										                            <option value="01">부상/상해 있음</option>
										                            <option value="07">부상/상해 없음</option>
										                            <option value="02">이재민</option>
										                            <option value="03">실종자</option>
										                            <option value="04">기타</option>
										                        </c:otherwise>
										                    </c:choose>
										                </select><i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel2 selectOpen" name="registerList.registerRel" value="2">
										                <i></i>2차 경험자(1차경험자 사망)
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail05">
										                    <option value="">선택</option>
										                    <option value="01">배우자</option>
										                    <option value="02">부모</option>
										                    <option value="03">자녀</option>
										                    <option value="04">형제/자매</option>
										                    <option value="05">(외)조부모</option>
										                    <option value="06">친.인척</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel3 selectOpen" name="registerList.registerRel" value="3">
										                <i></i>2차 경험자(1차경험자 생존)
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail06">
										                    <option value="">선택</option>
										                    <option value="01">배우자</option>
										                    <option value="02">부모</option>
										                    <option value="03">자녀</option>
										                    <option value="04">형제/자매</option>
										                    <option value="05">(외)조부모</option>
										                    <option value="06">친.인척</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel21 selectOpen" name="registerList.registerRel" value="4">
										                <i></i>3차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail03">
										                    <option value="">선택</option>
										                    <option value="01">경찰</option>
										                    <option value="02">소방</option>
										                    <option value="03">의료</option>
										                    <option value="04">행정</option>
										                    <option value="05">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel4 selectOpen" name="registerList.registerRel" value="5">
										                <i></i>4차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail02">
										                    <option value="">선택</option>
										                    <option value="04">지역주민</option>
										                    <option value="06">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel12 selectOpen" name="registerList.registerRel" value="6">
										                <i></i>5차 경험자
										            </label>
										            <label class="select col w150 mr5 radioSelect" style="display: none;">
										                <select name="registerList.registerRelDetail04">
										                    <option value="">선택</option>
										                    <option value="05">일반국민</option>
										                    <option value="06">기타</option>
										                </select> <i></i>
										            </label>
										            <label class="radio">
										                <input type="radio" class="registerMainRel13" name="registerList.registerRel" value="7">
										                <i></i>사망자
										            </label>
										        </div>
										    </td>
										</tr>
			<c:if test="${dist.DIST_TYPE eq '4' and dist.DIST_TYPE_FRM ne '1'}">
			<tr>
				<th>감염현황*</th>
				<td colspan="7">
					<label class="select w100 col">
						<select name="registerList.infectionStat" class="">
							<option value="">선택</option>
							<option value="01" {{#ifeq INFECTION_STAT '01'}}selected{{/ifeq}}>감염됨</option>
							<option value="02" {{#ifeq INFECTION_STAT '02'}}selected{{/ifeq}}>감염안됨</option>
							<option value="03" {{#ifeq INFECTION_STAT '03'}}selected{{/ifeq}}>검사중</option>
						</select><i></i>
					</label>
					<label class="select w100 col ml6">
						<select name="registerList.infectionStatDetail" class="">
							<option value="">선택</option>
							<option value="01" {{#ifeq INFECTION_STAT_DETAIL '01'}}selected{{/ifeq}}>치료중</option>
							<option value="02" {{#ifeq INFECTION_STAT_DETAIL '02'}}selected{{/ifeq}}>완치</option>
						</select><i></i>
					</label>
					<span class="col mt7 mr5 ml6">확진일 : </span>
					<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
						<input type="text" class="date inputcal tt" name="registerList.confirmDe" value="{{CONFIRM_DE}}">
					</label>
				</td>
			</tr>
			<tr>
				<th>격리현황*</th>
				<td colspan="7">
					<label class="select w50 col">
						<select name="registerList.isolationAt" class="">
							<option value="">선택</option>
							<option value="Y" {{#ifeq ISOLATION_AT 'Y'}}selected{{/ifeq}}>유</option>
							<option value="N" {{#ifeq ISOLATION_AT 'N'}}selected{{/ifeq}}>무</option>
							<option value="99" {{#ifeq ISOLATION_AT '99'}}selected{{/ifeq}}>기타</option>
						</select><i></i>
					</label>
					<p class="col mt7 mr5 ml6">시작일 : </p>
					<label class="input w120 col"><i class="icon-append fa fa-calendar"></i>
						<input type="text" class="date inputcal tt" name="registerList.isolationDe" value="{{ISOLATION_DE}}">
					</label>
					<label class="select w100 col ml6">
						<select name="registerList.isolationStat" class="">
							<option value="">선택</option>
							<option value="01" {{#ifeq ISOLATION_STAT '01'}}selected{{/ifeq}}>능동감시</option>
							<option value="02" {{#ifeq ISOLATION_STAT '02'}}selected{{/ifeq}}>자가격리</option>
							<option value="03" {{#ifeq ISOLATION_STAT '03'}}selected{{/ifeq}}>시설격리</option>
							<option value="04" {{#ifeq ISOLATION_STAT '04'}}selected{{/ifeq}}>기타</option>
						</select><i></i>
					</label>
				</td>
			</tr>
		</c:if>
<tr>
									<th rowspan="2">주소</th>
						        	<th><span class="col mt10 ml15">재난이전</span>
						        	<button class="btn btn-primary col addr addr1" type="button" style="padding: 7px 13px;margin-left: 35px;" data-seq="0"><i class="fa fa-search" title="조회"></i>주소검색</button>
						        	</th>

									<td colspan="8">
										<label class="input col" style="width: calc(100% - 100px);float: left;">
											<input type="text" class="addrTxt resetAddr" id="residence1" name="registerList.residence1" value="{{RESIDENCE1}}" readonly>
										</label>
										
									</td>
								</tr>
								<tr>
									<th><span class="col mt10 ml15">재난이후</span>
						        	<button class="btn btn-primary col addr addr2" type="button" style="padding: 7px 13px;margin-left: 35px;" data-seq="0"><i class="fa fa-search" title="조회"></i>주소검색</button>
						        	</th>
										<td colspan="8">
											<label class="input col" style="width: calc(100% - 100px);float: left;">
												<input type="text" class="addrTxt resetAddr" id="residence2" name="registerList.residence2" value="{{RESIDENCE2}}" readonly>
											</label>
											
										</td>
								</tr>
<tr>
									<th>동의서업로드</th>
									<td colspan="9">
										<div id="file_area" style="display:none;">
											<div id="div_file_display11" style="display:block;width:100%;height:22px;">
												<input type="hidden" name="atchFileId" value="{{ATCH_FILE_ID}}"/>
												<input type="hidden" id="hidden_fileUplaodChk" name="fileUplaodChk" value="U">
												<input type="hidden" id="hidden_fileUplaodSn" name="fileUplaodSn" value="{{FILE_SN}}">
												<div style="padding-top:2px;float:left;"><a href="/downLoadFile.do?atchFileId={{ATCH_FILE_ID}}&fileSn={{FILE_SN}}">{{ORIGNL_FILE_NM}}</a></div>
													<img src="/images/egovframework/icon_delete.gif" name="del_file" alt="" style="padding-top:3px;padding-left:5px;float:left;cursor:pointer;">
												</div>
											</div>
										</div>
						        		<div id="no_file_area" style="display:none;">
											<input type="file" name="file_1"/>
										</div>
									</td>
								</tr>
<tr>
	<th>동의여부</th>
	<td colspan="7">
		<div class="inline-group col devProgressStat">
			<label class="radio">
				<input type="radio" name="registerList.progressStat_0" value="01" {{#ifeq PROGRESS_STAT '01'}}checked{{/ifeq}}><i></i>비동의
			</label>
			<span class="col mt10 mr5">동의(</span>
			<label class="radio">
				<input type="radio" name="registerList.progressStat_0" value="02" {{#ifeq PROGRESS_STAT '02'}}checked{{/ifeq}}><i></i>구두
			</label>
			<label class="radio">
				<input type="radio" name="registerList.progressStat_0" value="03" {{#ifeq PROGRESS_STAT '03'}}checked{{/ifeq}}><i></i>서면
			</label>
			<label class="radio">
				<input type="radio" name="registerList.progressStat_0" value="04" {{#ifeq PROGRESS_STAT '04'}}checked{{/ifeq}}><i></i>문자
			</label>
			<label class="radio">
				<input type="radio" name="registerList.progressStat_0" value="05" {{#ifeq PROGRESS_STAT '05'}}checked{{/ifeq}}><i></i>이메일
			</label>
			<span class="col mt10 mr5">)</span>
		</div>
	</td>
</tr>
</script>