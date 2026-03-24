<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<script type="text/javascript">

$(function(){
	var baseInfo = {
			insertKey : "<c:out value='${common.baseType[0].key() }'/>",
			updateKey : "<c:out value='${common.baseType[1].key() }'/>",
			deleteKey : "<c:out value='${common.baseType[2].key() }'/>",
			lUrl : "/ncts/cmm/sys/common/userListPopup02.do",
			sUrl : "/ncts/cmm/sys/common/userListPopup02.do"
	}
	
	$.dataDetail = function(index, obj){
		if($.isNullStr(index)) return false;
		document.sForm.userId.value = index;
	}
	
	$.fn.distSelect = function(){
		var _this = $(this);
		_this.on("click", function(){
			var $this = $(this);
			
			var $selector = $this.closest("tr").find(".index");
			var obj = $.hiddenObj($selector);
			
			self.opener.$.popUserIdChange(obj);
			self.close();
		})
	}
	
	$.searchAction = function(){
		if($('select[name=centerCd]').prop('disabled')) {
			$('select[name=centerCd]').prop('disabled', false).attr('readonly', true);	
		}
		if($('select[name=teamCd]').prop('disabled')) {
			$('select[name=teamCd]').prop('disabled', false).attr('readonly', true);	
		}
		var no = 1;
        if(typeof(arguments[0]) != "undefined") no = arguments[0].pageNo;
        with(document.sForm){
            currentPageNo.value = no;
            action = baseInfo.lUrl;
            submit();
        }
	}
	$.teamCdSearchAction = function(groupId, applyYn){
		if(!groupId) return false;
		$('#groupId').val(groupId);
		$.ajax({
			type: 'POST',
			url: "/ncts/distrauma/dist/common/selectDeptGrpList.do",
			data: $("#sForm").serialize(),
			dataType: "json",
			success: function(data) {
				if(data.success == "success"){
					var html = '<option value="">전체</option>';
					var rowData = data.rs;
					rowData.forEach(function(data, index){
						html += '<option value="'+data.DEPT_CD+'">'+data.DEPT_NM+'</option>';
					});
					$('#teamCd').html(html);
					
					if('Y' == applyYn && "<c:out value='${paginationInfo.teamCd}'/>") {
						$('#teamCd').val("<c:out value='${paginationInfo.teamCd}'/>");	
					}
					
				}
			}
		});
			
	};
	
	$.initView = function(){
		$.onClickTableTr();
		$("#searchBtn").searchBtnOnClickEvt($.searchAction);
		$(".selectUser").distSelect();
		
		if($(".teamCd").val() == 'null'){
			$('#teamCd').prop('disabled', false);
       	} 
		$('select[name=centerCd]').off().on('change', function(e){
			$.teamCdSearchAction($('select[name=centerCd] option:selected').data('groupid'), "N");
		});
		if($('select[name=centerCd]').val()) {
			$.teamCdSearchAction($('select[name=centerCd] option:selected').data('groupid'), "Y");
		}
	}
	
	$.initView();
})
</script>


