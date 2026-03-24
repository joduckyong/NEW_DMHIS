<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var excelPg = 0;
	var baseInfo = {
			nowDate : new Date(),
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			pop01: "/ncts/distrauma/dist/common/distListPopup02.do",
			excel : "/ncts/distrauma/stat/std/stStdDistrauma03Download.do"
	}
	
	var dateInfo = {
			nowYear : baseInfo.nowDate.getFullYear(),
			nowMonth : date2Digit(baseInfo.nowDate.getMonth()),
			nowDe : date2Digit(baseInfo.nowDate.getDate()),
	}
	
	$.dataDetail = function(index, obj){
		if($.isNullStr(index)) return false;
		document.sForm.cstiSeq.value = index;
		var $selector = $(".tr_clr_2").find(".index");
		var obj = $.hiddenObj($selector);
		$("#registerSeq").val(obj.registerSeq);
		$("#distType").val(obj.distType);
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
		if($("#searchKeyword1").val() == ""){
			alert("재난명을 검색해주세요.")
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
		var today = getToday();
		if("${param.sDate02 }" == ""){
			$("input[name=sDate02]").val(today);
		}
		$(".onlyNum").onlyNumber(2);
		$(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$("#distSearchBtn").distSearchBtnOnClickEvt();	
		$(".excelDown").on("click", function(){
			$("[name='excelFileNm']").val($("#searchKeyword1").val()+"_표준_특수_개입가구 구성원_"+$.toDay());
			$("[name='excelPageNm']").val("distraumaStat03");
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
				<input type="hidden" name="sGubun1" id="sGubun1">
				<!-- 추가 -->
				<input type="hidden" name="distGubun" id="distGubun" value="STANDARD">				
				<div class="fL wp90">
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
						<li class="ml5 smart-form">
						    <label class="label">구분</label>
						</li>
						<div class="selectDate">
	                        <li class="smart-form ml5">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate01" value="<c:out value='${param.sDate01 }'/>"/>
	                            </label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" name="sHour01" value="<c:out value='${param.sHour01 }'/>" class="onlyNum hh" maxlength="2"/>
	                            </label>
							</li>
							<li class="ml5 mt7">
	                            <label>:</label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" name="sMin01" value="<c:out value='${param.sMin01 }'/>" class="onlyNum mm" maxlength="2"/>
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
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" name="sHour02" value="<c:out value='${param.sHour02 }'/>" class="onlyNum hh" maxlength="2"/>
	                            </label>
							</li>
							<li class="ml5 mt7">
	                            <label>:</label>
	                        </li>
	                        <li class="smart-form ml5">
							    <label class="input w50">
	                                <input type="text" name="sMin02" value="<c:out value='${param.sMin02 }'/>" class="onlyNum mm" maxlength="2"/>
	                            </label>
							</li>
                        </div>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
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
							<col width="7.14%">
                            <col width="7.14%">
							<col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
							<col width="7.14%">
							<col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
						</colgroup>
						<thead>
							<tr>
								<th>구분</th>
								<th>지역</th>
								<th>실가구</th>
								<th>실인원</th>
								<th>배우자</th>
								<th>부모</th>
								<th>자녀</th>
								<th>형제/자매</th>
								<th>(외)조부모</th>
								<th>친·인척</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty stat01}">
								<tr>
									<td colspan="14">데이터가 없습니다.</td>
								</tr>
							</c:if>
							<c:forEach var="list" items="${stat01 }" varStatus="idx">
								<tr class="dbEvt">
									<td><c:out value="${list.TEXT }"/></td>
									<td><c:out value="${list.AREA }"/></td>
									<td><c:out value="${list.REL_FAMILY_CNT }"/></td>
									<td><c:out value="${list.REL_REGISTER_CNT }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_01 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_02 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_03 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_04 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_05 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_06 }"/></td>
								</tr>
								</c:forEach>
						</tbody>
					</table>
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="7.14%">
                            <col width="7.14%">
							<col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
							<col width="7.14%">
							<col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
						</colgroup>
						<thead>
							<tr>
								<th>구분</th>
								<th>지역</th>
								<th>실가구</th>
								<th>실인원</th>
								<th>배우자</th>
								<th>부모</th>
								<th>자녀</th>
								<th>형제/자매</th>
								<th>(외)조부모</th>
								<th>친·인척</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty stat02}">
								<tr>
									<td colspan="14">데이터가 없습니다.</td>
								</tr>
							</c:if>
							<c:forEach var="list" items="${stat02 }" varStatus="idx">
								<tr class="dbEvt">
									<td><c:out value="${list.TEXT }"/></td>
									<td><c:out value="${list.AREA }"/></td>
									<td><c:out value="${list.FAMILY_CNT }"/></td>
									<td><c:out value="${list.REGISTER_CNT }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_01 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_02 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_03 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_04 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_05 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_06 }"/></td>
								</tr>
								</c:forEach>
						</tbody>
					</table>
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="7.14%">
                            <col width="7.14%">
							<col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
							<col width="7.14%">
							<col width="7.14%">
                            <col width="7.14%">
                            <col width="7.14%">
						</colgroup>
						<thead>
							<tr>
								<th>구분</th>
								<th>지역</th>
								<th>실가구</th>
								<th>실인원</th>
								<th>배우자</th>
								<th>부모</th>
								<th>자녀</th>
								<th>형제/자매</th>
								<th>(외)조부모</th>
								<th>친·인척</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty stat03}">
								<tr>
									<td colspan="14">데이터가 없습니다.</td>
								</tr>
							</c:if>
							<c:forEach var="list" items="${stat03 }" varStatus="idx">
								<tr class="dbEvt">
									<td><c:out value="${list.TEXT }"/></td>
									<td><c:out value="${list.AREA }"/></td>
									<td><c:out value="${list.FAMILY_CNT }"/></td>
									<td><c:out value="${list.REGISTER_CNT }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_01 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_02 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_03 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_04 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_05 }"/></td>
									<td><c:out value="${list.REL_REGISTER_TYPE_06 }"/></td>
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
