<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge, chrome=1" />
<meta http-equiv="Expires" content="-1" />
<meta http-equiv="Progma" content="no-cache" />
<meta http-equiv="cache-control" content="no-cache" />
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.5.0/css/font-awesome.min.css">
<link rel="stylesheet" href="/css/egovframework/main/style.css">
<script type="text/javascript" src="/js/egovframework/jquery.cookie.js"></script>
<script type="text/javascript">
$(function(){
	var baseInfo = {
            lUrl : "/ncts/egovNctsMain.do",
            excel : "/ncts/statRisk2MainExcel.do",
            pop01: "/ncts/distrauma/dist/common/distListPopup01.do"
    }
	
	 $.searchAction = function(){
	        var no = 1;
	        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
	        with(document.linkCstiDistTgt){
	            currentPageNo.value = no;
	            action = baseInfo.lUrl;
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
			$.popAction.form = document.linkCstiDistTgt;
			$.popAction.init();
		})
	}
	
	$.popDistSeqChange = function(obj){
		$("#linkCstiDistTgt #searchCondition1").val(obj.distSeq);
		$("#linkCstiDistTgt #searchKeyword1").val(obj.distNm);
		$.searchAction();				
	}
	
	$.searchAction = function(){
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.linkCstiDistTgt){
        	currentPageNo.value = no;
        	action = '/ncts/egovNctsMain.do';
            target = '';
            submit();
        }
	}
	
	$.initView = function(){
		$("#distSearchBtn").distSearchBtnOnClickEvt();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$(".mainExcel").on("click", function(){
			$("[name='excelFileNm']").val("심리지원_리스트"+$.toDay());
			$("[name='excelPageNm']").val("statRisk2Main");
			with(document.linkCstiDistTgt){
				target = "";
				action = baseInfo.excel;
				submit();
			}
		});
				
		$.fn.fnTab = function(){
			var _this = $(this);
			_this.on("click",function(e){
				e.preventDefault();
				var $this = $(this);
				var tabID = $this.attr('data-tab');
				_this.removeClass('on');
				_this.parent().siblings('.tab_cont').removeClass('on');
				$this.addClass('on');
				$('.'+tabID).addClass('on');
			});
		}
		$('.tab_over .tab_item button').fnTab();	
		$('.tarr').click(function(){
			$(this).closest('.tbl').find('.tdrop').toggle();
			$(this).text($(this).text()=='접기'?"펼치기":"접기");
		});		
		$("#main").css("margin-left","0");		
		$(".mainClose").click(function(){
			var close_today = $("#close_today").is(":checked");			
			if(close_today){
				$.cookie('close_today', 'Y', { expires: 1 });	
			}			
			$(".pop_area").hide();
		})		
		
		$(".mainClose2").click(function(){
			var close_today = $("#close_today").is(":checked");			
			if(close_today){
				$.cookie('close_today2', 'Y', { expires: 1 });	
			}			
			$(".pop_area2").hide();
		})		
		
		var c = $.cookie('close_today');		
		var d = $.cookie('close_today2');		
		
		if(c == "Y"){
			$(".pop_area").hide();
		}else{
			$(".pop_area").show();	
			$( '.pop_area' ).draggable();
		}
		
		if(d == "Y"){
			$(".pop_area2").hide();
		}else{
			$(".pop_area2").show();	
			$( '.pop_area2' ).draggable();
		}
		
		$('#mntrngDistTable tr').off('click').on('click', function(){
			$('#linkMntrngDist input[name=searchCondition1]').val($(this).children('td:eq(0)').find('input[type=checkbox]').val());
			$('#linkMntrngDist input[name=distSeq]').val($(this).children('td:eq(0)').find('input[type=checkbox]').val());
			$('#linkMntrngDist input[name=searchKeyword1]').val($(this).children('td:eq(0)').find('input[type=checkbox]').data('distnm'));
			with(document.linkMntrngDist){
				action = '/ncts/distrauma/risk2/svr/monitoringRecordList.do';
				submit();
			}
			
		});
		$('#mntrngTgtTable tr').off('click').on('click', function(){			
			$('#linkMntrngTgt input[name=searchCondition1]').val($(this).children('td:eq(0)').find('input[type=checkbox]').val());
			$('#linkMntrngTgt input[name=distSeq]').val($(this).children('td:eq(0)').find('input[type=checkbox]').val());
			$('#linkMntrngTgt input[name=searchKeyword1]').val($(this).children('td:eq(0)').find('input[type=checkbox]').data('distnm'));
			$('#linkMntrngTgt input[name=searchKeyword2]').val($(this).children('td:eq(0)').find('input[type=checkbox]').data('registernm'));
			$('#linkMntrngTgt input[name=registerSeq]').val($(this).children('td:eq(0)').find('input[type=checkbox]').data('registerseq'));
			
			with(document.linkMntrngTgt){
				action = '/ncts/distrauma/risk2/svr/monitoringRecordList.do';
				submit();
			}
		});
		
		$('#cstiDistTable tr').off('click').on('click', function(){
			$('#linkCstiDistTgt input[name=searchCondition1]').val($(this).children('td:eq(0)').find('input[type=checkbox]').val());
			$('#linkCstiDistTgt input[name=distSeq]').val($(this).children('td:eq(0)').find('input[type=checkbox]').val());
			$('#linkCstiDistTgt input[name=searchKeyword1]').val($(this).children('td:eq(0)').find('input[type=checkbox]').data('distnm'));
			$('#linkCstiDistTgt input[name=searchKeyword2]').val($(this).children('td:eq(0)').find('input[type=checkbox]').data('registernm'));
			$('#linkCstiDistTgt input[name=registerSeq]').val($(this).children('td:eq(0)').find('input[type=checkbox]').data('registerseq'));
			$('#linkCstiDistTgt input[name=cstiType]').val($(this).children('td:eq(0)').find('input[type=checkbox]').data('cstitype'));
			 with(document.linkCstiDistTgt){
				 if($('#linkCstiDistTgt input[name=cstiType]').val() == 'N'){
					action = '/ncts/distrauma/risk2/svr/initialConsultList.do';
					submit();
				 }else if($('#linkCstiDistTgt input[name=cstiType]').val() == 'P'){
					action = '/ncts/distrauma/risk2/svr/progressRecordList.do';
					submit();
				 }else if($('#linkCstiDistTgt input[name=cstiType]').val() == 'M'){
					action = '/ncts/distrauma/risk2/svr/monitoringRecordList.do';
					submit();
				 }
			}
		});
	}
	$.initView();
})
</script>	
<div id="content-wrap">
	<div class="padding-20 devMain">
	<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" /> 
		<div class="main-left">
			<ul class="lst">
				<li>
					<div class="icon01-wrap">
						<a href="" class="icon01"></a>
						<p>가입현황</p>
					</div>
					<table>
						<colgroup>
							<col style="width: 50%;">
							<col style="width: 50%;">
						</colgroup>
						<tbody>
							<tr>
								<th>가입된 센터</th>
								<td> <input type="text" class="ina" value="<c:out value='${mainStat.STAT01}'/>" readonly>개</td>
							</tr>
							<tr>
								<th>등록된 인원</th>
								<td> <input type="text" class="ina" value="<c:out value='${mainStat.STAT02}'/>" readonly>명</td>
							</tr>
						</tbody>
					</table>
				</li>
				<li>
					<div class="icon02-wrap">
						<a href="/ncts/distrauma/dist/dire/direList.do" class="icon02"></a>
						<p>재난관리</p>						
					</div>
					<table>
						<colgroup>
							<col style="width: 50%;">
							<col style="width: 50%;">
						</colgroup>
						<tbody>
							<tr>
								<th>등록된 재난정보</th>
								<td> <input type="text" class="inb" value="<c:out value='${mainStat.STAT03}'/>" readonly>개</td>
							</tr>
							<tr>
								<th>진행중 재난정보</th>
								<td> <input type="text" class="inb" value="<c:out value='${mainStat.STAT04}'/>" readonly>개</td>
							</tr>
						</tbody>
					</table>
				</li>
				<li>
					<div class="icon03-wrap">
						<a href="/ncts/distrauma/recvry2/distprgrm/distprgrmCurtPrcss.do" class="icon03"></a>
						<p>재난프로그램</p></div>
					<table>
						<colgroup>
							<col style="width: 50%;">
							<col style="width: 50%;">
						</colgroup>
						<tbody>
							<tr>
								<th>재난프로그램</th>
								<td> <input type="text" class="inc" value="<c:out value='${mainStat.STAT05}'/>" readonly>개</td>
							</tr>
							<tr>
								<th>재난프로그램 인원수</th>
								<td> <input type="text" class="inc" value="<c:out value='${mainStat.STAT06}'/>" readonly>명</td>
							</tr>
						</tbody>
					</table>
				</li>
				<li>
					<div class="icon04-wrap">
						<a href="/ncts/rcept/cnslt/grreList.do" class="icon04"></a>
						<p>접수</p>
					</div>
					<table>
						<colgroup>
							<col style="width: 50%;">
							<col style="width: 50%;">
						</colgroup>
						<tbody>
							<tr>
								<th>의뢰 접수</th>
								<td><input type="text" class="ind" value="<c:out value='${mainStat.STAT07}'/>" readonly>개</td>
							</tr>
							<tr>
								<th>등록 접수</th>
								<td><input type="text" class="ind" value="<c:out value='${mainStat.STAT08}'/>" readonly>개</td>
							</tr>
						</tbody>
					</table>
				</li>
			</ul>			
			<div class="tbl">
				<form name="linkCstiDistTgt" id="linkCstiDistTgt" method="post">
						<input type="hidden" name="registerSeq" value=""/>
						<input type="hidden" name="searchKeyword2" value=""/>
						<input type="hidden" name="cstiType" value=""/>
						<input type="hidden" name="currentPageNo" value="1">
						<input type="hidden" name="<c:out value='${_csrf.parameterName}'/>" value="<c:out value='${_csrf.token}'/>" />
						<input type="hidden" name="procType" value="<c:out value='${common.procType }'/>">
					<div class="top-bar">
						<a href="javascript:void(0);" class="tarr">접기</a>
						<p><b><sec:authentication property="principal.userNm"/></b>님의 위기대응 개입 현황</p>
							<input type="hidden" id="distSeq" name="distSeq" value="<c:out value='${param.distSeq}'/>">
							<div class="fL wp70">
								<ul class="searchAreaBox">
									<li class="smart-form">
									    <label class="label" style="color:white;padding-left:15px;">재난명</label>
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
									<li>
										<button class="btn btn-primary searchReset" id="searchBtn" type="button"><i class="fa fa-search"></i> 검색</button>
									</li>
								</ul>
							</div>           
						<a href="javascript:void(0);" class="icon mainExcel">더보기</a>
					</div>
					<div class="tdrop linkCstiDistTgt2">
						<table id="cstiDistTable">
							<colgroup>
								<col style="width: 12.5%;">
								<col style="width: 12.5%;">
								<col style="width: 12.5%;">
								<col style="width: 12.5%;">
								<col style="width: 12.5%;">
								<col style="width: 12.5%;">
								<col style="width: 12.5%;">
								<col style="width: 12.5%;">
							</colgroup>
							<thead>
								<tr>
									<th>구분</th>
									<th>재난명</th>
									<th>대상자명</th>
									<th>대상자구분</th>
									<th>구분</th>
									<th>진행형태</th>
									<th>다음상담일</th>
									<th>연락처</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist }">
									<tr><td colspan="8">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist }" varStatus="idx">
									<tr>
										<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${list.DIST_SEQ  }'/>" data-distNm="<c:out value='${list.DIST_NM}'/>" data-registerseq="<c:out value='${list.REGISTER_SEQ  }'/>" data-registerNm="<c:out value='${list.REGISTER_NM  }'/>" data-cstiType="<c:out value='${list.CSTI_TYPE  }'/>"></td>
										<td><c:out value="${list.TEXT}"/></td>
										<td><c:out value="${list.DIST_NM  }"/></td>
										<td><c:out value="${list.REGISTER_NM  }"/></td>
										<td><c:out value="${list.REGISTER_REL  }"/></td>
										<td><c:out value="${list.CSTI_TYPE_TXT  }"/></td>
										<td><c:out value="${list.CSTI_RESULT}"/></td>
										<td><c:out value="${list.CONTINU_DE }"/></td>
										<td><c:out value="${list.REGISTER_HP1 }"/></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
						<div class="paging pagenavi text-center">
							<ul class='pagination pagination-lg'>
								<ui:pagination paginationInfo="${paginationInfo }" type="image" jsFunction="$.linkPage"/>
							</ul>
						</div>
					</div>
				</form>
			</div>
		</div>		
		<div class="main-right">
		 <div class="tab_over">
				<div class="tab_item fClr">
					<button type="button" class="fLeft on" data-tab="tab_c1">공지사항</button>
					<button type="button" class="fLeft" data-tab="tab_c2">자료실</button>
				</div>

				<div class="tab_cont tab_c1 on">
					<table>
						<caption>공지사항 목록 -  게시물 제목과 작성일을 제공</caption>
						<colgroup>
							<col style="width: 82%;">
							<col style="width: auto;">
						</colgroup>
						<tbody>
							<c:forEach var="list" items="${mainNoticeList}" varStatus="idx">
								<tr>
									<th scope="row"><a href="/ncts/sche/selectScheNoticeList.do"><c:out value="${list.NOTICE_TITLE}"/></a></th>
									<td><c:out value="${list.FRST_REGIST_PNTTM}"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<a href="/ncts/sche/selectScheNoticeList.do" class="icon plus">공지사항 더보기</a>
				</div>
				<div class="tab_cont tab_c2">
					<table>
						<caption>자료실 목록 - 게시물 제목과 작성일을 제공</caption>
						<colgroup>
							<col style="width: 80%;">
							<col style="width: auto;">
						</colgroup>
						<tbody>
							<c:forEach var="list" items="${mainRefList}" varStatus="idx">
								<tr>
									<th scope="row"><a href="/ncts/ref/selectRefList.do"><c:out value="${list.REF_TITLE}"/></a></th>
									<td><c:out value="${list.FRST_REGIST_PNTTM}"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<a href="/ncts/ref/selectRefList.do" class="icon plus">자료실 더보기</a>
				</div>
			</div><!-- //tab_over -->
			
			<div class="monitor">
					<div class="top-bar">
						<p><b>모니터링 재난 정보</b></p>
						<a href="/ncts/distrauma/risk2/svr/monitoringRecordList.do" class="icon" style="cursor: pointer;">더보기</a>
					</div>
					
					<div class="tb_stky">
						<form id="linkMntrngDist" name="linkMntrngDist" method="post">
							<input type="hidden" name="searchKeyword1" value=""/>
							<input type="hidden" name="searchCondition1" value=""/>
							<input type="hidden" name="distSeq" value=""/>
							<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
						</form>
						<table id="mntrngDistTable">
							<colgroup>
								<col style="width: auto;">
								<col style="width: 15%;">
								<col style="width: 15%;">
								<col style="width: 25%;">
							</colgroup>
							<thead>
								<tr>
									<th>재난명</th>
									<th>회기</th>
									<th>인원</th>
									<th>모니터링<br/>예정일자</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist3 }">
									<tr><td colspan="4">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist3 }" varStatus="idx">
									<tr>
										<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${list.DIST_SEQ  }'/>" data-distNm="<c:out value='${list.DIST_NM}'/>" data-registerseq="<c:out value='${list.REGISTER_SEQ  }'/>" data-registerNm="<c:out value='${list.REGISTER_NM  }'/>"></td>
										<td style="text-align: left;padding-left: 10px;"><c:out value="${list.DIST_NM}"/></td>
										<td><c:out value="${list.CYCLE_TERM  }"/></td>
										<td><c:out value="${list.REGISTER_CNT }"/></td>
										<td><c:out value="${list.EXPECT_MNTRNG }"/></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>
				</div>
			
			<div class="monitor">
					<div class="top-bar">
						<p><b>모니터링</b>대상자 정보</p>
						<a href="javascript:void(0);" class="icon">더보기</a>
					</div>
					<div class="tb_stky">
						<form id="linkMntrngTgt" name="linkMntrngTgt" method="post">
							<input type="hidden" name="searchKeyword1" value=""/>
							<input type="hidden" name="searchCondition1" value=""/>
							<input type="hidden" name="distSeq" value=""/>
							<input type="hidden" name="registerSeq" value=""/>
							<input type="hidden" name="searchKeyword2" value=""/>
							<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
						</form>
						<table id="mntrngTgtTable">
							<colgroup>
								<col style="width: auto;">
								<col style="width: 20%;">
								<col style="width: 25%;">
							</colgroup>
							<thead>
								<tr>
									<th>재난명</th>
									<th>성명</th>
									<th>모니터링<br>예정일자</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist2 }">
									<tr><td colspan="3">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist2 }" varStatus="idx">
									<tr>
										<td class="invisible"><input type="checkbox" class="index" value="<c:out value='${list.DIST_SEQ  }'/>" data-distNm="<c:out value='${list.DIST_NM}'/>" data-registerseq="<c:out value='${list.REGISTER_SEQ  }'/>" data-registerNm="<c:out value='${list.REGISTER_NM  }'/>"></td>
										<td style="text-align: left;padding-left: 10px;"><c:out value="${list.DIST_NM}"/></td>
										<td><c:out value="${list.REGISTER_NM  }"/></td>
										<td><c:out value="${list.EXPECT_MNTRNG }"/></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
	<!-- popup1 -->
	<!--  <div class="pop_area pop_event" style="display: none; width:600px; cursor: pointer;position: absolute; left: 690px; top: 30px; z-index:99999;">
        <div class="pop_box event_box">
            <div class="pop_con">
                <div class="con">
                    <p>
		  				<img src="/images/popup/240229 긴급팝업.png" alt="240229 긴급점검 안내" style="width:100%">
					</p>
        		</div> 
				<div class="pop_foot" style="background-color: black;">
					<p class="fClr">
						<input type="checkbox" id="close_today" style="margin-left: 10px;">
						<label for="close_today" style="color: white;">오늘 하루 그만보기</label>
						<a class="mainClose" href="javascript:void(0);">닫기</a>
						<button type="button" class="btn_close close mainClose" style="margin-right: 10px;">
						<img src="/images/btn/btn_close.png" alt="팝업창 닫기"></button>
					</p>
				</div>
            </div> 
        </div> 
    </div> -->
	<!-- popup 1-->
	
	<!-- popup2 -->
	 <!-- <div class="pop_area2 pop_event" style="display: none; width:600px; cursor: pointer;position: absolute; left: 190px; top: 30px;">
        <div class="pop_box event_box">
            <div class="pop_con">
                <div class="con">
                    <p>
		  				<img src="/images/popup/240112 긴급팝업.png" alt="240112 긴급점검 안내" style="width:100%">
					</p>
        		</div> 
				<div class="pop_foot" style="background-color: black;">
					<p class="fClr">
						<input type="checkbox" id="close_today2" style="margin-left: 10px;">
						<label for="close_today2" style="color: white;">오늘 하루 그만보기</label>
						<a class="mainClose2" href="javascript:void(0);">닫기</a>
						<button type="button" class="btn_close close mainClose2" style="margin-right: 10px;">
						<img src="/images/btn/btn_close.png" alt="팝업창 닫기"></button>
					</p>
				</div>
            </div> 
        </div> 
    </div>  -->
	<!-- popup2-->
</div>