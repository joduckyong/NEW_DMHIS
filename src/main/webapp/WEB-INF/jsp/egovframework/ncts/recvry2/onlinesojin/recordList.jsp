<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
	#detailTable img {width:100% !important;}
</style>

<script type="text/javascript">
$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/recvry2/onlinesojin/recordList.do",
			fUrl : "/ncts/recvry2/onlinesojin/recordForm.do",
			dUrl : "/ncts/recvry2/onlinesojin/deleteRecord.do",
			excel : "selectRecvry2OnlineSojinApplcntExcelDownload.do" 
	}
		
	$.dataDetail = function(index){
		if($.isNullStr(index)) return false;	
		document.sForm.recordSeq.value = index; 
		$.ajax({
			type: 'POST',
			url:"/ncts/recvry2/onlinesojin/selectRecvry2OnlineSojinRecordApplcntStat.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				if(data.success == "success"){
					console.log(data)
					var total = (data.rs.ATNDNCCNT1 + data.rs.ATNDNCCNT3) + (data.rs.HRVCNT + data.rs.TDCSCNT + data.rs.TMSCNT) + data.rs.DMHISCNT1;
					data.rs.TOTAL = total;
					$("#detailTable").handlerbarsCompile($("#detail-template"), data.rs);
				}
			}
		})
	}
	
	$.fn.procBtnOnClickEvt = function(url, key){
        var _this = $(this);
        _this.on("click", function(){
        	document.sForm.target = '';
            if(baseInfo.insertKey != key){
                if($("input.index:checked").size() <= 0) {
                    alert("항목을 선택하시기 바랍니다.");
                    return false;
                }else{
                    document.sForm.progrmSeq.value = $("input.index:checked").val();
                } 
            }else{
                document.sForm.progrmSeq.value = "";
            }
            if(baseInfo.deleteKey == key){
                $.delAction(url, key);
            }else{
                $.procAction(url, key);	
            }
        })
    }
    
	$.delAction = function(pUrl, pKey){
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
  
    $.procAction = function(pUrl, pKey){
        with(document.sForm){
            procType.value = pKey;
            action = pUrl;
            submit();
        }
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
    
    $.fn.mailUpdateBtnOnClickEvt = function(){
    	$(this).on("click", function(){
    		$.ajax({
	    		type: 'POST',
    			url : "/ncts/recvry2/onlinesojin/getOnlineSojinMailList.do",
                data: $("#sForm").serialize(),
                dataType: "json",
                success: function(data) {
                	//alert(data.msg);
                    if(data.success == "success"){
                    	alert("완료");
                    }
                }
    		})
    	})
    }
    
	$.initView = function(){
        $.onClickTableTr();
        $(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
        $("#searchBtn").searchBtnOnClickEvt($.searchAction);
        $("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
        $("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
        $("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
        $("#mailUpdateBtn").mailUpdateBtnOnClickEvt();
        
        $(document).on("click",".fileDown", function(){
        	var url = $(this).prev(".fileView").find(".file_wrap");
        	
        	if(url.length == 0) alert("업로드 된 파일이 없습니다.");
        	else {
        		url = url.find("a").prop("href");
        		location.href = url;
        	}
        });
        
        $(".excelDown").on("click", function(){
			$("[name='excelFileNm']").val("온라인 소진 프로그램 신청자 리스트_"+$.toDay());
			$("[name='excelPageNm']").val("recvry2OnlineSojinApplcnt.xlsx");
			with(document.sForm){
				target = "";
				action = baseInfo.excel;
				submit();
			}
		});
        
    }
	
    $.initView();
})
</script>

<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/ribbon.jsp" flush="false" />
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	<!-- widget grid start -->

	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
          		<input type="hidden" id="recordSeq" name="recordSeq" value="<c:out value='${param.progrmSeq}'/>">
				<input type="hidden" id="progrmSeq" name="progrmSeq" value="<c:out value='${param.progrmSeq}'/>">
				<input type="hidden" id="excelFileNm" name="excelFileNm">
				<input type="hidden" id="excelPageNm" name="excelPageNm">
			 	<div class="fL wp75">
					<ul class="searchAreaBox">
					
						<li class="smart-form">
						    <label class="label">센터명</label>
						</li>
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="w150 mr5">
								<select name="centerCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="center" items="${centerList }" varStatus="idx">
										<c:if test="${center.DEPT_CD ne '20000000' and center.DEPT_CD ne '40000000' }">
											<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
										</c:if>
									</c:forEach>
								</select> <i></i>
							</li>
						</sec:authorize>
						<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
							<li class="smart-form mr5">
								<input type="hidden" name="centerCd" value="<sec:authentication property="principal.centerId"/>" >
								<label class="label"><sec:authentication property="principal.centerNm"/></label>
							</li>
						</sec:authorize>
						
                        <li class="smart-form ml5">
						    <label class="label">PG타입</label>
						</li>
						<li class="w150 mr5">
							<select name="searchCondition1" class="form-control">
								<option value="">전체</option>
								<option value="0" <c:out value="${'0' eq param.searchCondition1 ? 'selected=selected':''}"/>>개인</option>
								<option value="1" <c:out value="${'1' eq param.searchCondition1 ? 'selected=selected':''}"/>>단체</option>
							</select> <i></i>
						</li>
						
						<li class="smart-form ml5">
						    <label class="label">PG명</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword2" name="searchKeyword2" value="<c:out value='${param.searchKeyword2}'/>" class="form-control">
						</li>
						
						<li class="smart-form ml5">
						    <label class="label">프로그램 일</label>
						</li>
						<li class="smart-form ml2">
                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
                                <input type="text" class="date inputcal"name="sDate" value="<c:out value='${param.sDate }'/>"/>
                            </label>
                        </li>
						
						<li class="smart-form ml5">
						    <label class="label">작성자</label>
						</li>
                        <li class="ml5 w120">
							<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1 }'/>" class="form-control">
						</li>
						
						<li class="ml10">
							<button class="btn btn-primary searchReset" id="searchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="list"     name="formType"/>
					<jsp:param value="2,3,4"     name="buttonYn"/>
				</jsp:include>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
			</form>
		</div>
		<!-- Search 영역 끝 -->
		<div class="content">
		<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-6">
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="40%">
							<col width="30%">
							<col width="15%">
							<col width="15%">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th>PG명</th>
								<th>장소</th>
								<th>시작일</th>
								<th>작성자</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr><td colspan="4">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="idx">
								<tr>
									<td class="invisible">
										<input type="checkbox" class="index" value="<c:out value='${list.RECORD_SEQ }'/>">
									</td>
									<td><c:out value="${list.PROGRM_NM }"/></td>
									<td><c:out value="${list.RECORD_PLACE }"/></td>
									<td><c:out value="${list.RECORD_START_DE }"/></td>
									<td><c:out value="${list.REAL_FRST_USER_NM }"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
				
				<article class="col-md-12 col-lg-6">
					<table class="table table-bordered tb_type03">
						<colgroup>
							<col width="10%">
							<col width="*">
							<col width="10%">
							<col width="*">
							<col width="10%">
							<col width="*">
						</colgroup>
						<tbody id="detailTable">
							<tr><td colspan="6" class="textAlignCenter">항목을 선택해주세요.</td></tr>
						</tbody>
					</table>
					
					<table class="table table-bordered table-hover tb_type01">
						<colgroup>
							<col width="10%">
							<col width="10%">
							<col width="15%">
							<col width="15%">
							<col width="15%">
							<col width="15%">
							<col width="10%">
							<col width="10%">
						</colgroup>
						<tbody id="applcntTable">							
							
						</tbody>
					</table>
				</article>				
			</div>
		<!-- row 메뉴조회 끝 -->
		</div>
	</section>
</div>
<!-- END MAIN CONTENT -->

<script id="detail-template" type="text/x-handlebars-template">

<tr>
	<th scope="row" colspan="6">인원별 참석 횟수</th>
</tr>
<tr>
	<th scope="row">참석</th>
	<td>{{ATNDNCCNT1}}</td>
	<th scope="row">불참</th>
	<td>{{ATNDNCCNT2}}</td>
	<th scope="row">중도이석</th>
	<td>{{ATNDNCCNT3}}</td>
</tr>
<tr>
	<th scope="row" colspan="6">의료기기</th>
</tr>
<tr>
	<th scope="row">HRV</th>
	<td>{{HRVCNT}}</td>
	<th scope="row">tDCS</th>
	<td>{{TDCSCNT}}</td>
	<th scope="row">TMS</th>
	<td>{{TMSCNT}}</td>
</tr>
<tr>
	<th scope="row" colspan="6">마음건강 검사</th>
</tr>
<tr>
	<th scope="row">참석</th>
	<td>{{DMHISCNT1}}</td>
	<th scope="row">불참</th>
	<td colspan="3">{{DMHISCNT2}}</td>
</tr>
<tr>
	<th scope="row">전체실적</th>
	<td colspan="5">{{TOTAL}}</td>
</tr>

</script>
