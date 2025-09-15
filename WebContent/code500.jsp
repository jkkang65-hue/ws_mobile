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
<link rel="shortcut icon" href="http://www.woosuk.ac.kr/favicon.ico" type="image/x-ico">
<title>우석대 모바일 웹 :: 500 Internal Server error</title>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/bootstrap.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/bootstrap-modal.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/bootstrap-modal-bs3patch.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/offcanvas.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/redmond/jquery-ui-1.10.4.custom.min.css' />">
<head>
<script type="text/javascript">
	function fncGoAfterErrorPage() {
		history.back(-2);
	}
</script>
</head>
<body>
	<div class="modal-header">
		<button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
		<h4 class="modal-title text_bold text_gray" id="myModalLabel">서버의 내부오류가 발생하였습니다. 관리자에게 문의하세요.</h4>
	</div>
	<div class="modal-body">
		<div class="content_wrap">
			<div class="bar_wrap">
				<div class="bar_code2">500 Internal Server error</div>
			</div>
		</div>
	</div>
	<div class="modal-footer">
		<button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true" onclick="javascript:fncGoAfterErrorPage();">돌아가기</button>
	</div>
</body>
</html>