<div id="content" class="popPage">
	
	<section id="widget-grid" class="">
		
		<div class="search">
          	<form name="sForm" id="sForm" method="post">
				<input type="hidden" name="userId" value="">
				<input type="hidden" name="groupId" id="groupId"  value="">
				<input type="hidden" class="teamCd" value="<sec:authentication property="principal.teamCd"/>" >
				<div class="fL">
					<ul class="searchAreaBox">
						<li class="smart-form">
						    <label class="label">센터명</label>
						</li>
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="mr5">
								<select name="centerCd" class="form-control">
									<option value="">전체</option>
									<c:forEach var="center" items="${centerList }" varStatus="idx">
										<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.DEPT_GRP_NO }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
									</c:forEach>
								</select> <i></i>
							</li>
						</sec:authorize>
						<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
							<li class="mr5">
								<select name="centerCd" class="form-control" disabled="disabled">
									<option value="">전체</option>
									<c:forEach var="center" items="${centerList }" varStatus="idx">
										<option value="<c:out value='${center.DEPT_CD }'/>" data-groupId="<c:out value='${center.DEPT_GRP_NO }'/>" <c:out value="${center.DEPT_CD eq paginationInfo.centerCd ? 'selected=selected':'' }"/> ><c:out value="${center.DEPT_NM }"/></option>
									</c:forEach>
								</select> <i></i>
							</li>
						</sec:authorize>
						<li class="smart-form">
						    <label class="label">&nbsp; 기초:</label>
						</li>
						<sec:authorize access="hasRole('ROLE_MASTER') or hasRole('ROLE_SYSTEM')">
							<li class="mr5">
								<select id="teamCd" name="teamCd" class="form-control" style="min-width:150px;">
									<option value="">전체</option>
									<c:forEach var="team" items="${teamList }" varStatus="idx">
										<option value="<c:out value='${team.DEPT_CD }'/>" data-groupId="<c:out value='${team.GROUP_ID }'/>" <c:out value="${team.DEPT_CD eq paginationInfo.teamCd ? 'selected=selected':'' }"/> ><c:out value="${team.DEPT_NM }"/></option>
									</c:forEach>
								</select> <i></i>
							</li>
						</sec:authorize>
						<sec:authorize access="hasRole('ROLE_ADMIN') or hasRole('ROLE_USER')">
							<li class="mr5">
								<select id="teamCd" name="teamCd" class="form-control" disabled="disabled" style="min-width:150px;">
									<option value="">전체</option>
									<c:forEach var="team" items="${teamList }" varStatus="idx">
										<option value="<c:out value='${team.DEPT_CD }'/>" data-groupId="<c:out value='${team.GROUP_ID }'/>" <c:out value="${team.DEPT_CD eq paginationInfo.teamCd ? 'selected=selected':'' }"/> ><c:out value="${team.DEPT_NM }"/></option>
									</c:forEach>
								</select> <i></i>
							</li>
						</sec:authorize>
						<li class="smart-form">
						    <label class="label">사용자명</label>
						</li>
						<li class="w150">
							<input type="text" id="userNm" name="userNm" value="<c:out value='${paginationInfo.userNm}'/>" class="form-control"/>
						</li>
						<li class="ml10">
							<button class="btn btn-primary searchReset" type="button" id="searchBtn"><i class="fa fa-search"></i> 검색</button>
						</li>
					</ul>
				</div>
				<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/baseInput.jsp" flush="false" />
                 
			</form>
		</div>
		
	
		<div class="content">
			
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<div class="article_medical" id="pList" >
						<table class="table table-bordered tb_type01 listtable">
							<colgroup>
								<col width="17%">
								<col width="17%">
								<col width="7%">
								<col width="10%">
								<col width="17%">
								<col width="17%">
								<col width="17%">
							</colgroup>
							<thead>
								<tr>
									<th class="invisible"></th>
									<th>사용자명</th>
									<th>생년월일</th>
									<th>성별</th>
									<th>자격</th>
									<th>전화번호</th>
									<th>기관</th>
									<th>구분</th>
								</tr>
							</thead>
							<tbody>
								<c:if test="${empty rslist }">
									<tr ><td colspan="7">데이터가 없습니다.</td></tr>
								</c:if>
								<c:forEach var="list" items="${rslist }" varStatus="idx">
									<tr>
										<td class="invisible">
											<input type="checkbox" class="index" value="<c:out value='${list.USER_ID }'/>">
											<input type="hidden" name="userId" value="<c:out value='${list.USER_ID }'/>">
											<input type="hidden" name="userNm" value="<c:out value='${list.USER_NM }'/>">
											<input type="hidden" name="centerCd" value="<c:out value='${list.CENTER_CD }'/>">
											<input type="hidden" name="userHp" value="<c:out value='${list.USER_HP }'/>">
											<input type="hidden" name="userGender" value="<c:out value='${list.USER_GENDER }'/>">
											<input type="hidden" name="userQualf" value="<c:out value='${list.USER_QUALF }'/>">
										</td>
										<td><c:out value="${list.USER_NM  }"/></td>
										<td><c:out value="${list.USER_BIRTH}"/></td>
										<td><c:out value="${list.USER_GENDER_TXT  }"/></td>
										<td><c:out value="${list.USER_QUALF_TXT  }"/></td>
										<td><c:out value="${list.USER_HP}"/></td>
										<td><c:out value="${list.CENTER_NM }"/></td>
										<td><button class="btn btn-primary ml2 selectUser" type="button"><i class="fa fa-edit" title=" 선택"></i> 선택</button></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/pageinfo.jsp" flush="false" />
					</div>
				</article>
			</div>
			
		</div>
	</section>
	

</div>


