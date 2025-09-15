<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/loanDetail.css'/>">
<script type="text/javascript">
	$(document).ready(function(e) {
		$("#search").click(function() {
			var targetData = {
				schYearRcd : $("#schYearRcd").val(),
				SmtRcd : $("#smtRcd").val(),
			};
			postSubmit("goLoan.do", targetData, "#myModal");
		});
	});
</script>
</head>
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">학자금 대출 조회</h4>
</div>
<div class="modal-body">
	<!--Content Start-->
	<div class="content_wrap">
		<div class="float_ct">
			<div class="btn-group margin5">
				<select class="form-control" id="schYearRcd" name="schYearRcd">
					<c:if test="${not empty loanForm}">
						<option value="CA0062012" <c:if test="${loanForm.schYearRcd =='CA0062012'}">selected</c:if>>2012학년도</option>
						<option value="CA0062013" <c:if test="${loanForm.schYearRcd =='CA0062013'}">selected</c:if>>2013학년도</option>
						<option value="CA0062014" <c:if test="${loanForm.schYearRcd =='CA0062014'}">selected</c:if>>2014학년도</option>
					</c:if>
					<c:if test="${empty loanForm}">
						<option value="CA0062012">2012학년도</option>
						<option value="CA0062013">2013학년도</option>
						<option value="CA0062014" selected>2014학년도</option>
					</c:if>
				</select>
			</div>
			<div class="btn-group margin5">
				<select class="form-control width80px" id="smtRcd" name="smtRcd">
					<option value="CA00390" <c:if test="${loanForm.smtRcd =='CA00390'}">selected</c:if>>1학기</option>
					<option value="CA00391" <c:if test="${loanForm.smtRcd =='CA00391'}">selected</c:if>>여름계절학기</option>
					<option value="CA00392" <c:if test="${loanForm.smtRcd =='CA00392'}">selected</c:if>>2학기</option>
					<option value="CA00393" <c:if test="${loanForm.smtRcd =='CA00393'}">selected</c:if>>겨울계절학기</option>
				</select>
			</div>
			<div class="btn-group margin5">
				<button type="button" class="btn btn-primary" id="search">조회</button>
			</div>
		</div>
		<div class="clr_both">
			<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered border1gray">
				<colgroup>
					<col width="34%" />
					<col width="33%" />
					<col width="33%" />
				</colgroup>
				<thead>
					<tr>
						<td class="txtalign_ct text_gray tdbg_pnt_gray "><h5>대출번호</h5></td>
						<td class="txtalign_ct text_gray tdbg_pnt_gray"><h5>대출금액</h5></td>
						<td class="txtalign_ct text_gray tdbg_pnt_gray"><h5>비고</h5></td>
					</tr>
				</thead>
				<tbody>
					<c:if test="${not empty loanVO }">
						<tr>
							<td class="txtalign_ct"><h5>${loanVO.loanNo}</h5></td>
							<td class="txtalign_ct"><h5>
									<fmt:formatNumber value="${loanVO.loanAmt}" pattern="#,###" />
								</h5></td>
							<td class="txtalign_ct"><h5>${loanVO.remark}</h5></td>
						</tr>
					</c:if>
					<c:if test="${empty loanVO }">
						<tr>
							<td class="tdcenter1" colspan="3"><h5>조회된 데이터가 없습니다.</h5></td>
						</tr>
					</c:if>
				</tbody>
			</table>
		</div>
	</div>
</div>
<div class="modal-footer">
	<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
</div>