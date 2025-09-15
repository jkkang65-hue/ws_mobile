<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/myStudentList.css' />">
</head>
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">수강생 목록</h4>
</div>
<div class="modal-body">
	<div class="content_wrap">
		<div class="margin_top5 clr_both">
			<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-striped">
				<thead>
					<tr>
						<th class="tdcenter1 text_gray"><h5>학번</h5></th>
						<th class="tdcenter2 text_gray"><h5>학과</h5></th>
						<th class="tdcenter3 text_gray"><h5>학년</h5></th>
						<th class="tdcenter4 text_gray"><h5>이름</h5></th>
					</tr>
				</thead>
				<tbody>
					<c:if test="${fn:length(myStudVO) > 0}">
						<c:forEach items="${myStudVO}" var="myStudVO">
							<tr>
								<td class="tdcenter1" style="padding: 1px;"><h5>${myStudVO.studNo}</h5></td>
								<td class="tdcenter2" style="padding: 1px;"><h5>${myStudVO.depNm}</h5></td>
								<td class="tdcenter3" style="padding: 1px;"><h5>${fn:substring(myStudVO.procRsltYear,0,1)}</h5></td>
								<td class="tdcenter4" style="padding: 1px;"><h5>${myStudVO.studNm}</h5></td>
							</tr>
						</c:forEach>
					</c:if>
					<c:if test="${fn:length(myStudVO) == 0 }">
						<tr>
							<td class="tdcenter1" colspan="4"><h5>조회된 데이터가 없습니다.</h5></td>
						</tr>
					</c:if>
				</tbody>
			</table>
		</div>
	</div>
</div>
<div class="modal-footer">
	<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
	<!-- onclick="javascript:history.back();" -->
</div>