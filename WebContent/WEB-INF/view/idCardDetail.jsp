<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/idcard.css' />">
<script src="<c:url value='/js/jquery-barcode.min.js' />"></script>
<script type="text/javascript">
	$(document).ready(function(e) {
		var settings = {
			output : "bmp",
			barWidth : '1px',
			barHeight : "80px",			
		};
		
		var barcodetype = "";
		if($('#studType').val() == "type01")
		{
			barcodetype = "0";
		}
		else if($('#studType').val() == "type02")
		{
			barcodetype = "0";
		}
		else if($('#studType').val() == "type03")
		{
			barcodetype = "03";
		}
		
		$("#bcTarget").barcode(barcodetype + "${idCardVO.studNo}", "code39", settings);
		
		$("div[data-event='barcodeDetail']").each(function() {
			$(this).click(function() {
				postSubmit("goBarcode.do", {studNo : "${idCardVO.studNo}"}, "#myModal2");
			});
		});
	});
</script>
</head>
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">
		<c:if test="${userMasterVO.userSe =='STD'}">모바일 학생증 조회</c:if>
		<c:if test="${userMasterVO.userSe =='PRO'}">모바일 교수증 조회</c:if>
		<c:if test="${userMasterVO.userSe =='EMP' or userMasterVO.userSe =='ADM'}">모바일 교직원증 조회</c:if>
	</h4>
</div>
<div class="modal-body">
<input type="hidden" id="studType" name="studType" value="${studType}" />

	<div class="content_wrap">
		<div data-event="barcodeDetail" class="img_layout margin5">
			<div style="margin-left: -7px;">
				<div data-target="#myModal2" data-toggle="modal" class="self_photo" <c:if test="${not empty idCardVO.photo}">style="background-image:url(${idCardVO.photo});"</c:if>></div>
			</div>
		</div>
		<div data-event="barcodeDetail" class="img_layout margin10" style="margin: 0 auto;">
			<div style="width: 290px; overflow: hidden; margin: 0 auto;">
				<div style="margin-left: -19px;">
					<div class="bar_code" id="bcTarget"></div>
				</div>
			</div>
			<div style="position: absolute; width: 100%; height: 80px; z-index: 999; top: 0; margin: 0 auto;" data-target="#myModal2" data-toggle="modal"></div>
		</div>
		<div>
			<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-striped">
				<thead>
					<tr>
						<th class="tdleft1 text_gray"><h5>이름</h5></th>
						<th class="tdright1" colspan="3"><h5>${idCardVO.repNm}</h5></th>
					</tr>
				</thead>
				<tbody>
					<tr>
						<td class="tdleft1 text_gray"><h5>생년월일</h5></td>
						<td class="tdright1" colspan="3"><h5>${idCardVO.birthday}</h5></td>
					</tr>
					<c:if test="${userMasterVO.userSe =='STD'}">
						<tr>
							<td class="tdleft1 text_gray"><h5>대학</h5></td>
							<td class="tdright1" colspan="3"><h5>${idCardVO.ogNm}</h5></td>
						</tr>
						<tr>
							<td class="tdleft1 text_gray"><h5>학과</h5></td>
							<td class="tdright1" colspan="3"><h5>${idCardVO.saNm}</h5></td>
						</tr>
						<tr>
							<td class="tdleft1 text_gray"><h5>학번</h5></td>
							<td class="tdright1" colspan="3"><h5>${idCardVO.studNo}</h5></td>
						</tr>
					</c:if>
					<c:if test="${userMasterVO.userSe =='PRO'}">
						<tr>
							<td class="tdleft1 text_gray"><h5>학과</h5></td>
							<td class="tdright1" colspan="3"><h5>${userMasterVO.deptNm}</h5></td>
						</tr>
						<tr>
							<td class="tdleft1 text_gray"><h5>교번</h5></td>
							<td class="tdright1" colspan="3"><h5>${idCardVO.studNo}</h5></td>
						</tr>
					</c:if>
					<c:if test="${userMasterVO.userSe =='EMP' or userMasterVO.userSe =='ADM'}">
						<tr>
							<td class="tdleft1 text_gray"><h5>부서</h5></td>
							<td class="tdright1" colspan="3"><h5>${userMasterVO.deptNm}</h5></td>
						</tr>
						<tr>
							<td class="tdleft1 text_gray"><h5>사번</h5></td>
							<td class="tdright1" colspan="3"><h5>${idCardVO.studNo}</h5></td>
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