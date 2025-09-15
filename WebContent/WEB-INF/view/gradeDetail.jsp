<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/gradeDetail.css'/>">
<script type="text/javascript">
	$(document).ready(function(e) {
		$("#search").click(function() {
			var targetData = {
				schYearRcd : $("#schYearRcd").val(),
				smtRcd : $("#smtRcd").val(),
			};
			postSubmit("grade.do", targetData, "#myModal");
		});
	});
</script>
</head>
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">성적 조회</h4>
</div>
<div class="modal-body">
	<div class="content_wrap">
		<div class="float_ct">
			<div class="btn-group margin5">
				<select class="form-control" id="schYearRcd">
					<c:if test="${not empty gradeForm}">
						<option value="CA0062012" <c:if test="${gradeForm.schYearRcd =='CA0062012'}">selected</c:if>>2012학년도</option>
						<option value="CA0062013" <c:if test="${gradeForm.schYearRcd =='CA0062013'}">selected</c:if>>2013학년도</option>
						<option value="CA0062014" <c:if test="${gradeForm.schYearRcd =='CA0062014'}">selected</c:if>>2014학년도</option>
						<option value="CA0062015" <c:if test="${gradeForm.schYearRcd =='CA0062015'}">selected</c:if>>2015학년도</option>
						<option value="CA0062016" <c:if test="${gradeForm.schYearRcd =='CA0062016'}">selected</c:if>>2016학년도</option>
					</c:if>
					<c:if test="${empty gradeForm}">
						<option value="CA0062012">2012학년도</option>
						<option value="CA0062013">2013학년도</option>
						<option value="CA0062014" selected>2014학년도</option>
						<option value="CA0062015">2015학년도</option>
						<option value="CA0062016">2016학년도</option>
					</c:if>
				</select>
			</div>
			<div class="btn-group margin5">
				<select class="form-control width80px" id="smtRcd" name="smtRcd">
					<option value="CA00390" <c:if test="${gradeForm.smtRcd =='CA00390'}">selected</c:if>>1학기</option>
					<option value="CA00391" <c:if test="${gradeForm.smtRcd =='CA00391'}">selected</c:if>>여름계절학기</option>
					<option value="CA00392" <c:if test="${gradeForm.smtRcd =='CA00392'}">selected</c:if>>2학기</option>
					<option value="CA00393" <c:if test="${gradeForm.smtRcd =='CA00393'}">selected</c:if>>겨울계절학기</option>
					<option value="CA00381" <c:if test="${gradeForm.smtRcd =='CA00381'}">selected</c:if>>입학전학기</option>
				</select>
			</div>
			<div class="btn-group margin5">
				<button type="button" class="btn btn-primary" id="search">조회</button>
			</div>
		</div>
		<div class="clr_both">
			<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-striped border1gray">
				<thead>
					<tr>
						<th class="tdleft_t1 text_gray"><h5>교과명</h5></th>
						<th class="tdright_t1 text_gray"><h5>학점</h5></th>
						<th class="tdright_t1 text_gray"><h5>점수</h5></th>
					</tr>
				</thead>
				<tbody>
					<c:if test="${fn:length(gradeVO)>0}">
						<c:forEach var="result" items="${gradeVO}">
							<tr>
								<td class="tdleft_t1"><h5>${result.sbNm}</h5></td>
								<td class="tdright_t1"><h5>${result.pnt}</h5></td>
								<td class="tdright_t1"><h5>${result.scr}</h5></td>
							</tr>
						</c:forEach>
					</c:if>
					<c:if test="${fn:length(gradeVO)==0}">
						<tr>
							<td class="tdleft_t1" colspan="3"><h5>조회된 데이터가 없습니다.</h5></td>
						</tr>
					</c:if>
				</tbody>
			</table>
		</div>
	</div>
	<c:if test="${fn:length(gradeVO)>0}">
		<div>
			<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-border table-striped border1gray">
				<thead>
					<tr>
						<td class="tdleft1 text_gray"><h5>학과</h5></td>
						<td class="tdright1"><h5>${userMasterVO.deptNm}</h5></td>
						<td class="tdleft1 text_gray"><h5>학번</h5></td>
						<td class="tdright1"><h5>${userMasterVO.loginId}</h5></td>
					</tr>
				</thead>
				<tbody>
					<tr>
						<th class="tdleft1 text_gray"><h5>
								신청<br />학점
							</h5></th>
						<th class="tdright1"><h5>${gradeVO[0].reqPnt}</h5></th>
						<th class="tdleft1 text_gray"><h5>
								평균<br />점수
							</h5></th>
						<th class="tdright1"><h5>${gradeVO[0].avgScr}</h5></th>
					</tr>
					<tr>
						<td class="tdleft1 text_gray"><h5>
								취득<br />학점
							</h5></td>
						<td class="tdright1"><h5>${gradeVO[0].getPnt}</h5></td>
						<td class="tdleft1 text_gray"></td>
						<td class="tdright1"></td>
					</tr>
				</tbody>
			</table>
		</div>
	</c:if>
</div>
<div class="modal-footer">
	<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
</div>