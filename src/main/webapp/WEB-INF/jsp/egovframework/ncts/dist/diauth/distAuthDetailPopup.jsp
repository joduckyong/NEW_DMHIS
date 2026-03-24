<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- MAIN CONTENT -->
<div id="content" class="popPage">
	<!-- widget grid start -->
	<section id="widget-grid" class="">
	
		<jsp:include page="/WEB-INF/jsp/egovframework/ncts/layout/mixin/tabmenu.jsp" flush="false" />
		
		<div class="content">
			<!-- row 상세조회 시작 -->
			<div class="row">
				<article class="col-md-12 col-lg-12">
					<table class="table table-bordered tb_type01 listtable">
						<colgroup>
							<col width="25%">
							<col width="15%">
							<col width="15%">
                            <col width="15%">
							<col width="15%">
                            <col width="15%">
						</colgroup>
						<thead>
							<tr>
								<th>메뉴명</th>
								<th>조회권한</th>
								<th>쓰기권한</th>
								<th>수정권한</th>
								<th>삭제권한</th>
								<th>엑셀다운</th>
							</tr>
						</thead>
						<tbody id="detailBody">
							<c:forEach var="list" items="${rslist }" varStatus="idx">
								<tr>
									<td style="text-align:left"><c:out value="${list.MENU_NM}"/></td>
									<td><c:out value="${list.READ_AT}"/></td>
									<td><c:out value="${list.INSERT_AT}"/></td>
									<td><c:out value="${list.UPDATE_AT}"/></td>
									<td><c:out value="${list.DELETE_AT}"/></td>
									<td><c:out value="${list.EXCEL_AT}"/></td>
								</tr
							</c:forEach>
						</tbody>
					</table>
				</article>
			</div>
			<!-- row 상세조회 끝 -->
		</div>
	</section>
	<!-- widget grid end -->

</div>
<!-- END MAIN CONTENT -->