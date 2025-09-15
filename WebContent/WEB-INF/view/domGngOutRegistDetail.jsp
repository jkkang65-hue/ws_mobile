<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/domitoryGoingOutRegist.css' />">
</head>
<form:form commandName="domGngOutRegistForm" name="domGngOutRegistForm" id="domGngOutRegistForm">
	<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
		<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
		<h4 class="modal-title text_bold text_gray" id="myModalLabel">기숙사 외출/외박 신청</h4>
	</div>
	<!-- modal-body start -->
	<div class="modal-body">
		<!--Content Start-->
		<div class="content_wrap">
			<div class="clr_both margin_top10">
				<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered border1gray">
					<colgroup>
						<col width="120px" />
						<col />
					</colgroup>
					<thead>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>진행상태</h5></td>
							<td class="txtalign_lf padding_ltrf5"><h5>${domGngOutRegistForm.confmAt}</h5></td>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>학년도</h5></td>
							<td class="txtalign_lf padding_ltrf5"><h5>${fn:substring(domGngOutRegistForm.schYearRcd, 5, 9) }</h5></td>
						</tr>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>신청일자</h5></td>
							<td class="txtalign_lf padding_ltrf5"><h5>${fn:substring(domGngOutRegistForm.reqstDe, 0, 4) }.${fn:substring(domGngOutRegistForm.reqstDe, 4, 6) }.${fn:substring(domGngOutRegistForm.reqstDe, 6, 8)}</h5></td>
						</tr>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>학기</h5></td>
							<c:choose>
								<c:when test="${domGngOutRegistForm.smtRcd == 'CA00390'}">
									<td class="txtalign_lf padding_ltrf5"><h5>1학기</h5></td>
								</c:when>
								<c:otherwise>
									<td class="txtalign_lf padding_ltrf5"><h5>2학기</h5></td>
								</c:otherwise>
							</c:choose>
						</tr>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>구분</h5></td>
							<c:choose>
								<c:when test="${domGngOutRegistForm.gnotSe == 'ADR017101'}">
									<td class="txtalign_lf padding_ltrf5"><h5>외박</h5></td>
								</c:when>
								<c:otherwise>
									<td class="txtalign_lf padding_ltrf5"><h5>외출</h5></td>
								</c:otherwise>
							</c:choose>
						</tr>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>시작일</h5></td>
							<td class="txtalign_lf padding_ltrf5"><h5>${fn:substring(domGngOutRegistForm.gnotBeginDe, 0, 4) }.${fn:substring(domGngOutRegistForm.gnotBeginDe, 4, 6) }.${fn:substring(domGngOutRegistForm.gnotBeginDe, 6, 8)}</h5></td>
						</tr>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>시작시간</h5></td>
							<td class="txtalign_lf padding_ltrf5"><h5>${fn:substring(domGngOutRegistForm.gnotBgnTm, 0, 2)}:${fn:substring(domGngOutRegistForm.gnotBgnTm, 2, 4)}</h5></td>
						</tr>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>종료일</h5></td>
							<td class="txtalign_lf padding_ltrf5"><h5>${fn:substring(domGngOutRegistForm.gnotEndDe, 0, 4) }.${fn:substring(domGngOutRegistForm.gnotEndDe, 4, 6) }.${fn:substring(domGngOutRegistForm.gnotEndDe, 6, 8) }</h5></td>
						</tr>
						<tr>
							<td class="txtalign_rt padding_ltrf5 text_gray tdbg_pnt_gray"><h5>종료시간</h5></td>
							<td class="txtalign_lf padding_ltrf5"><h5>${fn:substring(domGngOutRegistForm.gnotEndTm, 0, 2)}:${fn:substring(domGngOutRegistForm.gnotEndTm, 2, 4)}</h5></td>
						</tr>
					</tbody>
				</table>
			</div>
		</div>
	</div>
	<!-- modal-body end -->
	<div class="modal-footer">
		<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
	</div>
</form:form>
