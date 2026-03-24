<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var excelPg = 0;
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/cmm/sys/codingbook/risk2CodingbookList.do",
	}
	
	$.dataDetail = function(index){
		return false;
	}

	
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
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		
		$(".excelDown").on("click", function(e){
			excelPg = 1;
			with(document.sForm){
				currentPageNo.value = "<c:out value='${paginationInfo.currentPageNo}'/>";
				logSeq.value = $(this).closest("tr").find(".index").val();
				target = "";
				action = '/ncts/cmm/sys/codingbook/codingbookExcelDownload.do';
				submit();
				
				$.setCookie("fileDownloadToken","false");
                $.loadingBarStart(e);
                $.checkDownloadCheck();
			}
		});
		
		$("body").on("keydown", function(e){
	        $.loadingBarKeyDown(e, excelPg);
        })
	}
	
	$.initView();
})
</script>

<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />


<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />

	
	<section id="widget-grid" class="">
		
		<div class="search">
	        <form name="sForm" id="sForm" method="post">
	        	<input type="hidden" name="logSeq">
		        <div class="fL wp74">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">연도</label>
						</li>
						<li class="w150 mr5">
							<select id="searchCondition1" name="searchCondition1" class="form-control">
								<option value="" >선택</option>
								<c:forEach var="year" items="${cal.year }">
									<option value="<c:out value='${year }'/>" <c:out value="${param.searchCondition1 eq year?'selected=selected':'' }"/> ><c:out value="${year }"/></option>
								</c:forEach>
							</select> <i></i>
						</li>
						<li class="smart-form">
						    <label class="label">월</label>
						</li>
						<li class="w150 mr5">
							<select id="searchCondition2" name="searchCondition2" class="form-control">
								<option value="">선택</option>
								<c:forEach var="month" items="${cal.month }">
									<option value="<c:out value='${month }'/>" <c:out value="${param.searchCondition2 eq month?'selected=selected':'' }"/> ><c:out value="${month }"/>월</option>
								</c:forEach>
							</select> <i></i>
						</li>
						<li class="ml10 ml5">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>				
					</ul>
				</div>
	        
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			</form>
		</div>	
		
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="25%">
							<col width="25%">
							<col width="25%">
							<col width="25%">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th>데이터 날짜</th>
								<th>배치시작시간</th>
								<th>배치종료시간</th>
								<th>엑셀다운로드</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr ><td colspan="10">데이터가 없습니다. 검색 버튼을 클릭 하시기 바랍니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="idx">
								<tr>
									<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${list.LOG_SEQ }'/>"></td>
									<td><c:out value="${list.LOG_DATE_YM_FORMAT }"/></td>
									<td><c:out value="${list.BATCH_START_TIME }"/></td>
									<td><c:out value="${list.BATCH_END_TIME }"/></td>
									<td><button class="btn btn-default ml2 excelDown" type="button" ><i class="fa fa-print" title="엑셀다운로드"></i> 엑셀다운로드</button></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
			</div>
			
		</div>
	</section>
	

</div>
