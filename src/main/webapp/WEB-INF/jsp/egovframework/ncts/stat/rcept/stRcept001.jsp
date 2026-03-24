<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	
	/* caches.keys().then(function(keyList) {
		  return Promise.all(keyList.map(function(key) {
		    return caches.delete(key);
		  }));
		}); */
	
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "<c:out value='${pageInfo.READ_AT eq "Y" ? pageInfo.MENU_URL : pageInfo.MENU_DETAIL_URL   }'/>",
			fUrl : "<c:out value='${pageInfo.MENU_DETAIL_URL }'/>",
			excel : "/ncts/stat/common/statExcelDownload.do",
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
	
	
	$.initView = function(){
        $(".inputcal").each(function(){ $(this).userDatePicker({ yearRange : '1900:'+currentYear}); });
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		
		$(".excelDown").on("click", function(){
			$("[name='excelFileNm']").val("접수상담 현황 "+$.toDay());
			$("[name='excelPageNm']").val("statRcept01");
			with(document.sForm){
				target = "";
				action = baseInfo.excel;
				submit();
			}
		});
		
		$("#sGubun").change(function(){
        	if($(this).val()== 1){
        		$(".selectDate").css("display","none");
        		$(".selectMonth").css("display","none");
        		$(".selectYear").css("display","block");
        	}else if($(this).val()== 2){
        		$(".selectYear").css("display","block");
        		$(".selectMonth").css("display","block");
        		$(".selectDate").css("display","none");
        	} else if($(this).val()== 3){
        		$(".selectYear").css("display","none");
        		$(".selectDate").css("display","block");
        		$(".selectMonth").css("display","none");
        	} 
        });
		if($("#sGubun").val()== 1){
			$(".selectDate").css("display","none");
    		$(".selectMonth").css("display","none");
    		$(".selectYear").css("display","block");
		}else if($("#sGubun").val()== 2){
			$(".selectYear").css("display","block");
    		$(".selectMonth").css("display","block");
    		$(".selectDate").css("display","none");
		}else if($("#sGubun").val()== 3){
			$(".selectYear").css("display","none");
    		$(".selectDate").css("display","block");
    		$(".selectMonth").css("display","none");
		}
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
				<input type="hidden" name="excelFileNm">
				<input type="hidden" name="excelPageNm">
				<div class="fL wp70">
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
						<li class="smart-form">
						    <label class="label">구분</label>
						</li>
						<li class="w90">
							<select id="sGubun" name="sGubun" class="form-control">
								<option value="">선택</option>
								<option value="01" <c:out value="${param.sGubun eq '01' ?'selected=selected':'' }"/>>연도별</option>
								<option value="02" <c:out value="${param.sGubun eq '02' ?'selected=selected':'' }"/>>월별</option>
								<option value="03" <c:out value="${param.sGubun eq '03' ?'selected=selected':'' }"/>>일별</option>
							</select> <i></i>
						</li>
						<div class="selectYear" style="display:none">
	                        <li class="ml5 mr5">
	                            <select id="sYear" name="sYear" class="form-control">
	                                <option value="">연도선택</option>
	                                <c:forEach var="year" items="${cal.year }">
										<option value="<c:out value='${year }'/>" <c:out value="${param.sYear eq year?'selected=selected':'' }"/> ><c:out value="${year }"/></option>
									</c:forEach>
	                            </select> <i></i>
	                        </li>
                        </div>
                        <div class="selectMonth" style="display:none">
	                        <li class="ml5" id="sMon">
								<select id="sMonth" name="sMonth" class="form-control">
									<option value="">선택</option>
									<c:forEach var="month" items="${cal.month }">
										<option value="<c:out value='${month }'/>" $<c:out value="${param.sMonth eq month?'selected=selected':'' }"/> ><c:out value="${month }"/>월</option>
									</c:forEach>
								</select> <i></i>
	                        </li>
                        </div>
                        <div class="selectDate" style="display:none">
	                        <li class="smart-form ml5">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate01" value="<c:out value='${param.sDate01 }'/>"/>
	                            </label>
	                        </li>
	                        <li class="ml5 mr5 mt7">
	                            <label class="label">-</label>
	                        </li>
	                        <li class="smart-form ml5">
	                            <label class="input w120"> <i class="icon-append fa fa-calendar"></i>
	                                <input type="text" class="date inputcal"name="sDate02" value="<c:out value='${param.sDate02 }'/>"/>
	                            </label>
	                        </li>
	                    </div>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>

				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/button.jsp" flush="false">
					<jsp:param value="list"     name="formType"/>
					<jsp:param value="1"     name="buttonYn"/>
				</jsp:include>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
                 
			</form>
		</div>
		<!-- Search 영역 끝 -->
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			<!-- row 메뉴조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type01">
						<colgroup>
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
                            <col width="3.57%">
						</colgroup>
						<thead>
							<tr>
								<th rowspan="2">구분</th>
								<th rowspan="2">피상담자<br>실인원</th>
								<th colspan="3">성별구분(연인원)</th>
								<th colspan="8">연령구분(연인원)</th>
								<th colspan="10">정보취득경로(연인원)</th>
								<th colspan="5">상담이력(연인원)</th>
							</tr>
							<tr>
								<th>소계</th>
								<th>남</th>
								<th>여</th>
								<th>소계</th>
								<th>만9세<br>미만</th>
								<th>만19<br>~28세</th>
								<th>만29<br>~38세</th>
								<th>만39<br>~48세</th>
								<th>만49<br>~58세</th>
								<th>만59<br>~64세</th>
								<th>만65<br>이상</th>
								<th>소계</th>
								<th>대중<br>매체</th>
								<th>홍보물</th>
								<th>행정<br>기관</th>
								<th>의료<br>기관</th>
								<th>정신<br>보건기관</th>
								<th>지역<br>사회기관</th>
								<th>기타</th>
								<th>미상</th>
								<th>마음안심버스</th>
								<th>소계</th>
								<th>최초<br>상담</th>
								<th>동일주제<br>재상담</th>
								<th>타주제<br>재상담</th>
								<th>기타</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty stat01}">
								<tr><td colspan="26">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${stat01 }" varStatus="idx">
								<tr>
									<td>
										<c:choose>
											<c:when test="${param.sGubun eq '01'}"><c:out value="${param.sYear}"/>년</c:when>
											<c:when test="${param.sGubun eq '02'}"><c:out value="${param.sYear}"/>년 <c:out value="${param.sMonth}"/>월</c:when>
											<c:when test="${param.sGubun eq '03'}"><c:out value="${param.sDate01}"/> ~ <c:out value="${param.sDate02}"/></c:when>
											<c:otherwise>-</c:otherwise>
										</c:choose>
									</td>
									<td><c:out value="${list.REAL_REGISTER_CNT }"/></td>
									<td><c:out value="${list.ALL_TRGTER_GENDER }"/></td>
									<td><c:out value="${list.TRGTER_GENDER_01  }"/></td>
									<td><c:out value="${list.TRGTER_GENDER_02  }"/></td>
									<td><c:out value="${list.ALL_REAL_AGE      }"/></td>
									<td><c:out value="${list.REAL_AGE_01       }"/></td>
									<td><c:out value="${list.REAL_AGE_02       }"/></td>
									<td><c:out value="${list.REAL_AGE_03       }"/></td>
									<td><c:out value="${list.REAL_AGE_04       }"/></td>
									<td><c:out value="${list.REAL_AGE_05       }"/></td>
									<td><c:out value="${list.REAL_AGE_06       }"/></td>
									<td><c:out value="${list.REAL_AGE_07       }"/></td>
									<td><c:out value="${list.ALL_INFO_PATH     }"/></td>
									<td><c:out value="${list.INFO_PATH_01      }"/></td>
									<td><c:out value="${list.INFO_PATH_02      }"/></td>
									<td><c:out value="${list.INFO_PATH_03      }"/></td>
									<td><c:out value="${list.INFO_PATH_04      }"/></td>
									<td><c:out value="${list.INFO_PATH_05      }"/></td>
									<td><c:out value="${list.INFO_PATH_06      }"/></td>
									<td><c:out value="${list.INFO_PATH_07      }"/></td>
									<td><c:out value="${list.INFO_PATH_08      }"/></td>
									<td><c:out value="${list.INFO_PATH_09      }"/></td>
									<td><c:out value="${list.ALL_CNSLT_HIST    }"/></td>
									<td><c:out value="${list.CNSLT_HIST_01     }"/></td>
									<td><c:out value="${list.CNSLT_HIST_02     }"/></td>
									<td><c:out value="${list.CNSLT_HIST_03     }"/></td>
									<td><c:out value="${list.CNSLT_HIST_04     }"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					
					<table class="table table-bordered tb_type01">
						<colgroup>
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
                            <col width="4.5%">
						</colgroup>
						<thead>
							<tr>
								<th rowspan="2">구분</th>
								<th colspan="8">상담수행방법(연인원)</th>
								<th colspan="7">상담 종류(연인원)</th>
								<th colspan="6">트라우마상담 종류(연인원)</th>
							</tr>
							<tr>
								<th>소계</th>
								<th>전화</th>
								<th>방문</th>
								<th>내소</th>
								<th>온라인</th>
								<th>이동상담(마음안심버스)</th>
								<th>핫라인</th>
								<th>기타</th>
								<th>소계</th>
								<th>트라우마상담</th>
								<th>재난정신건강서비스문의</th>
								<th>정신건강정신질환상담</th>
								<th>자살상담</th>
								<th>정신건강서비스문의</th>
								<th>기타</th>
								<th>소계</th>
								<th>사회재난</th>
								<th>자연재해</th>
								<th>개인외상</th>
								<th>해당없음</th>
								<th>취약계층(마음안심버스)</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty stat02}">
								<tr><td colspan="25">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${stat02 }" varStatus="idx">
								<tr>
									<td>
										<c:choose>
											<c:when test="${param.sGubun eq '01'}"><c:out value="${param.sYear}"/>년</c:when>
											<c:when test="${param.sGubun eq '02'}"><c:out value="${param.sYear}"/>년 <c:out value="${param.sMonth}"/>월</c:when>
											<c:when test="${param.sGubun eq '03'}"><c:out value="${param.sDate01}"/> ~ <c:out value="${param.sDate02}"/></c:when>
											<c:otherwise>-</c:otherwise>
										</c:choose>
									</td>
									<td><c:out value="${list.ALL_CNSLT_TYPE  }"/></td>
									<td><c:out value="${list.CNSLT_TYPE_01   }"/></td>
									<td><c:out value="${list.CNSLT_TYPE_02   }"/></td>
									<td><c:out value="${list.CNSLT_TYPE_03   }"/></td>
									<td><c:out value="${list.CNSLT_TYPE_04   }"/></td>
									<td><c:out value="${list.CNSLT_TYPE_07   }"/></td>
									<td><c:out value="${list.CNSLT_TYPE_05   }"/></td>
									<td><c:out value="${list.CNSLT_TYPE_06   }"/></td>
									<td><c:out value="${list.ALL_CNSLT_KIND  }"/></td>
									<td><c:out value="${list.CNSLT_KIND_01   }"/></td>
									<td><c:out value="${list.CNSLT_KIND_03   }"/></td>
									<td><c:out value="${list.CNSLT_KIND_04   }"/></td>
									<td><c:out value="${list.CNSLT_KIND_05   }"/></td>
									<td><c:out value="${list.CNSLT_KIND_06   }"/></td>
									<td><c:out value="${list.CNSLT_KIND_07   }"/></td>
									<td><c:out value="${list.ALL_TRMA_TYPE   }"/></td>
									<td><c:out value="${list.TRMA_TYPE_01    }"/></td>
									<td><c:out value="${list.TRMA_TYPE_02    }"/></td>
									<td><c:out value="${list.TRMA_TYPE_03    }"/></td>
									<td><c:out value="${list.TRMA_TYPE_04    }"/></td>
									<td><c:out value="${list.TRMA_TYPE_05    }"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					
					<table class="table table-bordered tb_type01">
						<colgroup>
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
                            <col width="6.66%">
						</colgroup>
						<thead>
							<tr>
								<th rowspan="2">구분</th>
								<th colspan="7">트라우마 경험자 종류(연인원)</th>
								<th colspan="7">상담결과,주요조치(연인원)</th>
							</tr>
							<tr>
								<th>소계</th>
								<th>1차경험자</th>
								<th>2차경험자(유가족)</th>
								<th>2차경험자(부상자)</th>
								<th>3차경험자</th>
								<th>4차경험자</th>
								<th>5차경험자</th>
								<th>소계</th>
								<th>상담 및 정보제공</th>
								<th>지속상담</th>
								<th>서비스연계</th>
								<th>기타</th>
								<th>치료연계</th>
								<th>경찰 및 119 의뢰</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty stat03}">
								<tr><td colspan="15">데이터가 없습니다.</td></tr>
							</c:if>
							<c:forEach var="list" items="${stat03 }" varStatus="idx">
								<tr>
									<td>
										<c:choose>
											<c:when test="${param.sGubun eq '01'}"><c:out value="${param.sYear}"/>년</c:when>
											<c:when test="${param.sGubun eq '02'}"><c:out value="${param.sYear}"/>년 <c:out value="${param.sMonth}"/>월</c:when>
											<c:when test="${param.sGubun eq '03'}"><c:out value="${param.sDate01}"/> ~ <c:out value="${param.sDate02}"/></c:when>
											<c:otherwise>-</c:otherwise>
										</c:choose>
									</td>
									<td><c:out value="${list.ALL_EXPER_TYPE      }"/></td>
									<td><c:out value="${list.EXPER_TYPE_01       }"/></td>
									<td><c:out value="${list.EXPER_TYPE_02       }"/></td>
									<td><c:out value="${list.EXPER_TYPE_02_1     }"/></td>
									<td><c:out value="${list.EXPER_TYPE_03       }"/></td>
									<td><c:out value="${list.EXPER_TYPE_04       }"/></td>
									<td><c:out value="${list.EXPER_TYPE_05       }"/></td>
									<td><c:out value="${list.ALL_CNSLT_RESULT    }"/></td>
									<td><c:out value="${list.CNSLT_RESULT_01     }"/></td>
									<td><c:out value="${list.CNSLT_RESULT_02     }"/></td>
									<td><c:out value="${list.CNSLT_RESULT_03     }"/></td>
									<td><c:out value="${list.CNSLT_RESULT_06     }"/></td>
									<td><c:out value="${list.CNSLT_RESULT_07     }"/></td>
									<td><c:out value="${list.CNSLT_RESULT_08     }"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</article>
			</div>
			<!-- row 메뉴조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->