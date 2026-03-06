<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="buttonMap" value="<%=new java.util.HashMap()%>" />

<c:forTokens var="dd" items="${param.buttonYn }" delims="," varStatus="idx">
	<c:if test="${dd eq 1 }">
		<c:set target="${buttonMap}" property="key1" value="1" />	
	</c:if>
	<c:if test="${dd eq 2 }">
		<c:set target="${buttonMap}" property="key2" value="2" />	
	</c:if>
	<c:if test="${dd eq 3 }">
		<c:set target="${buttonMap}" property="key3" value="3" />	
	</c:if>
	<c:if test="${dd eq 4 }">
		<c:set target="${buttonMap}" property="key4" value="4" />	
	</c:if>
	<c:if test="${dd eq 5 }">
        <c:set target="${buttonMap}" property="key5" value="5" />   
    </c:if>
    <c:if test="${dd eq 6 }">
        <c:set target="${buttonMap}" property="key6" value="6" />
    </c:if>
    <c:if test="${dd eq 7 }">
        <c:set target="${buttonMap}" property="key7" value="7" />
    </c:if>
    <c:if test="${dd eq 8 }">
        <c:set target="${buttonMap}" property="key8" value="9" />   
    </c:if>
    <c:if test="${dd eq 9 }">
        <c:set target="${buttonMap}" property="key9" value="9" />   
    </c:if>
    <c:if test="${dd eq 10 }">
        <c:set target="${buttonMap}" property="key10" value="10" />   
    </c:if>
</c:forTokens>

<c:if test="${param.formType eq 'list' }">
	<div class="fR wp26">
		<ul class="searchAreaBox fR">
			<c:if test="${!empty buttonMap.key7}">
					<li><button class="btn btn-primary ml2" id="bigSmsSend" type="button" ><i class="fa fa-print" title="대량문자"></i> 대량문자</button></li>
			</c:if>
			<c:if test="${!empty buttonMap.key6}">
					<li><button class="btn btn-primary ml2 csvDown" id="csvDown" type="button" ><i class="fa fa-print" title="대용량데이터 등록"></i> 대용량데이터 등록</button></li>
			</c:if>
			<c:if test="${!empty buttonMap.key1}">
				<c:if test="${pageInfo.EXCEL_AT eq 'Y' }">
					<li><button class="btn btn-default ml2 excelDown" type="button" ><i class="fa fa-print" title="엑셀다운로드"></i> 엑셀다운로드</button></li>
				</c:if>
			</c:if>
			<c:if test="${!empty buttonMap.key4}">
				<c:if test="${pageInfo.INSERT_AT eq 'Y' }">
					<li><button class="btn btn-primary ml2" type="button" id="saveBtn"><i class="fa fa-edit" title="등록"></i> 등록</button></li>
				</c:if>
			</c:if>
			<c:if test="${!empty buttonMap.key3}">
				<c:if test="${pageInfo.UPDATE_AT eq 'Y' }">
					<li><button class="btn btn-primary ml2" type="button" id="updBtn"><i class="fa fa-edit" title="수정"></i> 수정</button></li>
				</c:if>
			</c:if>
			<c:if test="${!empty buttonMap.key2}">
				<c:if test="${pageInfo.DELETE_AT eq 'Y' }">
					<li><button class="btn btn-danger ml2"  type="button" id="delBtn"><i class="fa fa-cut" title="삭제"></i> 삭제</button></li>
				</c:if>
			</c:if>
			<c:if test="${!empty buttonMap.key5}">
                    <li><button class="btn btn-primary ml2"  type="button" id="btnSave"><i class="fa fa-edit" title="저장"></i> 저장</button></li>
            </c:if>
            <c:if test="${!empty buttonMap.key8}">
					<li><button class="btn btn-primary ml2" id="requestBtn" type="button" ><i class="fa fa-print" title="접수"></i> 접수</button></li>
			</c:if>
			<c:if test="${!empty buttonMap.key9}">
					<li><button class="btn btn-primary ml2" id="acceptBtn" type="button" ><i class="fa fa-print" title="승인"></i> 승인</button></li>
			</c:if>
		</ul>
	</div>
</c:if>

<c:if test="${param.formType eq 'form' }">
	<div class="fR wp30">
		<ul class="searchAreaBox fR">
			<c:if test="${!empty buttonMap.key3}">
                 <li><button class="btn btn-primary ml2"  type="button" id="smsGuideBtn"><i class="fa fa-edit" title="저장"></i> 문자안내</button></li>
            </c:if>
			<c:if test="${!empty buttonMap.key0}">
				<li><button class="btn btn-danger ml2"  type="button" id="delBtn"><i class="fa fa-cut" title="삭제"></i> 삭제</button></li>
			</c:if>
			<c:if test="${!empty buttonMap.key10}">
				<li><button class="btn btn-primary ml2" type="button" id="saveTempBtn"><i class="fa fa-edit" title="임시저장"></i> 임시저장</button></li>
			</c:if>
			<c:if test="${!empty buttonMap.key1}">
				<li><button class="btn btn-primary ml2" type="button" id="saveBtn"><i class="fa fa-edit" title="저장"></i> 저장</button></li>
			</c:if>
			<c:if test="${!empty buttonMap.key2}">
				<c:if test="${pageInfo.READ_AT eq 'Y' }">
					<li><button class="btn btn-primary ml2" type="button" id="listBtn"  ><i class="fa fa-edit"   title="목록"></i>목록으로</button></li>
				</c:if>
			</c:if>
		</ul>
	</div>
</c:if>

<c:if test="${param.formType eq 'one' }">
	<div class="fR wp50">
		<ul class="searchAreaBox fR">
			<c:if test="${!empty buttonMap.key1}">
				<c:if test="${pageInfo.DELETE_AT eq 'Y' }">
					<li><button class="btn btn-danger ml2"  type="button" id="delBtn"><i class="fa fa-cut" title="삭제"></i> 삭제</button></li>
				</c:if>
			</c:if>
			<c:if test="${!empty buttonMap.key2}">
				<c:if test="${pageInfo.UPDATE_AT eq 'Y' }">
					<li><button class="btn btn-primary ml2" type="button" id="updBtn"><i class="fa fa-edit" title="수정"></i> 수정</button></li>
				</c:if>
			</c:if>
			<c:if test="${!empty buttonMap.key3}">
				<c:if test="${pageInfo.INSERT_AT eq 'Y' }">
					<li><button class="btn btn-primary ml2" type="button" id="saveBtn"><i class="fa fa-edit" title="등록"></i> 등록</button></li>
				</c:if>
			</c:if>
			<c:if test="${!empty buttonMap.key4}">
				<c:if test="${pageInfo.UPDATE_AT eq 'Y' }">
					<li><button class="btn btn-primary ml2" type="button" id="updSubBtn"><i class="fa fa-edit" title="저장"></i> 저장</button></li>
				</c:if>	
			</c:if>
		</ul>
	</div>
</c:if>


