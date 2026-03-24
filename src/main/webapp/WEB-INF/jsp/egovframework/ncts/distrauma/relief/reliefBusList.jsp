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
			lUrl : "/ncts/distrauma/relief/reliefBusList.do",
			fUrl : "/ncts/distrauma/relief/reliefBusForm.do",
			dUrl : "/ncts/distrauma/relief/deleteReliefBus.do",
			pop01: "/ncts/distrauma/dist/common/distListPopup01.do",
			excel : "/ncts/distrauma/relief/reliefBusExcelDownload.do" 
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
                    document.sForm.reliefSeq.value = $("input.index:checked").val();
                } 
            }else{
                document.sForm.reliefSeq.value = "";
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
    
    $.vaildationCheck = function(){
		if($("input[name=sDate01]").val() == ""){
			alert("검색 시작일자를 선택해 주세요.")
			return false;
		}
		if($("input[name=sDate02]").val() == ""){
			alert("검색 종료일자를 선택해 주세요.")
			return false;
		}
		
		return true;
	}
	
    
    $.searchAction = function(){
    	if(!$.vaildationCheck()){
			return false;
		}
    	
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            searchGubun.value = 'Y';
            action = baseInfo.lUrl;
            target = '';
            submit();
        }
	}
    
    function getToday(){
	    var date = new Date();
	    var year = date.getFullYear();
	    var month = ("0" + (1 + date.getMonth())).slice(-2);
	    var day = ("0" + date.getDate()).slice(-2);

	    return year + month + day;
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
		$("#searchKeyword1").val(obj.distNm);
	}

    $.getMinorClassCodeList = function(obj){
		$.ajax({
			type			: "POST",
			url				: "/ncts/distrauma/relief/reliefSelMinorClassCode.do",
			data			: {
								majorClassCd : $(obj).find("option:selected").val(),
								"<c:out value='${_csrf.parameterName}'/>" : "<c:out value='${_csrf.token}'/>"
			},
			dataType		: 'json',
			success			: function(data) {
				var $combo = $("#searchCondition2");
				$combo.empty();
				$combo.append('<option value="">선택</option>');
				 
				$.each(data, function(i, v){
					var $option = $("<option></option>");
					$option.val(v.CODE);
					$option.text(v.CODE_NM);
					 
					$combo.append($option);
					
				})
			}
		});	
	}
    
	$.initView = function(){
		$.onClickTableTr();
		var today = getToday();
		if($("input[name=sDate02]").val() == ""){
			$("input[name=sDate02]").val(today);
		}
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#saveBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.insertKey);
		$("#updBtn").procBtnOnClickEvt(baseInfo.fUrl, baseInfo.updateKey);
		$("#delBtn").procBtnOnClickEvt(baseInfo.dUrl, baseInfo.deleteKey);
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		
		$(".excelDown").on("click", function(){
			var sDate01 = $("[name='sDate01']").val();
			var sDate02 = $("[name='sDate02']").val();
			
			if(sDate01 == "" || sDate02 == ""){
				alert("기간을 선택해주세요.");
				return false;
			}
			
			$("[name='excelFileNm']").val("마음안심버스 리스트_"+$.toDay());
			$("[name='excelPageNm']").val("reliefBusList");
			with(document.sForm){
				target = "";
				action = baseInfo.excel;
				submit();
			}
		});
		
		$(document).on("change", "#searchCondition1", function(){
			var code = $(this).val();
			$.getMinorClassCodeList($(this));
			
			if(code == '01'){
				$("#searchKeyword1, #distSearchBtn").removeAttr("disabled");
			}else{
				$("#searchKeyword1").val("");
				$("#searchKeyword1, #distSearchBtn").attr("disabled", true);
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
          		<input type="hidden" id="reliefSeq" name="reliefSeq" value="<c:out value='${param.reliefSeq}'/>">
				<input type="hidden" id="excelFileNm" name="excelFileNm">
				<input type="hidden" id="excelPageNm" name="excelPageNm">
				<input type="hidden" id="searchGubun" name="searchGubun">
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
						    <label class="label">대분류</label>   
						</li>
						<li class="w130">
							<select id="searchCondition1" name="searchCondition1" class="form-control">
								<option value="">선택</option>
								<c:forEach var="list" items="${codeMap.NCTS133 }" varStatus="idx">
									<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq param.searchCondition1 ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
								</c:forEach>
							</select>
						</li>
						<li class="smart-form ml5">
						    <label class="label">재난명</label>
						</li>
						<li class="w150">
							<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>" class="form-control" <c:out value="${'01' eq param.searchCondition1 ? '' : 'disabled'}"/>>
						</li>
						<li class="ml-1">
							<button class="btn btn-default" type="button" id="distSearchBtn" <c:out value="${'01' eq param.searchCondition1 ? '' : 'disabled'}"/>>
						        <i class="fa fa-search" title="조회"></i>
						    </button>
						</li>
						<li class="smart-form ml5">
						    <label class="label">소분류</label>   
						</li>
						<li class="w130">
							<select id="searchCondition2" name="searchCondition2" class="form-control">
								<option value="">전체</option>
								<c:forEach var="list" items="${codeMap.NCTS134 }" varStatus="idx">
									<option value="<c:out value='${list.CODE}'/>" <c:out value="${list.CODE eq param.searchCondition2 ? 'selected=selected' : ''}"/>><c:out value="${list.CODE_NM }"/></option>
								</c:forEach>
							</select>
						</li>
						<li class="smart-form ml5">
						    <label class="label">기간 선택</label>
						</li>
                        <li class="smart-form ml5">
                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
                                <input type="text" class="date inputcal"name="sDate01" value="<c:out value='${paginationInfo.sDate01 }'/>"/>
                            </label>
                        </li>
                        <li class="ml5 mr5 mt7">
                            <label class="label">~</label>
                        </li>
                        <li class="smart-form">
                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
                                <input type="text" class="date inputcal"name="sDate02" value="<c:out value='${paginationInfo.sDate02 }'/>"/>
                            </label>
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
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="3%">
							<col width="5%">
							<col width="5%">
							<col width="5%">
							<col width="5%">
							<col width="5%">
							<col width="5%">
							<col width="5%">
							<col width="5%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="3%">
							<col width="5%">
							<col width="5%">
							<col width="5%">
						</colgroup>
						<thead>
							<tr>
								<th class="invisible"></th>
								<th rowspan="2">번호</th>
								<th rowspan="2">센터명</th>
								<th rowspan="2">대분류</th>
								<th rowspan="2">재난명</th>
								<th rowspan="2">소분류</th>
								<th rowspan="2">운행지역</th>
								<th rowspan="2">지원요청기관</th>
								<th rowspan="2">일시</th>
								<th rowspan="2">장소</th>
								<th rowspan="2">총계</th>
								<th colspan="2">서비스인원</th>
								<th colspan="3">서비스내용</th>
								<th colspan="3">정보제공</th>
								<th colspan="5">투입인력수</th>
								<th rowspan="2">투입인력명단</th>
								<th rowspan="2">비고</th>
								<th rowspan="2">작성자</th>
							</tr>
							<tr>
								<th>실인원</th>
								<th>연인원 소계<br>(A= B+C+D)</th>
								<th>상담<br>(B)</th>
								<th>스트레스측정<br>(C)</th>
								<th>기타<br>(D)</th>
								<th>소계<br>(a=b+c)</th>
								<th>인쇄물<br>(b)</th>
								<th>홍보물품<br>(c)</th>
								<th>소계</th>
								<th>의사</th>
								<th>정신건강전문요원</th>
								<th>운전원</th>
								<th>그외</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty rslist }">
								<tr><td colspan="26">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${rslist }" varStatus="status">
								<tr>
									<td class="invisible">
										<input type="checkbox" class="index" value="<c:out value='${list.RELIEF_SEQ }'/>">
									</td>
									<td><c:out value="${paginationInfo.totalRecordCount - ((paginationInfo.currentPageNo-1) * paginationInfo.recordCountPerPage+ status.index)}"/></td>
									<td><c:out value="${list.CENTER_NM }"/></td>
									<td><c:out value="${list.MAJOR_CLASS_NM }"/></td>
									<td><c:out value="${list.DIST_NM }"/></td>
									<td><c:out value="${list.MINOR_CLASS_NM }"/></td>
									<td><c:out value="${list.SERVICE_PLACE_NM }"/></td>
									<td><c:out value="${list.REQUEST_ORG_NM }"/></td>
									<td><c:out value="${list.START_DE }"/> ~ <c:out value="${list.END_DE }"/></td>
									<td><c:out value="${list.RELIEF_PLACE }"/></td>
									<td><c:out value="${list.TOTAL }"/></td>
									<td><c:out value="${list.REAL_PRTCPNT }"/></td>
									<td><c:out value="${list.SERV_TOTAL_PRTCPNT }"/></td>
									<td><c:out value="${list.SERV_COUN }"/></td>
									<td><c:out value="${list.SERV_STRESS }"/></td>
									<td><c:out value="${list.SERV_ETC }"/></td>
									<td><c:out value="${list.INFO_SUBTOTAL }"/></td>
									<td><c:out value="${list.INFO_PRINT }"/></td>
									<td><c:out value="${list.INFO_PROMOTION }"/></td>
									<td><c:out value="${list.NMPR_TOTAL }"/></td>
									<td><c:out value="${list.NMPR_DOCTOR }"/></td>
									<td><c:out value="${list.NMPR_MENTAL_PRFSNL }"/></td>
									<td><c:out value="${list.NMPR_DRIVER }"/></td>
									<td><c:out value="${list.NMPR_OTHERS }"/></td>
									<td><c:out value="${list.NMPR_LIST_CN }"/></td>
									<td><c:out value="${list.NMPR_COMMENT }"/></td>
									<td><c:out value="${list.LAST_UPDUSR_NM }"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
						<jsp:param value="list"     name="formType"/>
						<jsp:param value="1"     name="buttonYn"/>
					</jsp:include>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
				</article>
			</div>
		<!-- row 메뉴조회 끝 -->
		</div>
	</section>
</div>
<!-- END MAIN CONTENT -->

