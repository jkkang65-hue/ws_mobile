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
				<!-- <button type="button" class="btn btn-default btn-lg active" id="btn_main">메인</button> -->
			</div>
		</div>
	</form:form>
</body>
</html>