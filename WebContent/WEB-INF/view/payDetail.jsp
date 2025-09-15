<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/payDetail.css' />">
<script type="text/javascript">
	function oninit() {
		var month = 0;
		if ($('#month').val()[0] == '0') {
			month = $('#month').val().replace('0', '');
		} else {
			month = $('#month').val();
		}
		$('#payDateYear').val($('#year').val() + '년');
		$('#payDateMonth').val(month + '월');
	}
	function search() {
		// 	testSubmit();

		var targetData = {
			userId : $('#userId').val(),
			payDate : $('#payDateYear').val().substring(0, 4)
					+ LPad($('#payDateMonth').val().replace('월', ''), 2, "0"),
		};
		postSubmit("selectGoPay.do", targetData, "#myModal");
	}
	function LPad(digit, size, attatch) {
		var add = "";
		digit = digit.toString();
		if (digit.length < size) {
			var len = size - digit.length;
			for ( var i = 0; i < len; i++) {
				add += attatch;
			}
		}
		return add + digit;
	}
	$(document).ready(function() {
		oninit();
	});
</script>
</head>
<form:form commandName="payForm" name="payForm" id="payForm">
	<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
		<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
		<h4 class="modal-title text_bold text_gray" id="myModalLabel">급여조회</h4>
	</div>
	<input type="hidden" id="userId" name="userId" value="${userId}" />
	<input type="hidden" id="year" name="year" value="${year}" />
	<input type="hidden" id="month" name="month" value="${month}" />
	<!-- content start -->
	<div class="modal-body">
		<div class="content_wrap">
			<div class="float_ct">
				<div class="btn-group margin5">
					<select class="form-control" id="payDateYear">
						<option>2015년</option>
						<option>2014년</option>
						<option>2013년</option>
					</select>
				</div>
				<div class="btn-group margin5">
					<select class="form-control" id="payDateMonth">
						<option>1월</option>
						<option>2월</option>
						<option>3월</option>
						<option>4월</option>
						<option>5월</option>
						<option>6월</option>
						<option>7월</option>
						<option>8월</option>
						<option>9월</option>
						<option>10월</option>
						<option>11월</option>
						<option>12월</option>
					</select>
				</div>
				<div class="btn-group margin5">
					<button type="button" class="btn btn-primary" onclick="search()">조회</button>
				</div>
			</div>
			<div class="clr_both">
				<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered table-striped border1gray" id="paytable">
					<colgroup>
						<col width="25%" />
						<col width="25%" />
						<col width="25%" />
						<col width="25%" />
					</colgroup>
					<thead>
						<tr>
							<td class="txtalign_ct padding_ltrf5 text_gray" colspan="2"><h5>지급내역</h5></td>
							<td class="txtalign_ct padding_ltrf5 text_gray" colspan="2"><h5>공제내역</h5></td>
						</tr>
					</thead>
					<tbody>
						<c:forEach items="${payVO}" var="payList">
							<tr>
								<td class="txtalign_ct padding_ltrf5 text_gray"><h5>${payList.citemNm1}</h5></td>
								<td class="txtalign_rt padding_ltrf5"><h5 name="amt1">
										<fmt:formatNumber value="${payList.amt1}" pattern="#,###" />
									</h5></td>
								<td class="txtalign_ct padding_ltrf5 text_gray"><h5>${payList.citemNm2}</h5></td>
								<td class="txtalign_rt padding_ltrf5"><h5 name="amt2">
										<fmt:formatNumber value="${payList.amt2}" pattern="#,###" />
									</h5></td>
							</tr>
							<c:set var="atm1Sum" value="${atm1Sum + payList.amt1}" />
							<c:set var="atm2Sum" value="${atm2Sum + payList.amt2}" />
						</c:forEach>
						<c:if test="${(fn:length(payVO) == 0) }">
							<tr>
								<td class="tdleft1" colspan="7"><h5>조회된 데이터가 없습니다.</h5></td>
							</tr>
						</c:if>
						<tr>
							<td class="txtalign_ct padding_ltrf5 tdbg_pnt_gray "><h5>합계</h5></td>
							<td class="txtalign_rt padding_ltrf5 text_highlight"><h5 name="amt1Sum">
									<fmt:formatNumber value="${atm1Sum}" pattern="#,###" />
								</h5></td>
							<td class="txtalign_ct padding_ltrf5 tdbg_pnt_gray "><h5>합계</h5></td>
							<td class="txtalign_rt padding_ltrf5 text_highlight"><h5 name="amt2Sum">
									<fmt:formatNumber value="${atm2Sum}" pattern="#,###" />
								</h5></td>
						</tr>
						<tr>
							<td class="txtalign_ct padding_ltrf5 tdbg_pnt_gray" colspan="3"><h5>실지급액</h5></td>
							<td class="txtalign_rt padding_ltrf5 text_highlight"><h5>
									<fmt:formatNumber value="${atm1Sum - atm2Sum}" pattern="#,###" />
								</h5></td>
						</tr>
					</tbody>
				</table>
			</div>
		</div>
	</div>
	<div class="modal-footer">
		<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
	</div>
	<!-- content end -->
</form:form>