<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="c-rt" uri="http://java.sun.com/jstl/core_rt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/timeTable.css' />">
<script type="text/javascript">
	$(document).ready(function(e) {
		$("#search").click(function() {
			var targetData = {
				schYearRcd : $("#schYearRcd").val(),
				smtRcd : $("#smtRcd").val(),
				userId	: "${userMasterVO.userId}",
			};
			postSubmit("rawTimeTable.do", targetData, "#myModal");
		});
		
		$(".myLectPlan").each(function() {
			$(this).click(function() {
				var targetData = {
					schYearRcd : $("#schYearRcd").val(),
					smtRcd : $("#smtRcd").val(),
					refKey : $(this).attr("data-refKey"),
				};
				postSubmit("lectPlan.do", targetData, "#myModal2");
			});
		});
	});
</script>
</head>
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">강의 시간표</h4>
</div>
<div class="modal-body">
	<div class="content_wrap" id="content_wrap">
		<div class="float_ct">
			<div class="btn-group margin5">
				<select class="form-control" id="schYearRcd">
					<c:if test="${not empty timeTableForm}">
						<option value="CA0062012" <c:if test="${timeTableForm.schYearRcd =='CA0062012'}">selected</c:if>>2012학년도</option>
						<option value="CA0062013" <c:if test="${timeTableForm.schYearRcd =='CA0062013'}">selected</c:if>>2013학년도</option>
						<option value="CA0062014" <c:if test="${timeTableForm.schYearRcd =='CA0062014'}">selected</c:if>>2014학년도</option>
					</c:if>
					<c:if test="${empty timeTableForm}">
						<option value="CA0062012">2012학년도</option>
						<option value="CA0062013">2013학년도</option>
						<option value="CA0062014" selected>2014학년도</option>
					</c:if>
				</select>
			</div>
			<div class="btn-group margin5">
				<select class="form-control width80px" id="smtRcd" name="smtRcd">
					<option value="CA00390" <c:if test="${timeTableForm.smtRcd =='CA00390'}">selected</c:if>>1학기</option>
					<option value="CA00391" <c:if test="${timeTableForm.smtRcd =='CA00391'}">selected</c:if>>여름계절학기</option>
					<option value="CA00392" <c:if test="${timeTableForm.smtRcd =='CA00392'}">selected</c:if>>2학기</option>
					<option value="CA00393" <c:if test="${timeTableForm.smtRcd =='CA00393'}">selected</c:if>>겨울계절학기</option>
				</select>
			</div>
			<div class="btn-group margin5">
				<button type="button" class="btn btn-primary"  id="search">조회</button>
			</div>
		</div>
		<div class="margin_top5 clr_both">
			<table border="0" cellpadding="0" cellspacing="0" width="100%" class="table-bordered table-striped tdcenter text_gray">
				<thead>
					<tr>
						<td class="tdcenter"><h5>&nbsp;</h5></td>
						<td class="tdcenter"><h5>월</h5></td>
						<td class="tdcenter"><h5>화</h5></td>
						<td class="tdcenter"><h5>수</h5></td>
						<td class="tdcenter"><h5>목</h5></td>
						<td class="tdcenter"><h5>금</h5></td>
						<td class="tdcenter"><h5>토</h5></td>
					</tr>
				</thead>
				<tbody>
					<c:if test="${fn:length(timeTableVOList)>0}">
						<c-rt:forEach var="i" begin="0" end="15" step="1">
							<tr>
								<td><h6>${i+1}</h6></td>
								<c-rt:forEach var="j" begin="0" end="5" step="1">
									<td class="tdbg_pnt">
										<h5><c:if test="${not empty rawTimeTable[i][j]}"><a href="#" data-toggle="modal" data-target="#myModal2" class="myLectPlan" data-refKey="${rawTimeTable[i][j].refKey}">${rawTimeTable[i][j].divclsNm}</a></c:if>
										<c:if test="${empty rawTimeTable[i][j]}">&nbsp;&nbsp;</c:if></h5>
									</td>
								</c-rt:forEach>
							</tr>
						</c-rt:forEach>
					</c:if>
					<c:if test="${fn:length(timeTableVOList)==0}">
						<tr>
							<td class="tdcenter" colspan="7"><h5>조회된 데이터가 없습니다.</h5></td>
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