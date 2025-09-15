<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/myLectureList.css' />">
<script type="text/javascript">
	$(document).ready(function(e) {
		$("#search").click(function() {
			var targetData = {
				profNo : $("#profNo").val(),
				schYearRcd : $("#schYearRcd").val(),
				smtRcd : $("#smtRcd").val(),
			};
			postSubmit("myLect.do", targetData, "#myModal");
		});

		$(".myStud").each(function() {
			$(this).click(function() {
				var targetData = {
					refKey : $(this).attr("data-refKey"),
				};
				postSubmit("myStud.do", targetData, "#myModal2");
			});
		});
	});
</script>
</head>
<form:form commandName="myLectForm" name="myLectForm" id="myLectForm">
	<input type="hidden" id="profNo" name="profNo" value="${userMasterVO.userId}" />
	<!-- ${userMasterVO.userId}X019881139 -->
	<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
		<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
		<h4 class="modal-title text_bold text_gray" id="myModalLabel">수강신청자 조회</h4>
	</div>
	<div class="modal-body">
		<div class="content_wrap">
			<div class="float_ct">
				<div class="btn-group margin5">
					<select class="form-control" id="schYearRcd" name="schYearRcd">
						<c:if test="${not empty myLectForm}">
							<option value="CA0062012" <c:if test="${myLectForm.schYearRcd =='CA0062012'}">selected</c:if>>2012학년도</option>
							<option value="CA0062013" <c:if test="${myLectForm.schYearRcd =='CA0062013'}">selected</c:if>>2013학년도</option>
							<option value="CA0062014" <c:if test="${myLectForm.schYearRcd =='CA0062014'}">selected</c:if>>2014학년도</option>
						</c:if>
						<c:if test="${empty myLectForm}">
							<option value="CA0062012">2012학년도</option>
							<option value="CA0062013">2013학년도</option>
							<option value="CA0062014" selected>2014학년도</option>
						</c:if>
					</select>
				</div>
				<div class="btn-group margin5">
					<select class="form-control width80px" id="smtRcd" name="smtRcd">
						<option value="CA00390" <c:if test="${myLectForm.smtRcd =='CA00390'}">selected</c:if>>1학기</option>
						<option value="CA00391" <c:if test="${myLectForm.smtRcd =='CA00391'}">selected</c:if>>여름계절학기</option>
						<option value="CA00392" <c:if test="${myLectForm.smtRcd =='CA00392'}">selected</c:if>>2학기</option>
						<option value="CA00393" <c:if test="${myLectForm.smtRcd =='CA00393'}">selected</c:if>>겨울계절학기</option>
					</select>
				</div>
				<div class="btn-group margin5">
					<button type="button" class="btn btn-primary" id="search">조회</button>
				</div>
			</div>
			<div class="margin_top5 clr_both">
				<form:form commandName="myStudentForm" name="myStudentForm" id="myStudentForm" action="myStudentList.do" method="post">
					<input type="hidden" id="refKey" name="refKey" value="" />
				</form:form>
				<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-striped">
					<thead>
						<tr>
							<th class="tdcenter1 text_gray"><h5>교과명</h5></th>
							<th class="tdcenter2 text_gray" colspan="3"><h5>분반</h5></th>
							<th class="tdcenter2 text_gray" colspan="3"><h5>신청</h5></th>
						</tr>
					</thead>
					<tbody>
						<c:if test="${(not empty myLectForm) && (fn:length(myLectVOList)>0) }">
							<c:forEach items="${myLectVOList}" var="myLectVO">
								<tr>
									<td class="tdcenter1">
										<h5>
											<a href="#" data-toggle="modal" data-target="#myModal2" class="myStud" data-refKey="${myLectVO.refKey}">${myLectVO.sbNm} </a>
										</h5>
									</td>
									<td class="tdcenter2" colspan="3"><h5>${myLectVO.divclsCd}</h5></td>
									<td class="tdcenter2" colspan="3"><h5>${myLectVO.count}</h5></td>
								</tr>
							</c:forEach>
						</c:if>
						<c:if test="${(not empty myLectForm) && (fn:length(myLectVOList) == 0) }">
							<tr>
								<td class="tdcenter1" colspan="7"><h5>조회된 데이터가 없습니다.</h5></td>
							</tr>
						</c:if>
						<c:if test="${(empty myLectForm) && (empty myLectVOList) }">
							<tr>
								<td class="tdcenter1" colspan="7"><h5>각 항목을 선택후 조회하여 주십시오.</h5></td>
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
</form:form>