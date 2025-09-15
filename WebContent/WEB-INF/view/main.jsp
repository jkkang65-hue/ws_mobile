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
<title>우석대 모바일 웹 :: Main</title>
<link type="text/css" rel="stylesheet" href="<c:url value='/css/bootstrap.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/bootstrap-modal.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/bootstrap-modal-bs3patch.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/offcanvas.css' />">
<link type="text/css" rel="stylesheet" href="<c:url value='/css/redmond/jquery-ui-1.10.4.custom.min.css' />">
</head>
<body>
	<!-- modal 1st Depth -->
	<div class="modal fade" id="myModal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content"></div>
		</div>
	</div>
	<!-- modal 2nd Depth -->
	<div class="modal fade" id="myModal2" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content"></div>
		</div>
	</div>
	<!-- modal 3rd Depth -->
	<div class="modal fade" id="myModal3" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content"></div>
		</div>
	</div>
	<div id="modalArea"></div>
	<div class="navbar navbar-fixed-top navbar-inverse" role="navigation">
		<div class="container">
			<div class="navbar-header">
				<button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse">
					<span class="sr-only">바로가기</span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
				</button>
				<div class="logo">
					<a class="navbar-brand" href="<c:url value='/goMain.do' />">
						<img src="img/logo.png" width="186px">
					</a>
				</div>
			</div>
			<div class="collapse navbar-collapse" id="mntglMenu">
				<ul class="nav navbar-nav font20px">
					<li><a href="http://www.woosuk.ac.kr/WoosukMobile.do">
							<img src="img/icon_list_link.png" width="32px" style="margin-top: -5px"> 우석대학교 모바일 홈페이지
						</a></li>
					<li><a data-class="mainBtn" data-id="logout">
							<img src="img/icon_list_login.png" width="32px" style="margin-top: -5px">
							<%-- ${userMasterVO.userId} --%>
							${userMasterVO.userNmK} 로그아웃
						</a></li>
				</ul>
			</div>
			<!-- /.nav-collapse -->
		</div>
	</div>
	<div class="container">
		<div class="row row-offcanvas row-offcanvas-right">
			<div class="col-xs-12 col-sm-12">
				<div class="jumbotron"></div>
				<div class="row">
					<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
						<div class="list_btn_arrow">
							<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
						</div>
						<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="idCard">
							<h5 class="maintitle_style">
								<c:if test="${userMasterVO.userSe =='STD'}">모바일 학생증</c:if>
								<c:if test="${userMasterVO.userSe =='PRO'}">모바일 교수증</c:if>
								<c:if test="${userMasterVO.userSe =='EMP' or userMasterVO.userSe =='ADM'}">모바일 교직원증</c:if>
							</h5>
						</a>
					</div>
					<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
						<div class="list_btn_arrow">
							<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
						</div>
						<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="myInfo">
							<h5 class="maintitle_style">개인정보조회</h5>
						</a>
					</div>
					<c:if test="${userMasterVO.userSe =='STD'}">
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="timeTable">
								<h5 class="maintitle_style">강의시간표/계획서</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290 " data-toggle="modal" data-class="mainBtn" data-id="grade">
								<h5 class="maintitle_style">성적조회</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290 " data-toggle="modal" data-class="mainBtn" data-id="regFee">
								<h5 class="maintitle_style">등록조회</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="loan">
								<h5 class="maintitle_style">학자금대출조회</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="domApplyResult">
								<h5 class="maintitle_style">기숙사지원결과조회</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="domGngOut">
								<h5 class="maintitle_style">기숙사 외출/외박신청</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="bookRent">
								<h5 class="maintitle_style">대여도서조회</h5>
							</a>
						</div>
					</c:if>
					<c:if test="${userMasterVO.userSe =='PRO'}">
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="timeTable">
								<h5 class="maintitle_style">강의시간표/계획서</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="myLect">
								<h5 class="maintitle_style">수강신청자조회</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="pay">
								<h5 class="maintitle_style">급여조회</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="bookRent">
								<h5 class="maintitle_style">대여도서조회</h5>
							</a>
						</div>
					</c:if>
					<c:if test="${userMasterVO.userSe =='EMP' or userMasterVO.userSe =='ADM'}">
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="pay">
								<h5 class="maintitle_style">급여조회</h5>
							</a>
						</div>
						<div class="col-xs-6 col-sm-4 col-lg-3  margin_top10 paddinglfrt10">
							<div class="list_btn_arrow">
								<img src="img/main_btn.png" style="width: 20px; height: 20px; margin-bottom: 3px;">
							</div>
							<a class="btn btn-default txtalign_lf width290" data-toggle="modal" data-class="mainBtn" data-id="bookRent">
								<h5 class="maintitle_style">대여도서조회</h5>
							</a>
						</div>
					</c:if>
				</div>
			</div>
			<div class="col-xs-6 col-sm-3 sidebar-offcanvas" id="sidebar" role="navigation"></div>
		</div>
		<hr>
		<footer>
			<p>
				Copyright © 2014 <a href='http://www.woosuk.ac.kr/WoosukMobile.do'><font style="color: #3276b1;" >WooSuk Univercity.</font></a> All Rights Reserved
			</p>
		</footer>
	</div>
	<script src="<c:url value='/js/jquery-1.10.2.min.js' />"></script>
	<script src="<c:url value='/js/bootstrap.min.js' />"></script>
	<script src="<c:url value='/js/bootstrap-modal.js' />"></script>
	<script src="<c:url value='/js/bootstrap-modalmanager.js' />"></script>
	<script src="<c:url value='/js/offcanvas.js' />"></script>
	<script src="<c:url value='/js/request.js' />"></script>
	<script type=text/JavaScript>
		$('body').on('hidden.bs.modal', '.modal', function() {
			$(this).removeData('bs.modal');
		});
		
	
		  $(window).on('hashchange', function() {
			$('#myModal').modal('hide');  
			});
	</script>
</body>
</html>