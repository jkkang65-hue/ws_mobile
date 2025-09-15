<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<head>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/idcard.css' />">
</head>
<div class="modal-header" data-dismiss="modal" aria-hidden="true" >
	<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
	<h4 class="modal-title text_bold text_gray" id="myModalLabel">개인정보 조회</h4>
</div>
<div class="modal-body">
	<div class="content_wrap">
		<div>
			<table width="100%" border="0" cellpadding="0" cellspacing="0" class="table table-striped">
				<tbody>
					<tr>
						<th class="tdleft1 text_gray"><h5>학번</h5></th>
						<th class="tdright1" colspan="3"><h5>${myInfoVO.studNo}</h5></th>
					</tr>
					<tr>
						<th class="tdleft1 text_gray"><h5>이름</h5></th>
						<th class="tdright1" colspan="3"><h5>${myInfoVO.repNm}</h5></th>
					</tr>
					<tr>
						<td class="tdleft1 text_gray"><h5>우편번호</h5></td>
						<td class="tdright1" colspan="3"><h5>${myInfoVO.zipcode}</h5></td>
					</tr>
					<tr>
						<td class="tdleft1 text_gray"><h5>주소</h5></td>
						<td class="tdright1" colspan="3"><h5>${myInfoVO.addr1}&nbsp;${myInfoVO.addr2}</h5></td>
					</tr>
					<tr>
						<td class="tdleft1 text_gray"><h5>휴대폰번호</h5></td>
						<td class="tdright1" colspan="3"><h5>${myInfoVO.clpNo}</h5></td>
					</tr>
					<tr>
						<td class="tdleft1 text_gray"><h5>전화번호</h5></td>
						<td class="tdright1" colspan="3"><h5>${myInfoVO.drtTelNo}</h5></td>
					</tr>
					<tr>
						<td class="tdleft1 text_gray"><h5>이메일</h5></td>
						<td class="tdright1" colspan="3"><h5>${myInfoVO.email}</h5></td>
					</tr>
				</tbody>
			</table>
		</div>
	</div>
</div>
<div class="modal-footer">
	<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">확인</button>
</div>