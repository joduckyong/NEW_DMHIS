<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var excelPg = 0;
	var baseInfo = {
			nowDate : new Date(),
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			pop01: "/ncts/distrauma/dist/common/distListPopup02.do",
			excel : "/ncts/distrauma/stat/std/stStdDistrauma07Download.do"
	}
	
	var dateInfo = {
			nowYear : baseInfo.nowDate.getFullYear(),
			nowMonth : date2Digit(baseInfo.nowDate.getMonth()),
			nowDe : date2Digit(baseInfo.nowDate.getDate()),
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
		$("#searchKeyword1").val(obj.distNm);
	}
	
	
	
	$.vaildationCheck = function(){
		if(!$('#sGubun2').val()) {
			alert('재난구분을 선택해 주세요.');
			return false;
		}
		if(!$('#sGubun3').val()) {
			alert('통계구분을 선택해 주세요.');
			return false;
		}
		if(!$('#sGubun').val()) {
			alert('시점구분을 선택해 주세요.');
			return false;
		}		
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
		$.loadingBarStart();
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
            target='';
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
	
	$.fn.onlyNumber = function(max){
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
	
	$.initView = function(){ 
		$.onClickTableTr();
		$("#sGubun2").change(function(){
        	if($(this).val()== '01'){
        		$(".distSearch1").css("display","none");
        		$("#searchKeyword1").val("");
        		$("#searchCondition1").val("");
        	}else if($(this).val()== '02'){
        		$(".distSearch1").css("display","block");
        	}
        });
		
		if($("#sGubun2").val()== '01'){
    		$(".distSearch1").css("display","none");
    		$("#searchKeyword1").val("");
    		$("#searchCondition1").val("");
    	}else if($("#sGubun2").val()== '02'){
    		$(".distSearch1").css("display","block");
    	}
		var today = getToday();
		if("${param.sDate02 }" == ""){
			$("input[name=sDate02]").val(today);
		}
		$(".onlyNum").onlyNumber(2);
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#distSearchBtn").distSearchBtnOnClickEvt();	
		$(".excelDown").on("click", function(){
			if(!$('#sGubun2').val()) {
				alert('재난구분을 선택해 주세요.');
				return false;
			}
			if(!$('#sGubun3').val()) {
				alert('통계구분을 선택해 주세요.');
				return false;
			}
			if(!$('#sGubun').val()) {
				alert('시점구분을 선택해 주세요.');
				return false;
			}			
			if($("input[name=sDate01]").val() == ""){
				alert("검색 시작일자를 선택해 주세요.")
				return false;
			}
			$("[name='excelFileNm']").val($("#searchKeyword1").val()+"_재난프로그램_실적통계_"+$.toDay());
			$("[name='excelPageNm']").val("distraumaStat07");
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

<!-- MAIN CONTENT -->
<div id="content">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/menuTitle.jsp" flush="false" />
	
	<!-- widget grid start -->
	<section id="widget-grid" class="">
		<!-- Search 영역 시작 -->
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="distType" value="B">
				<input type="hidden" name="excelFileNm">
				<input type="hidden" name="excelPageNm">
				<input type="hidden" name="registerSeq">
				<input type="hidden" name="distSeq" id="distSeq" value="<c:out value='${param.searchCondition1}'/>">

				<div class="fL wp90">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">센터명</label>
						</li>
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="w150 mr5">
								<select name="centerCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="center" items="${centerList }" varStatus="idx">
										<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.GROUP_ID }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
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
						<li class="ml5 smart-form">
						    <label class="label">재난구분</label>
						</li>
						<li class="w100">
							<select id="sGubun2" name="sGubun2" class="form-control">
								<option value="">선택</option>
								<option value="01" <c:out value="${param.sGubun2 eq '01' ?'selected=selected':'' }"/>>전체재난</option>
								<option value="02" <c:out value="${param.sGubun2 eq '02' ?'selected=selected':'' }"/>>재난선택</option>
							</select> <i></i>
						</li>
						<div class="distSearch1" style="display:none;">
							<li class="w150">
								<input type="text" id="searchKeyword1" name="searchKeyword1" value="<c:out value='${param.searchKeyword1}'/>" readonly class="form-control">
								<input type="hidden" id="searchCondition1" name="searchCondition1" value="<c:out value='${param.searchCondition1}'/>" class="form-control">
							</li>
							<li class="ml-1">
								<button class="btn btn-default" type="button" id="distSearchBtn">
							        <i class="fa fa-search" title="조회"></i>
							    </button>
							</li>
						</div>
						<li class="ml5 smart-form">
						    <label class="label">통계구분</label>
						</li>
						<li class="w100">
							<select id="sGubun3" name="sGubun3" class="form-control">
								<option value="">선택</option>
								<option value="01" <c:out value="${param.sGubun3 eq '01' ?'selected=selected':'' }"/>>전체</option>
								<option value="02" <c:out value="${param.sGubun3 eq '02' ?'selected=selected':'' }"/>>실적통계</option>
								<option value="03" <c:out value="${param.sGubun3 eq '03' ?'selected=selected':'' }"/>>수기통계</option>
							</select> <i></i>
						</li>
						<li class="ml5 smart-form">
						    <label class="label">구분</label>
						</li>
						<li class="w130">
							<select id="sGubun" name="sGubun" class="form-control">
								<option value="">선택</option>
								<option value="01" <c:out value="${param.sGubun eq '01' ?'selected=selected':'' }"/>>행위시간 기준</option>
								<option value="02" <c:out value="${param.sGubun eq '02' ?'selected=selected':'' }"/>>최초저장 기준</option>
							</select> <i></i>
						</li>
						<div class="selectDate">
	                        <li class="smart-form ml5">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate01" value="<c:out value='${param.sDate01 }'/>"/>
	                            </label>
	                        </li>
	                        <li class="ml5 mr5 mt7">
	                            <label class="label">~</label>
	                        </li>
	                        <li class="smart-form">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate02" value="<c:out value='${param.sDate02 }'/>"/>
	                            </label>
	                        </li>
                        </div>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i>검색</button>
						</li>
					</ul>
				</div>
				<div class="fR wp10">
					<ul class="searchAreaBox fR">
						<li><button class="btn btn-default ml2 excelDown" type="button" ><i class="fa fa-print" title="엑셀다운로드"></i> 엑셀다운로드</button></li>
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
				<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="7.69%">
							<col width="7.69%">
                            <col width="7.69%">
                            <col width="7.69%">
							<col width="7.69%">
                            <col width="7.69%">
                            <col width="7.69%">
							<col width="7.69%">
                            <col width="7.69%">
                            <col width="7.69%">
							<col width="7.69%">
                            <col width="7.69%">
                            <col width="7.69%">
						</colgroup>
						<thead>
							<tr>
								<th rowspan="3">구분</th>
								<th colspan="2">프로그램 운영 현황</th>
								<th colspan="8">프로그램 실적 (건 또는 명)</th>
								<th colspan="2">프로그램 진행 현황</th>
							</tr>
							<tr>
								<th>등록인원</th>
								<th>등록프로그램</th>
								<th>마음</th>
								<th>마음플러스</th>
								<th>허그</th>
								<th>찾아가는<br>심리상담</th>
								<th>트라우마<br>프로그램</th>
								<th>모니터링</th>
								<th>의료기기</th>
								<th>심리평가</th>
								<th>진행여부별</th>
								<th>상담투입인력</th>
							</tr>
							<tr>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
								<th>계</th>
							</tr>
						</thead>
						<tbody>
						<c:if test="${empty stat01}">
								<tr>
									<td colspan="40">데이터가 없습니다.</td>
								</tr>
						</c:if>
							<c:forEach var="list" items="${stat01}" varStatus="idx">
								<tr class="dbEvt">
									<td><c:out value="${list.TEXT }"/></td>
									<td><c:out value="${list.TOTAL_REGISTER_CNT}"/></td>
									<td><c:out value="${list.TOTAL_PROGRM_TYPE}"/></td>
									<td><c:out value="${list.PROGRM_SE}"/></td>
									<td><c:out value="${list.PROGRM_SE3}"/></td>
									<td><c:out value="${list.PROGRM_SE7}"/></td>
									<td><c:out value="${list.PROGRM_SE10}"/></td>
									<td><c:out value="${list.PROGRM_SE13}"/></td>
									<td><c:out value="${list.MNTRNG_TYPE0}"/></td>
									<td><c:out value="${list.TOTAL_MEDICAL_EQUIPMENT}"/></td>
									<td><c:out value="${list.TOTAL_RESULT_CNT}"/></td>
									<td><c:out value="${list.TOTAL_CLOSING_TYPE}"/></td>
									<td><c:out value="${list.TOTAL_EMC_JOB}"/></td>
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
