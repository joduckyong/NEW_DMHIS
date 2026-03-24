<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
#targetList tbody:hover { background-color: #e2e2e2 !important; }
#targetList tbody tr:hover { background-color:transparent !important; }
</style>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/distrauma/research/urlSearchPopup.do",
			sUrl : "/ncts/distrauma/risk2/common/registerListPopup.do",
			pop02 : "/ncts/research/researchRespondResultPopup.do",
	}
	
	$.fn.pdfSendBtnOnClickEvt = function(e){
    	$(this).on("click", function(){
    		/* excelPg = 1;
    		$.setCookie("fileDownloadToken","false");
            $.loadingBarStart(e);
            $.checkDownloadCheck(); */
            
    		var $this = $(this);
            
            var obj = $.hiddenObj($this.closest("tr").find(".index"));
            
    		document.vForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		document.ubiForm.jrf.value = "evalReport_"+ obj.pageType + ".jrf";
    		document.ubiForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		document.ubiForm.researchRegistSeq.value = $("#researchRegistSeq").val(); 
    		document.ubiForm.researchRegistSet.value = $("#researchRegistSet").val(); 
    		document.ubiForm.pageType.value = obj.pageType;
    		
    		popUbiReport();
    	})
    }
	
	$.fn.searchDetailBtnOnClickEvt = function(){
    	$(this).on("click", function(){
    		var $this = $(this);
    		var obj = $.hiddenObj($this.closest("tr").find(".index"));
    		document.vForm.respondSeq.value = $this.closest("tr").find(".index").val();
    		document.vForm.pageType.value = obj.pageType;
    		$.popAction.width = 1300;
			$.popAction.height = 650;
			$.popAction.target = "researchRespondResult1";
			$.popAction.url = baseInfo.pop02;
			$.popAction.form = document.vForm;
			$.popAction.init();
    	})
    }
	
	$.onClickTableTr2 = function(){
		var $listtable = $("#targetList tbody");
		
		$("body").on("click", "#targetList tbody tr", function(event){
			if ($(event.target).is("button")) return;

			var $this = $(this);
			var $chkbox = $this.find("td.invisible:first > input[type=checkbox]");
			var $hidden = $this.find("td.invisible:first > input[type=hidden]");
			var obj = {};  

			$("#targetList tbody").find('input[type=checkbox]').prop("checked", false);
			$("#targetList tbody").find('tr').removeClass("tr_clr_2");

			if($chkbox.is(":checked")){
				$chkbox.prop("checked", false);
				$this.removeClass("tr_clr_2");
			}else{
				if($hidden.length > 0){
					$hidden.each(function(){
						obj[$(this).attr("name")] = $(this).val(); 
					});
				}
				
				$chkbox.prop("checked", true);
				$this.addClass("tr_clr_2");
			}
		});

		$listtable.find("td.invisible:first > input[type=checkbox]").prop("checked", false);

		$listtable.on("dblclick", function(){
			if(typeof $.dblClickEvt !== "undefined" ) $.dblClickEvt();
		});

		$("body").on("click", ".searchDetailBtn", function(event){
			event.stopPropagation();
			$(".searchDetailBtn").searchDetailBtnOnClickEvt();
		});

		$("body").on("click", ".pdfSendBtn", function(event){
			event.stopPropagation();
			$(".pdfSendBtn").pdfSendBtnOnClickEvt();
		})
	}

	
	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;
		var indexElement = $(".tr_clr_2 input[value="+index+"]");
		if(document.vForm.researchRegistSeq.value != index) $("#currentPageNo").val("1");
		var $selector = $(".index:checked");
		var obj = $.hiddenObj($selector);
		document.sForm.researchRegistSeq.value = index;
		document.sForm.researchRegistSet.value = obj.researchRegistSet;
		document.vForm.researchRegistSeq.value = index;
		document.vForm.researchRegistSet.value = obj.researchRegistSet;
		
		var pageNo = $("#currentPageNo").val();
		if(pageNo == undefined) pageNo = "1";
		
		$.loadingBarStart();
		
		$.ajax({
			type : "GET",
			url: "/ncts/distrauma/research/researchRespondManualPopup.do",
			data: {
				"researchRegistSeq" : index,
				"researchRegistSet" : obj.researchRegistSet,
				"currentPageNo" : pageNo,
				"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType : "html",
			contentType: "text/html;charset=UTF-8",
			success: function(result) {
				$.onClickTableTr2();
				var substring = result.substring(result.indexOf('<table'), result.indexOf('</body>'));
				$("#targetList").html(substring);
				var $searchBox = $(".respondSearch .searchAreaBox");
				$searchBox.find("input[type='text']").val("");
				
				/* if(indexElement.data("set") == "3") {
					$searchBox.eq(0).hide();
					$searchBox.eq(0).find("input[type='text']").val("");
					$searchBox.eq(1).show();
				}
				else {
					$searchBox.eq(0).show();
					$searchBox.eq(1).hide();
					$searchBox.eq(1).find("input[type='text']").val("");
				} */
				$(".respondSearch").removeClass("invisible");
				
				$.loadingBarClose();
			},
			error:function(request,status,error){
		        console.log("code = "+ request.status + " message = " + request.responseText + " error = " + error); // 실패 시 처리
		    },
		})
	}
	
	$.dataDetail2 = function(index){
		if($.isNullStr(index)) return false;
		if(document.vForm.researchRegistSeq.value != index) $("#currentPageNo").val("1");
		var $selector = $(".index:checked");
		var obj = $.hiddenObj($selector);
		document.vForm.researchRegistSeq.value = index;
		document.vForm.researchRegistSet.value = obj.researchRegistSet;
		
		var pageNo = $("#currentPageNo").val();
		if(pageNo == undefined) {
			pageNo = "1";
			document.vForm.currentPageNo.value = pageNo;
		}
		
		$.loadingBarStart();
		
		$.ajax({
			type : "GET",
			url: "/ncts/distrauma/research/researchRespondManualPopup.do",
			data: $("#vForm").serialize(),
			dataType : "html",
			contentType: "text/html;charset=UTF-8",
			success: function(result) {
				var substring = result.substring(result.indexOf('<table'), result.indexOf('</body>'));
				$("#targetList").html(substring);
				
				$.loadingBarClose();
			},
		})
	}
	
	$.fn.procBtnOnClickEvt = function(){
		$(this).on("click", function(){
			var $this = $(this);
			var $selector = $("#targetList .index:checked");
			if($selector.length == 0) {
				alert("항목을 선택하시기 바랍니다.");
				return false;
			}
			
			var obj = $.hiddenObj($selector);
			
			document.vForm.respondSeq.value = $selector.val();
    		document.vForm.pageType.value = obj.pageType;
    		
    		$.ajax({
				type: 'POST',
				url: "/ncts/distrauma/research/updateDistraumaResearchManualImport.do",
				data: $("#vForm").serialize(),
				dataType: "json",
				success: function(data) {
					if(data.success == "success"){
						alert("불러오기가 완료되었습니다.");
						self.opener.$.searchAction();
						self.close();
					} else alert(data.msg);
				}
			});
		})
	}
	
	$.searchAction = function(){
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
            submit();
        }
	}
	
	$.extend({
		linkPage2 : function(no){
			$("#currentPageNo").val(no);
		}
	})
	
	$.fn.targetPagingBtnOnClickEvt = function(){
		$(this).on("click", "#targetList .pagination a, .respondSearchBtn", function(){
			var $this = $(this);
			$.dataDetail2($("input.index:checked").val());
		})
	}
	
	$.fn.orderBtnOnClickEvt = function(){
		var _this = $(this);
		_this.on("click", function(){
			var orderSeq = $(this).data("orderSeq");
			$("#orderSeq").val(orderSeq);
			$.searchAction();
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
	
	$.initView = function(){
		$.onClickTableTr();
		
		$.addSearchResetBtnControl();
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#selectBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$(".orderBtn").orderBtnOnClickEvt();
		$(".devNum").onlyNumber(11);
		$("body").targetPagingBtnOnClickEvt();
		
	}
	
	$.initView();
})
</script>

<form id="ubiForm" name="ubiForm" method="post">
    <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
    <input type="hidden" id="ubi_jrf" name="jrf" value="" />
	<input type="hidden" name="respondSeq" value="">
	<input type="hidden" name="researchRegistSeq" value="">
	<input type="hidden" name="researchRegistSet" value="">
	<input type="hidden" name="pageType" value="">
</form>

<!-- MAIN CONTENT -->
<div id="content" class="popPage">
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="registerSeq" value="<c:out value='${param.registerSeq }'/>">
          		<input type="hidden" id="researchRegistSeq" name="researchRegistSeq" value="">
          		<input type="hidden" id="researchRegistSet" name="researchRegistSet" value="">
          		<input type="hidden" id="sGubun" name="sGubun" value="<c:out value='${param.sGubun }'/>">
          		<input type="hidden" id="respondCheckVal" name="respondCheckVal" value="">
          		<input type="hidden" id="cstiSeq" name="cstiSeq" value="<c:out value='${param.cstiSeq }'/>">
          		<input type="hidden" id="cstiType" name="cstiType" value="">
          		<input type="hidden" id="importSn" name="importSn" value="">
          		<input type="hidden" name="pageType" id="pageType" value="">
          		<input type="hidden" name="researchRegistNewUrl" value="">
          		<input type="hidden" name="registerNo" id="registerNo" value="<c:out value='${param.registerNo }'/>">
				<div class="fL wp100">
					<div>
						<ul class="searchAreaBox">
							<li class="smart-form">
							    <label class="label">센터명</label>
							</li>
							<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
								<li class="w150 mr5">
									<select name="centerCd" class="form-control">
										<option value="">전체</option>
										<c:forEach var="center" items="${centerList }" varStatus="idx">
											<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/> <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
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
							    <label class="label">글 제목</label>
							</li>
							<li class="w200 mr10">
								<input type="text" id="searchKeyword7" name="searchKeyword7" class="form-control" value='<c:out value="${param.searchKeyword7}"/>'>
							</li>
							
							<li class="smart-form ml5">
							    <label class="label">평가지 종류</label>
							</li>
							
							<li class="w300">
								<select class="form-control" name="sGubun1">
									<option value="">전체</option>
									<c:forEach var="list" items="${codeMap.RESEARCHSET }" varStatus="idx">
										<option value="<c:out value='${list.SURVEY_SEQ }'/>" <c:out value='${param.sGubun1 eq list.SURVEY_SEQ ? selected : "" }'/>><c:out value="${list.SURVEY_NM }"/></option>
									</c:forEach>
								</select>
							</li>
							
							<li class="ml10">
		                    	<button class="btn btn-primary searchResetBtn" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
							</li>
						</ul>
					</div>
				</div>
				
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
                 
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<div class="article_medical" id="pList" >
						<table class="table table-bordered tb_type01 listtable">
							<colgroup>
								<col width="30%">
								<col width="30%">
								<col width="20%">
								<col width="10%">
	                            <col width="10%">
							</colgroup>
							<thead>
								<tr>
									<th class="invisible"></th>
									<th>글 제목</th>
									<th>평가지 종류</th>
									<th>평가기간</th>
									<th>등록일</th>
									<th>등록자</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist }">
									<tr><td colspan="5">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist }" varStatus="idx">
									<tr>
										<td class="invisible">
											<input type="checkbox" class="index" value="<c:out value='${list.RESEARCH_REGIST_SEQ }'/>">
											<input type="hidden" name="researchRegistSet" value="<c:out value='${list.RESEARCH_REGIST_SET  }'/>">
										</td>
										<td><c:out value="${list.RESEARCH_REGIST_TITLE }"/></td>
										<td><c:out value="${list.RESEARCH_REGIST_SET_NM}"/></td>
										<td><c:out value="${list.RESEARCH_REGIST_START_YMD}"/> ~ <c:out value="${list.RESEARCH_REGIST_END_YMD}"/></td>
										<td><c:out value="${list.FRST_REGIST_PNTTM}"/></td>
										<td><c:out value="${list.FRST_REGISTER_ID}"/></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
						<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
					</div>
				</article>
				
				<!-- 검색까지 -->
				<article class="col-md-12 col-lg-12">
			       <form name="vForm" id="vForm" method="post">
						<div class="search respondSearch invisible">
							<!-- <input type="hidden" name="respondSeq" value="">
			          		<input type="hidden" name="researchRegistSeq" value="">
							<input type="hidden" name="researchRegistSet" value=""> -->
							<input type="hidden" name="currentPageNo" id="currentPageNo" value='<c:out value="${pagination.currentPageNo}"/>'>
							<input type="hidden" name="<c:out value='${_csrf.parameterName}'/>" value="<c:out value='${_csrf.token}'/>" />
							<input type="hidden" name="procType" value="<c:out value='${common.procType }'/>">
							<input type="hidden" name="respondCheckVal" id="respondCheckVal" value="">
							
							<input type="hidden" name="researchRegistSeq" id="researchRegistSeq" value="<c:out value='${empty param.researchRegistSeq ? paginationInfo.researchRegistSeq : param.researchRegistSeq}'/>">
			          		<input type="hidden" name="researchRegistSet" id="researchRegistSet" value="<c:out value='${empty param.researchRegistSet ? paginationInfo.researchRegistSet : param.researchRegistSet}'/>">
			          		<input type="hidden" name="researchRegistNewUrl" id="researchRegistNewUrl" value="<c:out value='${param.researchRegistNewUrl}'/>">
			          		<input type="hidden" name="registerSeq" id="registerSeq" value="<c:out value='${param.registerSeq }'/>">
			          		<input type="hidden" name="registerNo" id="registerNo" value="<c:out value='${param.registerNo }'/>">
			          		<input type="hidden" name="respondSeq" id="respondSeq" value="">
			          		<input type="hidden" name="pageType" id="pageType" value="">
			          		<input type="hidden" name="centerCd" value="<c:out value='${paginationInfo.centerCd }'/>" />
			          		<input type="hidden" name="researchRegistGubun" value="4">
							
							<div class="fL wp80">
								<ul class="searchAreaBox">
			                        <li class="smart-form ml5">
									    <label class="label">이름</label>
									</li>
									<li class="w150">
										<input type="text" id="searchKeyword3" name="searchKeyword3" class="form-control" value='<c:out value="${param.searchKeyword3}"/>'>
									</li>
									
			                        <li class="smart-form ml5">
									    <label class="label">연락처</label>
									</li>
									
									<li class="w150">
										<input type="text" id="searchKeyword4" name="searchKeyword4" class="form-control" value='<c:out value="${param.searchKeyword4}"/>'>
									</li>
									
									<li class="ml10">
										<button class="btn btn-primary searchResetBtn respondSearchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
									</li>
								</ul>
							</div>
							<div class="fR wp15">
								<ul class="searchAreaBox fR">
									<li><button class="btn btn-primary ml2" type="button" id="selectBtn"><i class="fa fa-edit" title=" 선택"></i> 선택</button></li>
								</ul>
							</div>
						</div>
						
					</form>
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
