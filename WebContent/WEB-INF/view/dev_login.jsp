<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=0">
<meta name="description" content="">
<meta name="author" content="">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link rel="shortcut icon" href="http://www.woosuk.ac.kr/favicon.ico" type="image/x-ico">
<title>우석대 모바일 웹 :: Login</title>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/bootstrap.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/offcanvas.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/login.css' />">
<script src="<c:url value='/js/jquery-1.10.2.min.js' />"></script>
<script src="<c:url value='/js/jquery-ui-1.10.4.custom.min.js' />"></script>
<script type="text/javascript">
	var isAlerted = '${isAlerted ? true : false}';
	$(document).ready(function() {
		if (isAlerted == 'true') {
			$("#password").val('').focus();
			alert('${message}');
		}

		$(".mUserType").click(function() {
			$("#id").val($(this).val());
			$("#password").val($(this).attr('data-pw'));
			$("#LoginForm").submit();
		});

		$("#btn_login").click(function() {
			if ($("#id").val() == "") {
				alert("ID를 입력해주세요");
				$("#id").focus();
				return;
			}
			if ($("#password").val() == "") {
				alert("비밀번호를 입력해주세요");
				$("#password").focus();
				return;
			}
			$("#LoginForm").submit();
		});
		$("#btn_main").click(function() {
			location.href = "goMain.do";
		});
	});
</script>
</head>
<body>
<%
	String requestURL = request.getRequestURL().toString();
%>
	<form:form commandName="LoginForm" name="LoginForm" id="LoginForm" action="login.do" method="post">
		<div class="content_wrap">
			<div class="img_layout margin5">
				<div class="self_photo"></div>
			</div>
			<div class="margin_top100">
				<div class="form-group">
					<input type="text" id="id" name="id" class="form-control" placeholder="아이디를 입력해주세요" title="아이디를 입력해주세요" value="${loginForm.id}" />
				</div>
				<div class="form-group">
					<input type="password" class="form-control" id="password" name="password" placeholder="비밀번호를 입력해주세요" title="비밀/번호를 입력해주세요" value="${loginForm.password}">
				</div>
				<button type="button" class="btn btn-primary btn-lg active" id="btn_login">로그인</button>
				<button type="button" class="btn btn-default btn-lg active" id="btn_main">메인</button>
			</div>
		</div>
		<div class="form-group">
			<div>
				<%-- <div >${pageContext.request.contextPath}</div><div>요청 URL : ${pageContext.request.requestURL }</div> --%>
<!-- 			<c:if test="${fn:contains(pageContext.request.requestURL, 'm.woosuk.ac.kr') == false or fn:contains(pageContext.request.requestURL, '210.93.6.227') == false}"> -->
				<c:if test="${fn:contains('<%=requestURL%>', 'm.woosuk.ac.kr') == false or fn:contains('<%=requestURL%>', '210.93.6.227') == false}">				
					<table border="1" cellspacing="0" cellpadding="0" width="100%">
						<colgroup>
							<col width="25%" />
							<col width="25%" />
							<col width="25%" />
							<col width="25%" />
						</colgroup>
						<tr>
							<td align="center" style="font-size: 40px; font: bold;">학생</td>
							<td align="center" style="font-size: 40px; font: bold;">교수</td>
							<td align="center" style="font-size: 40px; font: bold;">관리자</td>
							<td align="center" style="font-size: 40px; font: bold;">교직원</td>
						</tr>
						<tr>
							<td>
								<ol>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="120131040" align="middle" data-pw="dofls96" />허애린</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="120131526" align="middle" data-pw="long1004" />이진아</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="120131000" align="middle" data-pw="rkdud1142" /> 백가영</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="120131007" align="middle" data-pw="dmsrud978" /> 신은경</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="120130841" align="middle" data-pw="dream1223" /> 임채은</li>
								</ol>
							</td>
							<td>
								<ol>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19881139" align="middle" data-pw="zp3ij91" />고하영 교수</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19931101" align="middle" data-pw="2022toto" />김라옥 교수</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19931102" align="middle" data-pw="cwlee1642" />이철원 교수</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19931103" align="middle" data-pw="wjddms07" />이종석 교수</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19931106" align="middle" data-pw="sjm9203" />송정모 교수</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="20096050" align="middle" data-pw="ws20096050" />최승희 교수</li>
								</ol>
							</td>
							<td>
								<ol>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19910057" align="middle" data-pw="happys" />정한영</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="20000015" align="middle" data-pw="ds1134" />김대수</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="20130003" align="middle" data-pw="dyd4215" />이용호</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="20005019" align="middle" data-pw="ws1122" />한지연</li>
								</ol>
							</td>
							<td>
								<ol>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19930005" align="middle" data-pw="s1053" />이승숙</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19930009" align="middle" data-pw="qq2222" />이재명</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19930018" align="middle" data-pw="a1519815" />박영준</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19930021" align="middle" data-pw="227lcs" />이창수</li>
									<li><input type="radio" style="font: 20px" name="mUserType" class="mUserType" value="19930099" align="middle" data-pw="ss9050489" />서경진</li>
								</ol>
							</td>

						</tr>
					</table>
				</c:if>
			</div>
		</div>
	</form:form>
</body>
</html>