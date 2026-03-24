<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/research/researchRespondResultPopup.do",
			pUrl : "/ncts/research/researchRespondEvalProc.do",
	}
	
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
	
	$.evalTabOnSettings = function(){
		var $tabUl = $(".nav-tabs");
		var $tab = $(".evalTab");
		var evalNm = $tab.data("evalNm");
		var eval = $(".nav").find("a.evalTab[data-eval-nm="+evalNm+"]");
		
		$("#evalGubun").val($tab.data("evalNm"));
		
		$(".mainArticle").first().load(eval.data("url"), $("#sForm").serialize());
		eval.closest("li").addClass("active");
	}
	

	$.fn.evalTabOnClickEvt = function(){
		$(this).on("click", function(){
			var _this = $(this);
			var $this = $(this);
			var pageType = $("#pageType").val();
			var btnText = "";
			
			if(!$(this).hasClass("downli")) {
				if(_this.hasClass("nextBtn")) $this = $(".active").next().find('a');
				$("#evalGubun").val($this.data("evalNm"));
				
	/* 			if(pageType == "risk2" || pageType == "recvry2") {
					if(confirm("저장하시겠습니까?")) {
						document.iForm.researchRegistSeq.value = $("#researchRegistSeq").val();
						document.iForm.researchRegistSet.value = $("#researchRegistSet").val();
						document.iForm.respondSeq.value = $("#respondSeq").val();
						document.iForm.evalGubun.value = $("#evalGubun").val();
						document.iForm.procType.value = baseInfo.updateKey;
						document.iForm.pageType.value = $("#pageType").val();
						
						$.ajax({
							type: 'POST',
							data: $("#iForm").serialize(),
							url: baseInfo.pUrl,
							dataType: "json",
							success: function(result) {
								if(result.success == "success") {
									alert(result.msg);
								} else {
									alert(result.msg);
								}
							}
					    });
					}
					else alert("현재 내용은 수정되지 않습니다.");
				} */ 
				
				if($(".active a").data("evalNm") == $(".nav-tabs li a").last().data("evalNm") && _this.hasClass("nextBtn")) self.close();
				
				$(".mainArticle").first().load($this.data("url"), $("#sForm").serialize());
				$this.closest("ul").find("li").removeClass("active");
				$this.closest("li").addClass("active");
			}
		})
	}
	
	$.fn.pdfSendBtnOnClickEvt = function(e){
    	$(this).on("click", function(){
    		/* excelPg = 1;
    		$.setCookie("fileDownloadToken","false");
            $.loadingBarStart(e);
            $.checkDownloadCheck(); */
    		var $this = $(this);
    		
    		document.ubiForm.jrf.value = "evalReport_"+ $("#pageType").val() + ".jrf";
    		document.ubiForm.researchRegistSeq.value = $("#researchRegistSeq").val(); 
    		document.ubiForm.researchRegistSet.value = $("#researchRegistSet").val(); 
    		document.ubiForm.respondSeq.value = $("#respondSeq").val(); 
    		document.ubiForm.pageType.value = $("#pageType").val(); 
    		document.ubiForm.cstiSeq.value = $("#cstiSeq").val(); 
    		document.ubiForm.importSn.value = $("#importSn").val(); 
    		document.ubiForm.progrmSeq.value = $("#progrmSeq").val(); 
    		document.ubiForm.progrmGubun.value = $("#progrmGubun").val(); 
    		document.ubiForm.centerCd.value = $("#centerCd").val(); 
    		
    		popUbiReport();
		})    		
    } 		
	
	$.initView = function(){
		$.onClickTableTr();
		$.evalTabOnSettings();
		$(".evalTab, .nextBtn").evalTabOnClickEvt();
		$(".pdfSendBtn").pdfSendBtnOnClickEvt();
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
	<input type="hidden" name="cstiSeq" value="">
	<input type="hidden" name="importSn" value="">
	<input type="hidden" name="progrmSeq" value="">
	<input type="hidden" name="progrmGubun" value="">
	<input type="hidden" name="centerCd" value="">
</form>

<!-- MAIN CONTENT -->
<div id="content" class="popPage">
	<!-- widget grid start -->
	<section id="widget-grid" class="">
	
		<!-- Search 영역 시작 -->
	    <div class="search" style="display:none;">
			<form name="sForm" id="sForm" method="post">
	        	<input type="hidden" name="respondSeq" id="respondSeq" value="<c:out value='${!empty result.RESPOND_SEQ ? result.RESPOND_SEQ : param.respondSeq}'/>">
	        	<input type="hidden" name="researchRegistSeq" id="researchRegistSeq" value="<c:out value='${!empty result.RESEARCH_REGIST_SEQ ? result.RESEARCH_REGIST_SEQ : param.researchRegistSeq}'/>">
	        	<input type="hidden" name="researchRegistSet" id="researchRegistSet" value="<c:out value='${!empty result.RESEARCH_REGIST_SET ? result.RESEARCH_REGIST_SET : param.researchRegistSet}'/>">
	        	<input type="hidden" name="evalGubun" id="evalGubun" value="<c:out value='${param.evalGubun }'/>">
	        	<input type="hidden" name="pageType" id="pageType" value="<c:out value='${param.pageType }'/>">
		        <input type="hidden" name="cstiSeq" id="cstiSeq" value="<c:out value='${param.cstiSeq }'/>">
		        <input type="hidden" name="importSn" id="importSn" value="<c:out value='${param.importSn }'/>">
		        <input type="hidden" name="registerSeq" id="registerSeq" value="<c:out value='${param.registerSeq }'/>">
		        <input type="hidden" name="progrmSeq" id="progrmSeq" value="<c:out value='${param.progrmSeq }'/>">
		        <input type="hidden" name="progrmGubun" id="progrmGubun" value="<c:out value='${param.progrmGubun }'/>">
		        <input type="hidden" name="centerCd" id="centerCd" value="<c:out value='${param.centerCd }'/>">
	            
	            <jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
	        </form>
	    </div>
	    <!-- Search 영역 끝 -->
	    <div class="tab-content">
	        <div class="jarviswidget-sortable">
	            <ul class="nav nav-tabs" id="evalTab" style="display: inline;">
					
					<c:choose>
						<c:when test="${param.researchRegistSet eq '14' || param.researchRegistSet eq '15' }">
							<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchCries.do" data-eval-cd="0" data-eval-nm="CRIES">CRIES</a></li>
							<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchCesDc.do" data-eval-cd="0" data-eval-nm="CES-DC">CES-DC</a></li>
							<li class="fRight downli"><button class="btn btn-primary pdfSendBtn" type="button">PDF다운</button></li>
						</c:when>
						<c:otherwise>
							<c:if test="${param.researchRegistSet eq '12'}">
								<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchStress.do" data-eval-nm="STRESS">STRESS</a></li>
							</c:if>
							
							<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchPcPtsd.do" data-eval-nm="PC-PTSD">PC-PTSD</a></li>
							<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchPhq9.do" data-eval-nm="PHQ-9">PHQ-9</a></li>
							<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchGad7.do" data-eval-nm="GAD-7">GAD-7</a></li>
							<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchPhq15.do" data-eval-nm="PHQ-15">PHQ-15</a></li>
							
							<c:if test="${param.researchRegistSet ne '16' && param.researchRegistSet ne '17' && param.researchRegistSet ne '19' && param.researchRegistSet ne '22' && param.researchRegistSet ne '23' && param.researchRegistSet ne '24' && param.researchRegistSet ne '25' && param.researchRegistSet ne '26' && param.researchRegistSet ne '27' && param.researchRegistSet ne '28' && param.researchRegistSet ne '38'}">
								<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchP4.do" data-eval-nm="P4">P4</a></li>
							</c:if>
							<c:if test="${param.researchRegistSet eq '3' || param.researchRegistSet eq '10' || param.researchRegistSet eq '11' || param.researchRegistSet eq '16' || param.researchRegistSet eq '17' || param.researchRegistSet eq '19' || param.researchRegistSet eq '22' || param.researchRegistSet eq '23' || param.researchRegistSet eq '24' || param.researchRegistSet eq '25' || param.researchRegistSet eq '26' || param.researchRegistSet eq '27' || param.researchRegistSet eq '28' || param.researchRegistSet eq '38'}">
								<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchMbiGs.do" data-eval-nm="MBI-GS">MBI-GS</a></li>
							</c:if>
							<c:if test="${param.researchRegistSet eq '16' || param.researchRegistSet eq '17' || param.researchRegistSet eq '19' || param.researchRegistSet eq '22' || param.researchRegistSet eq '23' || param.researchRegistSet eq '24' || param.researchRegistSet eq '25' || param.researchRegistSet eq '26' || param.researchRegistSet eq '27' || param.researchRegistSet eq '28'}">
								<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchSrahp.do" data-eval-nm="SRAHP">SRAHP</a></li>
								<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchKMaia.do" data-eval-nm="K-MAIA">K-MAIA</a></li>
							</c:if>
							
							<li><a href="javascript:void(0);" class="evalTab" data-url="/ncts/research/researchEvalResult.do" data-eval-cd="0" data-eval-nm="EVAL_RESULT">종합 보고서</a></li>
							<li class="fRight downli"><button class="btn btn-primary pdfSendBtn" type="button">PDF다운</button></li>
						</c:otherwise>
					</c:choose>
	            </ul>
	        </div>
	    </div>
	    
		<div class="content" style="border-top:1.5px solid #243655;">
	    	<!-- row 메뉴조회 시작 -->
	        <div class="row">
	            <article class="col-md-12 col-lg-12 mt10 mainArticle">
	            </article>
	            <article class="col-md-12 col-lg-12 mt10 nextArticle">
	            	<div class="fR">
	                	<button class="btn btn-primary ml2 saveBtn mr10 mb10 nextBtn" type="button"><i class="fa fa-edit"></i> <span>다음</span></button>
	                </div>
	            </article>
			</div>
			<!-- row 메뉴조회 끝 -->
	    </div>
	</section>
	<!-- widget grid end -->
</div>
<!-- END MAIN CONTENT -->
