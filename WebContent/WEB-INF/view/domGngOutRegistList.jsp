<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<%--  자마스크립트 메세지 출력 --%>
${reusltScript}
<link type="text/css" rel="stylesheet" href="<c:url value='/css/domitoryGoingOutRegist.css' />">
<script type="text/javascript">
	var d = new Date();
	var today = d.getFullYear() + "-" + leadingZero(d.getMonth() + 1, 2) + "-"
			+ leadingZero(d.getDate(), 2);
	//등록페이지로 이동
	function move_regist_page() {
		// 	alert('regist');
		// 	return;
		var targetData = {
		// 		userId : $('#userId').val(),
		// 		payDate : $('#payDateYear').val().substring(0, 4) + LPad($('#payDateMonth').val().replace('월', ''), 2, "0"),
		};
		postSubmit("godomGngOutRegist.do", targetData, "#myModal");
	}
	//조회하기
	function search() {
		if ($('#gnotBeginDe').val().length == 0
				|| $('#gnotEndDe').val().length == 0) {
			alert('시작일 종료일을 선택하세요.');
		} else {
			if ($('#gnotBeginDe').val() > $('#gnotEndDe').val()) {
				alert('종료일이 시작일보다 빠릅니다.');
			} else {
				var targetData = {
					gnotBeginDe : $('#gnotBeginDe').val().substring(2, 4) + "/"
							+ $('#gnotBeginDe').val().substring(5, 7) + "/"
							+ $('#gnotBeginDe').val().substring(8, 10),
					gnotEndDe : $('#gnotEndDe').val().substring(2, 4) + "/"
							+ $('#gnotEndDe').val().substring(5, 7) + "/"
							+ $('#gnotEndDe').val().substring(8, 10),
					gnotBgnTm : $('#gnotBeginDe').val(),
					gnotEndTm : $('#gnotEndDe').val(),
				};
				postSubmit("godomGngOutList.do", targetData, "#myModal");
			}
		}
	}
	//0으로 자리 맞춰줌
	function leadingZero(n, digits) {
		var space = '';
		n = n.toString();
		if (n.length < digits) {
			for ( var i = 0; i < digits - n.length; i++)
				space += '0';
		}
		return space + n;
	}
	$(document).ready(
			function() {
				if ($('#gnotBeginDe').val().length == 0
						|| $('#gnotEndDe').val().length == 0) {
					$('#gnotBeginDe').val(today);
					$('#gnotEndDe').val(today);
				}
			});
</script>
</head>
<form:form commandName="domGngOutRegistForm" name="domGngOutRegistForm" id="domGngOutRegistForm">
	<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
		<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
		<h4 class="modal-title text_bold text_gray" id="myModalLabel">기숙사 외출/외박 신청</h4>
	</div>
	<input type="hidden" id="userId" name="objNo" value="${userId}" />
	<!-- modal-body start -->
	<div class="modal-body">
		<!--Content Start-->
		<div class="content_wrap">
			<div class="clr_both margin_top10">
				<h5 class="text_bold text_gray  float_lf" style="width: 50%">시작일</h5>
				<h5 class="text_bold text_gray  float_lf" style="width: 50%">종료일</h5>
				<div class="btn-group-justified">
					<div class="btn-group margin5">
						<input type="date" id="gnotBeginDe" class="form-control" style="min-width: 89%; line-height: 32px; height: 32px;" value="${gnotBeginDe}" />
					</div>
					<div class="btn-group margin5">
						<input type="date" id="gnotEndDe" class="form-control" style="min-width: 89%; line-height: 32px; height: 32px;" value="${gnotEndDe}" />
					</div>
				</div>
			</div>
			<div class="clr_both margin_top10">
				<div class="btn-group btn-group-justified">
					<div class="btn-group">
						<button type="button" class="btn btn-warning btn-default" onclick="javascrip:move_regist_page();">신청</button>
					</div>
					<div class="btn-group">
						<button type="button" class="btn btn-info btn-default" onclick="javascrip:search()">조회</button>
					</div>
				</div>
			</div>
			<div class="clr_both margin_top10">
				<div class="margin_top5 clr_both">
					<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-bordered table-striped">
						<colgroup>
							<col width="20%" />
							<col />
							<col width="20%" />
						</colgroup>
						<thead>
							<tr>
								<th class="txtalign_ct text_gray"><h5>구분</h5></th>
								<td class="txtalign_ct text_gray"><h5>시작일시/종료일시</h5></td>
								<th class="txtalign_ct text_gray"><h5>상태</h5></th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${(fn:length(domGngOutRegistList) == 0) }">
								<tr>
									<td class="txtalign_ct" colspan="7"><h5>조회된 데이터가 없습니다.</h5></td>
								</tr>
							</c:if>
							<c:if test="${(fn:length(domGngOutRegistList) > 0) }">
								<c:forEach items="${domGngOutRegistList}" var="domList" varStatus="status">
									<tr>
										<c:choose>
											<c:when test="${domList.gnotSe == 'ADR017101'}">
												<td class="txtalign_ct"><h5>외박</h5></td>
											</c:when>
											<c:otherwise>
												<td class="txtalign_ct"><h5>외출</h5></td>
											</c:otherwise>
										</c:choose>
										<td class="txtalign_ct">
											<h5>
												<strong>${fn:substring(domList.gnotBeginDe, 0, 4) }.${fn:substring(domList.gnotBeginDe, 4, 6) }.${fn:substring(domList.gnotBeginDe, 6, 8)} ${fn:substring(domList.gnotBgnTm, 0, 2)}:${fn:substring(domList.gnotBgnTm, 2, 4)}<br> <strong>${fn:substring(domList.gnotEndDe, 0, 4) }.${fn:substring(domList.gnotEndDe, 4, 6) }.${fn:substring(domList.gnotEndDe, 6, 8) } ${fn:substring(domList.gnotEndTm, 0, 2)}:${fn:substring(domList.gnotEndTm, 2, 4)}</strong>
											</h5>
										</td>
										<td class="txtalign_ct"><h5>${domList.confmAt}</h5></td>
									</tr>
								</c:forEach>
							</c:if>
						</tbody>
					</table>
				</div>
			</div>
		</div>
		<!-- content end -->
	</div>
	<!-- modal-body end -->
	<div class="modal-footer">
		<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
	</div>
</form:form>
