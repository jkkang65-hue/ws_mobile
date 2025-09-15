<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/registrationFeeDetail.css'/>">
</head>
<div class="modal-header" data-dismiss="modal" aria-hidden="true">
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">등록조회</h4>
</div>
<div class="modal-body">
	<!--Content Start-->
	<div class="content_wrap">
		<div class="clr_both">
			<div class="clr_both">
				<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered table-striped border1gray">
					<colgroup>
						<col width="20%" />
						<col width="20%" />
						<col width="20%" />
						<col width="20%" />
						<col width="20%" />
					</colgroup>
					<thead>
						<tr>
							<th class="txtalign_ct padding_ltrf5" rowspan="2" style="vertical-align: middle; padding: 1px;"><h5>학기</h5></th>
							<td class="txtalign_ct padding_ltrf5 text_gray" style="padding: 1px;"><h5>금액</h5></td>
							<td class="txtalign_ct padding_ltrf5 text_gray" style="padding: 1px;"><h5>입학금</h5></td>
						</tr>
						<tr>
							<td class="txtalign_ct padding_ltrf5" style="padding: 1px;"><h5>수업료</h5></td>
							<td class="txtalign_ct padding_ltrf5" style="padding: 1px;"><h5>장학금</h5></td>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="result" items="${regFeeVO}">
							<tr>
								<th class="txtalign_ct padding_ltrf5 " rowspan="2" style="vertical-align: middle;"><h6>
										${result.schYearNm}<br>${result.smtNm}
									</h6></th>
								<td class="txtalign_rt padding_ltrf5 text_gray"><h6>
										<fmt:formatNumber value="${result.payAmt}" pattern="#,###" />
									</h6></td>
								<td class="txtalign_rt padding_ltrf5 text_gray"><h6>
										<fmt:formatNumber value="${result.amtAdmPay}" pattern="#,###" />
									</h6></td>
							</tr>
							<tr>
								<td class="txtalign_rt padding_ltrf5"><h6>
										<fmt:formatNumber value="${result.amtSchPay}" pattern="#,###" />
									</h6></td>
								<td class="txtalign_rt padding_ltrf5 "><h6>
									<c:if test="${empty result.scalAmt}">
										0
									</c:if>
									<c:if test="${not empty result.scalAmt}">
										<fmt:formatNumber value="${result.scalAmt}" pattern="#,###" />
									</c:if>
									</h6></td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div>
	</div>
</div>
<div class="modal-footer">
	<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
</div>